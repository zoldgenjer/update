{pkgs, ...}:
{
  home.packages = with pkgs; [
    waybar
  ];

  programs.waybar.enable = true;
  
  xdg.configFile."waybar".source = ./waybar;
}
