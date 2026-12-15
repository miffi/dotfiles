require('vim._core.ui2').enable {
  enable = true,
}

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind

    if kind == 'install' or kind == 'update' then
      if name == 'parinfer-rust' then
	vim.system({ 'cargo', 'build', '--release' }, { cwd = ev.data.path })
      end
      if name == 'blink.cmp' then
	if not ev.data.active then
	  vim.cmd.packadd('blink.lib')
	  vim.cmd.packadd('blink.cmp')
	end
	local cmp = require('blink.cmp')
	cmp.build():pwait()
      end
    end

  end
})

vim.pack.add {
  { src = "https://github.com/eraserhd/parinfer-rust" },
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = 'https://github.com/saghen/blink.lib' },
  { src = 'https://github.com/saghen/blink.cmp' },
  { src = 'https://github.com/chomosuke/typst-preview.nvim', version = vim.version.range("1.*") },
  { src = "https://github.com/Julian/lean.nvim" },
}

vim.o.number = true
vim.o.relativenumber = true

vim.o.tabstop = 8
vim.o.softtabstop = 2
vim.o.shiftwidth = 2
vim.o.breakindent = true
vim.o.signcolumn = 'yes'

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.cmdheight = 0
vim.o.background = 'dark'
vim.cmd.colorscheme "catppuccin-mocha"
vim.api.nvim_create_autocmd({'TextYankPost'}, {
  callback = function(ev)
    vim.hl.hl_op { higroup='Visual', timeout=300 }
  end,
})
vim.o.cursorline = true
vim.o.cursorlineopt = 'number'
vim.o.cursorcolumn = false

vim.o.showcmd = true
vim.o.showcmdloc = 'statusline'

vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
  callback = function() vim.cmd.redrawstatus() end,
})

vim.g.no_racket_maps = 1
vim.g.lean_config = { mappings = true }

vim.keymap.set('!', '<C-BS>', '<C-W>')

vim.lsp.enable {
  'clangd',
  'markdown_oxide',
  'rust_analyzer',
  'terraformls',
  'zls',
  'racket_langserver',
  'ty',
  'ruff',
}
vim.lsp.codelens.enable(true)
-- vim.lsp.inlay_hint.enable(true)

require('blink.cmp').setup({
  keymap = {
    preset = "default",

    ["<Up>"] = false,
    ["<Down>"] = false,

    ["<Tab>"] = false,
    ["<S-Tab>"] = false,

    ["<C-Tab>"] = { "snippet_forward" },
    ["<C-S-Tab>"] = { "snippet_backward" },
  },
  completion = {
    menu = {
      draw = {
	columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } }
      },
    },
  },
})

require('typst-preview').setup {
  debug = true,
  dependencies_bin = {
    tinymist = "tinymist",
    websocat = "websocat",
  },
}

vim.cmd('silent detach!')
