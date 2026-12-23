import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { mkdtemp, readFile, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { setTimeout as sleep } from "node:timers/promises";

// tmux runs this in the new pane. Pass paths and the revset as arguments,
// never as shell source. tuicr draws on /dev/tty in --stdout mode.
const runReview = `
dir=$1
shift
tuicr --stdout --no-update-check "$@" > "$dir/review.md" 2> "$dir/stderr"
printf '%s\\n' "$?" > "$dir/exit"
`;

export default function (pi: ExtensionAPI) {
  const tmux = (args: string[]) => pi.exec("tmux", args, { timeout: 5000 });
  let active: AbortController | undefined;

  pi.on("session_shutdown", () => active?.abort());

  pi.registerCommand("review", {
    description: "Review the working tree in tuicr, or pass a commit range",
    handler: async (args, ctx) => {
      const target = process.env.TMUX_PANE;
      if (ctx.mode !== "tui" || !process.env.TMUX || !target) {
        ctx.ui.notify("Run /review from Pi inside a tmux pane.", "warning");
        return;
      }
      if (active || !ctx.isIdle()) {
        ctx.ui.notify("Wait for the current review or agent turn to finish.", "warning");
        return;
      }

      const controller = new AbortController();
      const { signal } = controller;
      active = controller;
      let dir: string | undefined;
      let pane: string | undefined;
      ctx.ui.setStatus("tuicr", "Reviewing in tmux (save and quit with :wq)…");
      try {
        dir = await mkdtemp(join(tmpdir(), "pi-tuicr-"));
        const range = args.trim();
        const scope = range ? [`--revisions=${range}`] : ["--working-tree"];
        const split = await tmux([
          "split-window", "-P", "-F", "#{pane_id}", "-t", target,
          "-c", ctx.cwd, "-l", "65%", "-e", `PATH=${process.env.PATH ?? ""}`,
          "bash", "-c", runReview, "pi-tuicr", dir, ...scope,
        ]);
        if (split.code !== 0) throw new Error(split.stderr.trim() || "Could not open a tmux split.");
        pane = split.stdout.trim();
        if (!/^%\d+$/.test(pane)) throw new Error("tmux did not return a pane ID.");

        // A killed pane cannot send a completion signal. Check the exact ID
        // instead, including dead panes left behind by remain-on-exit.
        for (;;) {
          await sleep(350, undefined, { signal });
          const panes = await tmux(["list-panes", "-a", "-F", "#{pane_id} #{pane_dead}"]);
          if (panes.code !== 0) throw new Error(panes.stderr.trim() || "Could not list tmux panes.");
          if (!panes.stdout.split("\n").includes(`${pane} 0`)) break;
        }
        signal.throwIfAborted();

        const exit = await readFile(join(dir, "exit"), "utf8").catch((err) => {
          if (err.code === "ENOENT") return undefined;
          throw err;
        });
        if (exit === undefined) {
          ctx.ui.notify("Review pane closed before tuicr finished. No feedback sent.", "info");
          return;
        }
        if (exit.trim() !== "0") {
          const stderr = (await readFile(join(dir, "stderr"), "utf8")).trim();
          throw new Error(stderr || `tuicr exited with status ${exit.trim()}.`);
        }
        const feedback = (await readFile(join(dir, "review.md"), "utf8")).trim();
        if (!feedback) {
          ctx.ui.notify("No review feedback exported; no follow-up sent.", "info");
          return;
        }
        signal.throwIfAborted();
        pi.sendUserMessage(`Please address my tuicr review feedback:\n\n${feedback}`, { deliverAs: "followUp" });
      } catch (error) {
        if (!signal.aborted) ctx.ui.notify(`Review failed: ${error instanceof Error ? error.message : error}`, "error");
      } finally {
        if (pane && /^%\d+$/.test(pane)) await tmux(["kill-pane", "-t", pane]).catch(() => {});
        if (dir) await rm(dir, { recursive: true, force: true }).catch(() => {});
        active = undefined;
        if (!signal.aborted) ctx.ui.setStatus("tuicr", undefined);
      }
    },
  });
}
