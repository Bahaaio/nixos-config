{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    gh
    delta
    wget
    curl
    vim
    ripgrep
    fd
    bat
    eza
    jq
    zoxide
    fzf
    tmux
    sesh
    stow
    procps
    trash-cli

    # archives
    zip
    unzip
  ];
}
