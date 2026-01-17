-- if true then
--     return {}
-- end

return {
  "neovim/nvim-lspconfig",
  dependencies = "nvim-java/nvim-java",
  opts = function(_, opts)
    opts.servers = opts.servers or {}

    opts.servers.ansiblels = {}
    opts.servers.dockerls = {}
    opts.servers.docker_compose_language_service = {}

    opts.servers.bashls = {
      handlers = {
        ["textDocument/publishDiagnostics"] = function(err, res, ...)
          local file_name =
            vim.fn.fnamemodify(vim.uri_to_fname(res.uri), ":t")
          if not file_name:match("^%.env") then
            return vim.lsp.diagnostic.on_publish_diagnostics(
              err,
              res,
              ...
            )
          end
        end,
      },
    }
  end,
}
