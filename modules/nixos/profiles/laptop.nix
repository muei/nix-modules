{ config, lib, ... }:
let
  cfg = config.my.nixos.profiles.laptop;
in
{
  # Laptop profile — mobility/power features.
  # Composite capability module: enables the services a laptop needs
  # (power profiles, battery info). Orthogonal to graphical — a laptop
  # typically enables both; a headless laptop can enable only this.
  options.my.nixos.profiles.laptop = {
    enable = lib.mkEnableOption "laptop profile";
  };

  config = lib.mkIf cfg.enable {
    my.nixos.services = {
      power-profiles.enable = lib.mkDefault true;
      upower.enable = lib.mkDefault true;
    };
  };
}
