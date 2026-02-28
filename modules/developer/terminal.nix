{...}: {
  programs.wezterm = {
    enable = false;
  };

  xdg.configFile."wezterm/wezterm.lua".text = ''
    return {
      font_size = 10,
      color_scheme = 'Solarized (dark) (terminal.sexy)',
      -- WINDOW
      window_padding = {
        left = 14,
        right = 14,
        top = 12,
        bottom = 12,
      },
      -- TAB_BAR
      use_fancy_tab_bar = false,
      hide_tab_bar_if_only_one_tab = true,
      tab_bar_at_bottom = true,
    }
  '';
}
