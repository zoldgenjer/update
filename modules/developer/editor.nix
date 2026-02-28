{pkgs, ...}: {
  home.packages = with pkgs; [
    alejandra
    nixd
    starship
    #java-language-server
    typescript-language-server
    vscode-css-languageserver
    vscode-json-languageserver
  ];
  programs.helix = {
    enable = true;
    settings = {
      theme = "solarized_dark";
      editor = {
        line-number = "relative";
        auto-save = true;
        cursorline = true;
      };
    };
    languages = {
      typescript-language-server = {
        command = "${pkgs.typescript-language-server}/bin/typescript-language-server";
        args = ["--stdio"];
        config = {
          documentFormatting = false;
          tsserver = {
            path = "./node_modules/typescript/lib";
            fallbackPath = "${pkgs.typescript}/lib/node_modules/typescript/lib";
            # logVerbosity = "verbose";
          };
          plugins = [
            {
              name = "@vue/typescript-plugin";
              # location = "${vue-language-server}/bin/vue-language-server";
              location = "blahblah"; # doesn't matter, fallback node_modules of project
              languages = ["vue"];
            }
          ];
        };
      };

      vscode-css-language-server = {
        command = "${pkgs.vscode-css-languageserver}/bin/vscode-css-languageserver";
        args = ["--stdio"];
      };

      language = [
        {
          name = "nix";
          auto-format = true;
          formatter = {
            command = "alejandra";
          };
          language-servers = ["nixd"];
        }
        {
          name = "css";
          auto-format = true;
        }
        {
          name = "vue";
          auto-format = true;
          language-servers = ["typescript-language-server"];
        }
        {
          name = "c";
          auto-format = true;
          language-servers = ["clangd"];
        }
        {
          name = "javascript";
          auto-format = true;
          language-servers = ["typescript-language-server"];
        }
        {
          name = "java";
          auto-format = true;
          language-servers = ["java-language-server"];
        }
      ];
    };
  };
}
