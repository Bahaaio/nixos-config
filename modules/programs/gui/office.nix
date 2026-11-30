{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    papers
    wordcraft
    deckcraft
  ];
}
