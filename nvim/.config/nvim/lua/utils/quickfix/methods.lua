local M = {}

M.get_symbols = function(symbol_kind)
	local bufnr = vim.api.nvim_get_current_buf()
	local method = "textDocument/documentSymbol"
	local clients = vim.lsp.get_clients({ bufnr = bufnr, method = method })
	if #clients == 0 then
		vim.print("No symbols found.")
		return
	end

	local params = { textDocument = vim.lsp.util.make_text_document_params(bufnr) }
	local kind = vim.lsp.protocol.SymbolKind[symbol_kind]

	vim.lsp.buf_request_all(bufnr, method, params, function(responses)
		local items = {}
		local seen = {}
		for _, client in ipairs(clients) do
			local response = responses[client.id]
			if response and not response.err and response.result then
				for _, item in ipairs(vim.lsp.util.symbols_to_items(response.result, bufnr, client.offset_encoding)) do
					if item.kind == kind then
						local key = table.concat({ item.filename, item.lnum, item.col, item.text }, "\0")
						if not seen[key] then
							seen[key] = true
							table.insert(items, item)
						end
					end
				end
			end
		end

		if #items == 0 then
			vim.print("No symbols found.")
			return
		end

		vim.fn.setqflist({}, " ", {
			title = string.format("LSP Symbols [%s]", symbol_kind),
			items = items,
		})

		vim.cmd("bot copen")
	end)
end

return M
