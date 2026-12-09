{
  imports = [
    ./hardware-configuration.nix

    ../../modules/nix
    ../../modules/core
    ../../modules/services
    ../../modules/hardware

    ../../modules/desktop
    ../../modules/desktop/hyprland.nix

    ../../modules/programs
    ../../modules/programs/gaming.nix

    ../../modules/virtualisation
  ];

  networking.hostName = "nixos";
}
