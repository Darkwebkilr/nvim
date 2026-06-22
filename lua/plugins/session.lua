-- ~/.config/nvim/lua/plugins/auto-session.lua
return {
  "rmagatti/auto-session",
  config = function()
    -- session options ayarı
    vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

    require("auto-session").setup({
      -- Otomatik olarak son session açılmasın
      auto_restore_last_session = false,

      -- Yeni session'lar otomatik kaydedilsin
      auto_save = true,

      -- Kaydedilecek sessionların root klasörü
      root_dir = vim.fn.stdpath("data") .. "/sessions/",

      -- Belirli filetype'lar kaydedilmesin
      bypass_session_filetypes = { "gitcommit", "toggleterm" },

      -- Log seviyesi
      log_level = "info",
    })

    -- Kısayol: Son session'ı manuel açmak
    vim.keymap.set("n", "<leader>rs", function()
      require("auto-session").RestoreSession() -- son session'ı yükle
    end, { desc = "Restore Last Session" })

    -- Kısayol: Yeni temiz session başlatmak (opsiyonel)
    vim.keymap.set("n", "<leader>ns", function()
      require("auto-session").DeleteSession() -- önceki session silinir
      vim.cmd("enew") -- yeni boş buffer açılır
    end, { desc = "New Clean Session" })
  end,
}
