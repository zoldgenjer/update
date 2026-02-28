{pkgs, ...}: {
  imports = [
    ./terminal.nix
    ./shell.nix
    ./editor.nix
  ];

  home.packages = with pkgs; [
    gh
    nodejs
    typescript
    deno
    yarn
    pnpm
    nodePackages."@nestjs/cli"
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "zoldgenjer";
      user.email = "zoldgenjer@gmail.com";
      init.defaultBranch = "main";
    };

    lfs.enable = true;
  };
}
