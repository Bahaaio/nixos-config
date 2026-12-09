{ pkgs, ... }:

{
  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };

  environment.systemPackages = with pkgs; [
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
  ];
}
