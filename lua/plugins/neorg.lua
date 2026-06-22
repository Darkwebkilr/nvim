return {
  {
    "nvim-neorg/neorg",
    lazy = false, -- Neorg'un başlangıçta yüklenmesi ve workspace'leri tanıması için önemli
    version = "*", -- En kararlı sürümü kullan
    opts = {
      configuration = {
        modules = {
          ["core.defaults"] = {},
          ["core.concealer"] = {}, -- İkonları ve biçimlendirmeleri güzelleştirir
          ["core.dirman"] = { -- Çalışma alanlarını (Workspace) yöneten modül
            config = {
              default_workspace = "isler", -- Varsayılan olarak açılacak alan
              workspaces = {
                isler = "~/Notlar/Isler",
                kisisel = "~/Notlar/Kisisel",
              },
            },
          },
        },
      },
    },
  },
}
