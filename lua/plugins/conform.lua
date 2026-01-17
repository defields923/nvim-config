return {
    "stevearc/conform.nvim",
    opts = {

        formatters_by_ft = {
            lua = { "stylua" },
        },

        formatters = {
            stylua = {
                -- This ensures conform passes stylua's default command and args.
                inherit = true,
                -- These arguments will be added after stylua's default arguments.
                append_args = {
                    "--indent-type",
                    "Spaces",
                    "--indent-width",
                    "4",
                },
            },
        },
    },
}
