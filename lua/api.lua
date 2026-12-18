local M = {

}

function M.curl(url, exit_fn)
	vim.system({"curl", "-fsS", url}, { text = true, stderr = false }, exit_fn)
end


return M
