-- if false then
--     return {}
-- end

return {
    "mason-org/mason.nvim",
    cmd = {
        "Mason",
        "MasonInstall",
        "MasonUninstall",
        "MasonUninstallAll",
        "MasonLog",
        "MasonUpdate",
        "MasonUpdateAll", -- this cmd is provided by mason-extra-cmds
    },
    opts = {
        registries = {
            "github:nvim-java/mason-registry",
            "github:mason-org/mason-registry",
        },
        ensure_installed = {
            "ansible-lint",
        },
    },
}
