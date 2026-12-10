vim.g.mapleader = " "

-- --- Editing & Navigation ---
-- Move selected blocks up and down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines keeping cursor position" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half-page down and center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half-page up and center" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search result centered" })

-- Paste / delete without yanking
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting register" })
vim.keymap.set("v", "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- Copy into system clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "Yank line to system clipboard" })

-- Newline below while staying in normal mode
vim.keymap.set("n", "<S-O>", "o<Esc>k", { desc = "Insert blank line below" })

-- Select everything
vim.keymap.set("n", "<C-a>", "ggVG", { desc = "Select all" })

-- Yank to last non-blank character of line
vim.keymap.set("n", "Y", "yg_", { desc = "Yank to end of line" })

-- Exit insert mode
vim.keymap.set("i", "<C-k>", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("i", "<C-c>", "<Esc>", { desc = "Exit insert mode" })

-- Search in visually selected text
vim.keymap.set("v", "//", [[y/\V<C-R>=escape(@",'/\')<CR><CR>]], { desc = "Search selected text" })

-- Clear search highlights with ESC
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true, desc = "Clear search highlights" })

-- Search & replace word under cursor (moved from <leader>s to avoid prefix conflict with <leader>s* search group)
vim.keymap.set("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Search & replace word under cursor" })

-- Entire buffer text object (mirrors ideavim set textobj-entire)
vim.keymap.set({ "o", "x" }, "ae", ":<C-u>normal! ggVG<CR>", { silent = true, desc = "Around entire buffer" })
vim.keymap.set({ "o", "x" }, "ie", ":<C-u>normal! ggVG<CR>", { silent = true, desc = "Inside entire buffer" })

-- Misc utilities
vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make current file executable" })
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end, { desc = "Source current file" })

-- --- Window & Buffer Management ---
vim.keymap.set("n", "<TAB>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-TAB>", "<cmd>bnext<CR>", { desc = "Next buffer" })

vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

vim.keymap.set("n", "<leader>ww", "<cmd>q<CR>", { desc = "Close window" })
vim.keymap.set("n", "<leader>wb", "<cmd>bdelete<CR>", { desc = "Close buffer" })
vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>wh", "<C-w>s", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>wu", "<C-w>o", { desc = "Unsplit (close other windows)" })
vim.keymap.set("n", "<leader>wm", "<C-w>_<C-w>|", { desc = "Maximize window" })
vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Equalize window sizes" })

-- --- Go to Code (Jump History) ---
vim.keymap.set("n", "gp", "<C-o>", { desc = "Jump back" })
vim.keymap.set("n", "gn", "<C-i>", { desc = "Jump forward" })

-- --- Git / VCS (vim-fugitive) ---
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff" })
vim.keymap.set("n", "<leader>gc", "<cmd>Git commit<CR>", { desc = "Git commit" })
vim.keymap.set("n", "<leader>gp", "<cmd>Git push<CR>", { desc = "Git push" })
vim.keymap.set("n", "<leader>gu", "<cmd>Git pull<CR>", { desc = "Git pull" })
vim.keymap.set("n", "<leader>gs", "<cmd>Git<CR>", { desc = "Git status" })

-- --- Navigation Panels ---
vim.keymap.set("n", "<leader>op", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle project panel" })

-- Toggleable bottom terminal panel (mirrors IntelliJ ActivateTerminalToolWindow)
local term_state = { buf = -1, win = -1 }
local function toggle_terminal()
    if vim.api.nvim_win_is_valid(term_state.win) then
        vim.api.nvim_win_hide(term_state.win)
        term_state.win = -1
        return
    end

    vim.cmd("botright split | resize 15")
    term_state.win = vim.api.nvim_get_current_win()
    if vim.api.nvim_buf_is_valid(term_state.buf) then
        vim.api.nvim_win_set_buf(term_state.win, term_state.buf)
    else
        vim.cmd("terminal")
        term_state.buf = vim.api.nvim_get_current_buf()
    end
    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>ot", toggle_terminal, { desc = "Toggle terminal panel" })
vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

