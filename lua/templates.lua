local templates = {
  html = {
    "<!doctype html>",
    '<html lang="en">',
    "<head>",
    '  <meta charset="UTF-8">',
    '  <meta name="viewport" content="width=device-width, initial-scale=1.0">',
    "  <title></title>",
    "</head>",
    "<body>",
    "",
    "</body>",
    "</html>",
  },

  tex = {
    "\\documentclass{article}",
    "",
    "\\usepackage{amsmath, amssymb}",
    "",
    "\\title{}",
    "\\author{}",
    "\\date{}",
    "",
    "\\begin{document}",
    "",
    "\\maketitle",
    "",
    "",
    "\\end{document}",
  },
}

vim.api.nvim_create_autocmd("BufNewFile", {
  pattern = { "*.html", "*.tex" },
  callback = function()
    local ft = vim.bo.filetype
    local template = templates[ft]

    if template then
      vim.api.nvim_buf_set_lines(0, 0, -1, false, template)
    end
  end,
})
