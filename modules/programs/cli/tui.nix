{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.pomo.packages.${pkgs.stdenv.hostPlatform.system}.default
    gdu
    btop
    bluetui
    lazygit
    lazydocker
    opencode

    nitch
    tty-clock
    fastfetch
    dwt1-shell-color-scripts # colorscript -l
  ];

  # allow btop to use perf counters without root privileges
  security.wrappers.btop = {
    source = "${pkgs.btop}/bin/btop";
    owner = "root";
    group = "root";
    capabilities = "cap_perfmon=ep";
  };
}
