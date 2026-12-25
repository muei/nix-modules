{ config, lib, ... }:
let
  cfg = config.my.nixos.services.rtkit;
in
{
  # rtkit — realtime scheduling for audio (pipewire threads).
  # Capability module (my.nixos.services.rtkit.enable).
  # Part of the graphical profile alongside pipewire (mkDefault); machines can
  # opt out if audio works fine without realtime priority.
  options.my.nixos.services.rtkit = {
    enable = lib.mkEnableOption "rtkit (realtime audio scheduling)";
  };

  config = lib.mkIf cfg.enable {
    security.rtkit.enable = true;
  };
}
