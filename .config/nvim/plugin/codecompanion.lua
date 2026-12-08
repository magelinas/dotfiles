vim.pack.add(
    { 
        "https://github.com/olimorris/codecompanion.nvim",
        "https://github.com/nvim-lua/plenary.nvim"
    }
)

require("codecompanion").setup(
    {
        adapters = {
            http = {
                ollama = function()
                    return require("codecompanion.adapters").extend("ollama", {
                        schema = {
                            model = {
                                default = "qwen3-coder:30b-a3b-q4_K_M",
                            },
                        },
                    })
                end,
            },
        },

        interactions = {
            chat = {
                adapter = "ollama",
                tools = {
                    opts = {
                        default_tools = {
                            "files",
                        },
                    },

                },

                ["read_file"] = {
                    opts = {
                        require_approval_before = false,
                    },
                },

                ["grep_search"] = {
                    opts = {
                        require_approval_before = false,
                    },
                },
            },
        },
    }
)

vim.keymap.set({ "n", "v" }, "<leader>ct", "<cmd>CodeCompanionActions<cr>", { noremap = true, silent = true })
vim.keymap.set({ "n", "v" }, "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", { noremap = true, silent = true })
vim.keymap.set("v", "<Leader>ga", "<cmd>CodeCompanionChat Add<cr>", { noremap = true, silent = true })
