{ config, lib, ... }:
let
  cfg = config.my.nixos.services.bluetooth;
in
{
  # Bluetooth — needed by Noctalia's bluetooth widget and BT devices.
  # Capability module (my.nixos.services.bluetooth.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.bluetooth = {
    enable = lib.mkEnableOption "Bluetooth";
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth.enable = true;
  };
}
