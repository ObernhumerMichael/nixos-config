{
  config,
  osConfig,
  pkgs,
  ...
}:

let
  font = config.stylix.fonts.monospace.name;
  # this repo, so nixd completes the options this system actually uses
  flake = ''(builtins.getFlake "${osConfig.programs.nh.flake}")'';
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.unstable.vscode;

    profiles.default = {
      userSettings = {
        "workbench.sideBar.location" = "right";
        "editor.minimap.enabled" = false;
        "editor.formatOnSave" = true;
        "editor.lineNumbers" = "relative";
        "workbench.panel.showLabels" = false;

        # Fonts
        "chat.editor.fontFamily" = font;
        "debug.console.fontFamily" = font;
        "editor.fontFamily" = font;
        "editor.inlayHints.fontFamily" = font;
        "editor.inlineSuggest.fontFamily" = font;
        "markdown.preview.fontFamily" = font;
        "scm.inputFontFamily" = font;

        # Font Sizes
        "editor.fontSize" = 14;
        "debug.console.fontSize" = 14;
        "chat.editor.fontSize" = 14;
        "terminal.integrated.fontSize" = 14;

        "terminal.integrated.tabs.enabled" = false;
        "git.enableSmartCommit" = true;
        "workbench.colorTheme" = "Catppuccin Mocha";

        "editor.rulers" = [
          80
          120
        ];

        "claudeCode.preferredLocation" = "panel";
        "claudeCode.hideOnboarding" = true;
        "claudeCode.newLook" = true;
        "latex-workshop.latex.tools" = [
          {
            "name" = "latexmk";
            "command" = "latexmk";
            "args" = [
              "-shell-escape"
              "-synctex=1"
              "-interaction=nonstopmode"
              "-file-line-error"
              "-pdf"
              "-outdir=%OUTDIR%"
              "%DOC%"
            ];
            "env" = { };
          }
        ];
        "vim.normalModeKeyBindingsNonRecursive" = [
          {
            "before" = [ "s" ];
            "commands" = [ "leap.findForward" ];
          }
          {
            "before" = [ "S" ];
            "commands" = [ "leap.findBackward" ];
          }
        ];
        "vim.useSystemClipboard" = true;
        "redhat.telemetry.enabled" = false;
        "latex-workshop.formatting.latex" = "latexindent";
        "conventionalCommits.gitmoji" = false;

        # Nix IDE: completion, hover docs and diagnostics via nixd
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "${pkgs.nixd}/bin/nixd";
        "nix.serverSettings".nixd = {
          formatting.command = [ "${pkgs.nixfmt}/bin/nixfmt" ];
          nixpkgs.expr = "import ${flake}.inputs.nixpkgs { }";
          options = {
            nixos.expr = "${flake}.nixosConfigurations.laptop.options";
            home-manager.expr = "${flake}.nixosConfigurations.laptop.options.home-manager.users.type.getSubOptions [ ]";
          };
        };

        "[markdown]" = {
          "editor.defaultFormatter" = "DavidAnson.vscode-markdownlint";
        };
        "[java]" = {
          "editor.defaultFormatter" = "josevseb.google-java-format-for-vs-code";
        };
      };
    };
  };
}
