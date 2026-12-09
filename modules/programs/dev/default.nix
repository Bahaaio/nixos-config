{ pkgs, ... }:

{
  imports = [ ./lsp.nix ];

  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };

  environment.systemPackages = with pkgs; [
    # toolchains
    gcc
    maven
    go
    gotools
    uv
    nodejs
    pnpm
    typst
    postgresql
    sqlite-interactive

    # apps
    zed-editor
    intellij-idea
    opencode-desktop

    # tui
    lazygit
    lazydocker
    opencode
  ];
}
