local M = {

}

function M.curl(url, on_exit)
	vim.system({"curl", "-fsS", url}, { text = true, stderr = false }, on_exit)
end


return M
