{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    zed-editor
    intellij-idea
    opencode-desktop
  ];
}
