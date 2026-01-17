if false then
    return {}
end

return {
    "nvim-java/nvim-java",
    version = 'v3.0.0',
    opts = {
        root_markers = {
            "settings.gradle",
            "settings.gradle.kts",
            "pom.xml",
            "build.gradle",
            "mvnw",
            "gradlew",
            "build.gradle",
            "build.gradle.kts",
            ".git",
        },
    },
    config = function()
        require("java").setup({
            jdtls = {
                version = "1.43.0",
            },
            java_test = {
                enable = true,
                version = "0.40.0",
            },
            spring_boot_tools = {
                enable = true,
                version = "1.55.1",
            },
        }) -- Setup.
        -- vim.lsp.config("jdtls", {
        --     settings = {
        --         java = {
        --             project = {
        --                 resourceFilters = {
        --                     "target/**",
        --                 },
        --             },
        --             configuration = {
        --                 runtimes = {
        --                     {
        --                         name = "JavaSE-21",
        --                         path = "/Library/Java/JavaVirtualMachines/openjdk-21.jdk",
        --                         default = true,
        --                     },
        --                     {
        --                         name = "JavaSE-17",
        --                         path = "/Library/Java/JavaVirtualMachines/openjdk-17.jdk",
        --                         default = false,
        --                     },
        --                 },
        --             },
        --         },
        --     },
        -- })
        -- vim.lsp.enable("jdtls")
        require("lspconfig").jdtls.setup({
            settings = {
                java = {
                    project = {
                        resourceFilters = {
                            "target/**",
                        },
                    },
                    configuration = {
                        runtimes = {
                            {
                                name = "JavaSE-21",
                                path = "/Library/Java/JavaVirtualMachines/openjdk-21.jdk",
                                default = true,
                            },
                            {
                                name = "JavaSE-17",
                                path = "/Library/Java/JavaVirtualMachines/openjdk-17.jdk",
                                default = false,
                            },
                        },
                    },
                },
            },
        })

        local map = vim.keymap.set

        map("n", "<leader>tjc", "<cmd>JavaTestRunCurrentClass<CR>", {
            desc = "Run current class",
        })
        map("n", "<leader>tjm", "<cmd>JavaTestRunCurrentMethod<CR>", {
            desc = "Run current method",
        })
        map("n", "<leader>tjr", "<cmd>JavaTestViewLastReport<CR>", {
            desc = "Show recent report",
        })
    end,
}
