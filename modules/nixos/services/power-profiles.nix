{ config, lib, ... }:
let
  cfg = config.my.nixos.services.power-profiles;
in
{
  # power-profiles-daemon — power/performance profiles (laptops).
  # Capability module (my.nixos.services.power-profiles.enable).
  # Part of the laptop profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.power-profiles = {
    enable = lib.mkEnableOption "power-profiles-daemon";
  };

  config = lib.mkIf cfg.enable {
    services.power-profiles-daemon.enable = true;
  };
}
