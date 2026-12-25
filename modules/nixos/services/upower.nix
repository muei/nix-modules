{ config, lib, ... }:
let
  cfg = config.my.nixos.services.upower;
in
{
  # UPower — battery/device power info (Noctalia battery widget, laptops).
  # Capability module (my.nixos.services.upower.enable).
  # Part of the laptop profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.upower = {
    enable = lib.mkEnableOption "UPower";
  };

  config = lib.mkIf cfg.enable {
    services.upower.enable = true;
  };
}
