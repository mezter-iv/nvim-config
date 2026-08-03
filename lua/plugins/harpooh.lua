return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup({
      settings = {
        save_on_toggle = true,
        sync_on_ui_close = true,
      },
    })

    local keymap = vim.keymap.set

    -- Add current file to harpoon list
    keymap("n", "<leader>a", function()
      harpoon:list():add()
    end, { desc = "Harpoon: Add file" })

    -- Toggle the quick menu (shows/edits the list)
    keymap("n", "<C-e>", function()
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end, { desc = "Harpoon: Toggle quick menu" })

    -- Jump directly to files 1-4
    keymap("n", "<C-h>", function() harpoon:list():select(1) end, { desc = "Harpoon: File 1" })
    keymap("n", "<C-t>", function() harpoon:list():select(2) end, { desc = "Harpoon: File 2" })
    keymap("n", "<C-n>", function() harpoon:list():select(3) end, { desc = "Harpoon: File 3" })
    keymap("n", "<C-s>", function() harpoon:list():select(4) end, { desc = "Harpoon: File 4" })

    -- Cycle through the list
    keymap("n", "<leader>hp", function() harpoon:list():prev() end, { desc = "Harpoon: Previous" })
    keymap("n", "<leader>hn", function() harpoon:list():next() end, { desc = "Harpoon: Next" })

    -- Optional: integrate with telescope for a nicer picker
    -- local conf = require("telescope.config").values
    -- local function toggle_telescope(harpoon_files)
    --   local file_paths = {}
    --   for _, item in ipairs(harpoon_files.items) do
    --     table.insert(file_paths, item.value)
    --   end
    --   require("telescope.pickers").new({}, {
    --     prompt_title = "Harpoon",
    --     finder = require("telescope.finders").new_table({ results = file_paths }),
    --     previewer = conf.file_previewer({}),
    --     sorter = conf.generic_sorter({}),
    --   }):find()
    -- end
    -- keymap("n", "<leader>hh", function() toggle_telescope(harpoon:list()) end, { desc = "Harpoon: Telescope menu" })
  end,
}
