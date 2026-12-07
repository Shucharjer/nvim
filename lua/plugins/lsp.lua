return {
    --  语言服务器
    {
        "neovim/nvim-lspconfig",
        lazy = false,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
        event = "BufEnter",
        opts = {
            ensure_installed = { "lua_ls", "clice", "cmake", "glsl_analyzer" },
            automatic_enable = { exclude = { "clangd" } },
        },
        config = function(_, opts)
            vim.lsp.config("clice", {
                cmd = { "clice", "serve" },
                filetypes = { "c", "cpp", "cuda" },
            })
            require("mason-lspconfig").setup(opts)
        end,
    },
}
