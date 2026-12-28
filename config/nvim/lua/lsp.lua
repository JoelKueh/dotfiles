-- Diagflow Diagnostic Configuration
local diagflow = require("diagflow")
diagflow.setup({
    scope = 'cursor',
    position = 'top_right',
})

-- Lsp Global Configuration
vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(args)
        -- Get the lsp client that attached
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client then return end

        -- Enable autocompletion
        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, args.buf)
        end
    end
})


-- Custom Lsp Configuration
vim.lsp.config('lua_ls', {settings = { Lua = { diagnostics = { globals = { 'vim' }}}}})

local uvm_home = vim.env.UVM_HOME
local include_indexing = {
    "src/**/*.{sv,svh,v,vh}",
}
if uvm_home and uvm_home ~= "" then
    table.insert(include_indexing, uvm_home .. "/src/**/*.{sv,svh,v,vh}")
end
vim.lsp.config('svlangserver', {
    filetypes = { "verilog", "systemverilog", "verilog_systemverilog" },
    settings = {
        systemverilog = {
            includeIndexing = include_indexing,
            excludeIndexing = {
                "build/**",
                "refs/**",
                "docs/**",
            },
            formatCommand = table.concat({
                "verible-verilog-format",
                "--indentation_spaces=4",
                "--column_limit=120",
                "--assignment_statement_alignment=align",
                "--module_net_variable_alignment=align",
                "--port_declarations_alignment=align",
                "--named_port_alignment=align",
                "--named_parameter_alignment=align",
                "--struct_union_members_alignment=align",
                "--enum_assignment_alignment=align",
                "--formal_parameters_alignment=align",
                "--class_member_variable_alignment=align",
                "--case_items_alignment=align",
            }, " "),
            defines = {
                "UVM_NO_DEPRECATED",
            },
            launchConfiguration = "verilator -sv --lint-only -f build/lint.vc",
        },
    },
})

vim.lsp.enable({
    'clangd',
    'lua_ls',
    'svlangserver',
    'bashls',
    'zls',
    'rust_analyzer',
    'pyright',
    'tinymist',
    'mpls',
})
