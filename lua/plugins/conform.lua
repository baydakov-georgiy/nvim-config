return {
  "stevearc/conform.nvim",
  opts = {
    format_on_save = false,
    formatters_by_ft = {
      c = { "clang_format" },
      cpp = { "clang_format" },
    },
    formatters = {
      clang_format = {
        prepend_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" },
      },
    },
  },
}
