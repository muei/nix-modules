{ lib, ... }:
{
  # Aggregator for all system modules — import THIS module (or the directory)
  # in flake.nix to get every capability module + the my.nixos option tree.
  #
  # Usage (hosts/<machine>/default.nix):
  #   my.nixos = {
  #     base.enable = true;
  #     profiles.graphical.enable = true;   # desktop services (WM-agnostic)
  #     profiles.laptop.enable = true;      # mobility/power
  #     services.greetd.enable = true;      # login layer (if not in a profile)
  #     desktop.hyprland.enable = true;     # WM choice
  #     # hardware.gpu is configured via its own `gpu.*` options namespace
  #   };
  #
  # Capability modules are gated by my.nixos.<category>.<name>.enable and
  # contribute nothing when disabled. Composite profiles (base, graphical,
  # laptop) enable groups via mkDefault — machines can still opt out.

  imports = [
    # --- composite profiles (enable groups via mkDefault) ---
    ./base.nix
    ./profiles/graphical.nix
    ./profiles/laptop.nix

    # --- capability modules ---
    ./services/networkmanager.nix
    ./services/openssh.nix
    ./services/nix-ld.nix
    ./services/bluetooth.nix
    ./services/pipewire.nix
    ./services/rtkit.nix
    ./services/gvfs.nix
    ./services/tumbler.nix
    ./services/power-profiles.nix
    ./services/upower.nix
    ./services/polkit.nix
    ./services/greetd.nix
    ./security/firewall.nix
    ./desktop/hyprland.nix
    ./hardware/gpu.nix
    ./programs/fonts.nix
    ./input-method.nix
  ];

  # Root namespace — declared here so every capability module's options exist
  # under my.nixos.* (see each module for its own options.*my.nixos.* definitions).
  options.my.nixos = { };
}
