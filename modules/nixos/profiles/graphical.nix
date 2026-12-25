{ config, lib, ... }:
let
  cfg = config.my.nixos.profiles.graphical;
in
{
  # Graphical profile — WM-agnostic GUI platform basics.
  # Composite capability module: enables the system services a desktop needs
  # regardless of which WM/compositor is chosen. Orthogonal to laptop.
  # WM/compositor is a SEPARATE choice (my.nixos.desktop.<wm>), NOT included
  # here — pick one explicitly in the machine config.
  options.my.nixos.profiles.graphical = {
    enable = lib.mkEnableOption "graphical desktop profile";
  };

  config = lib.mkIf cfg.enable {
    my.nixos.services = {
      bluetooth.enable = lib.mkDefault true;
      pipewire.enable = lib.mkDefault true;
      polkit.enable = lib.mkDefault true;
      rtkit.enable = lib.mkDefault true;
      gvfs.enable = lib.mkDefault true;
      tumbler.enable = lib.mkDefault true;
    };
    my.nixos.programs.fonts.enable = lib.mkDefault true;
  };
}
