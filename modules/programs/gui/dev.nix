{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    intellij-idea
    # postman
    # dbeaver-bin
  ];
}
