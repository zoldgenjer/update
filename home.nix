{
  inputs,
  pkgs,
  ...
}: {
  xdg.enable = true;
  imports = [
    ./modules/developer/terminal.nix
    ./modules/developer/shell.nix
    ./modules/developer/editor.nix
    ./modules/developer/common.nix
  ];
  home.username = "irpan";
  home.homeDirectory = "/home/irpan";
  home.stateVersion = "25.11"; # Please read the comment before changing.
  home.sessionVariables = {
    EDITOR = "hx";
  };
  home.file = {
  };

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages = with pkgs; [
    nix-init
    quickshell
    devenv
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs.home-manager.enable = true;
  targets.genericLinux.enable = true;
}
