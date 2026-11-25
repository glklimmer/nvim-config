---Largest minified XML file that keeps its `xml` filetype. Snacks' bigfile
---check flags any file averaging over 1000 characters per line, which catches
---single-line XML of any size and disables formatting on it. Below this size
---the long line is cheap to highlight and format, so the file stays `xml`;
---above it, bigfile decides as usual. Registered when lazy.nvim imports this
---spec, before any buffer is opened.
local max_minified_xml_size = 256 * 1024

vim.filetype.add({
  pattern = {
    [".*%.xml"] = {
      function(path)
        local size = vim.fn.getfsize(path)
        if size > 0 and size <= max_minified_xml_size then
          return "xml"
        end
      end,
      { priority = 1 },
    },
  },
})

return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        xml = { "xmllint" },
      },
    },
  },
}
