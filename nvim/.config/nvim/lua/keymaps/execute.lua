local function execute()
	local currentWord = vim.fn.expand("<cWORD>")

	local issueNumber = currentWord:match("Issue%-(%d+)")
	if issueNumber then
		vim.ui.open(("https://github.com/snapADDY/issue-tracking/issues/%s"):format(issueNumber))
		return
	end
end

vim.keymap.set("n", "<leader>gx", execute, { desc = "[G]o E[x]ecute" })

local function goToTranslations()
	local currentWord = vim.fn.expand("<cWORD>")

	local issueNumber = currentWord:match("Issue%-(%d+)")

	if issueNumber then
		vim.ui.open(("https://i18n-editor.dev.snapaddy.com/project/%s"):format(issueNumber))
		return
	end
end

vim.keymap.set("n", "<leader>gt", goToTranslations, { desc = "[G]o [T]ranslate" })
