return {
  "epwalsh/obsidian.nvim",
  version = "*",
  lazy = true,
  ft = "markdown",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  opts = {
    workspaces = {
      {
        name = "personal",
        path = "~/obsidian/vault/",
      },
      -- {
      --   name = "work",
      --   path = "~/vaults/work",
      -- },
    },

    -- Настройка ежедневных заметок
    daily_notes = {
      folder = "dailies",
      date_format = "%Y-%m-%d",
    },

    -- Автосоздание заметок при переходе по ссылкам
    note_id_func = function(title)
      local suffix = ""
      if title ~= nil then
        suffix = title:gsub(" ", "-"):gsub("[^A-Za-z0-9-]", ""):lower()
      else
        for _ = 1, 4 do
          suffix = suffix .. string.char(math.random(65, 90))
        end
      end
      return tostring(os.time()) .. "-" .. suffix
    end,

    -- Отключить предупреждение если vault не в git
    disable_frontmatter = false,

    -- Picker (telescope / fzf-lua / mini.pick)
    picker = {
      name = "telescope.nvim",
    },
  },
}
