return function(buf)
	local root = vim.fs.root(buf or 0, {
		".git",
		"Cargo.toml",
		"package.json",
		"pyproject.toml",
		"pom.xml",
		"Makefile",
	})
	return root or (vim.uv or vim.loop).cwd()
end
