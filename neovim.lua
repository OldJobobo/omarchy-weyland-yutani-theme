return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#0A0C0A",
        dark_bg = "#080C09",
        darker_bg = "#050806",
        lighter_bg = "#151A16",

        fg = "#C9C3B2",
        dark_fg = "#7A8278",
        light_fg = "#E0DCCB",
        bright_fg = "#FBFBF3",
        muted = "#59665E",

        red = "#B95424",
        yellow = "#D8C638",
        orange = "#D47A22",
        green = "#45A86F",
        cyan = "#56B997",
        blue = "#33806A",
        magenta = "#A89013",
        -- Aether keys Keyword off purple, and only newer aether.nvim builds
        -- alias magenta->purple. Set purple explicitly so keywords never
        -- fall back to the plugin's stock violet.
        purple = "#A89013",
        brown = "#A75F29",

        bright_red = "#E86F32",
        bright_yellow = "#F8D007",
        bright_green = "#64CC91",
        bright_cyan = "#70D9B0",
        bright_blue = "#4CB594",
        bright_magenta = "#D79B29",
        bright_purple = "#D79B29",

        accent = "#D8C638",
        cursor = "#F8D007",
        foreground = "#C9C3B2",
        background = "#0A0C0A",
        selection = "#24372E",
        selection_foreground = "#FBFBF3",
        selection_background = "#24372E",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
