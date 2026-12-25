{ config, lib, ... }:
let
  cfg = config.my.nixos.services.pipewire;
in
{
  # PipeWire — desktop audio (session sound).
  # Capability module (my.nixos.services.pipewire.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.pipewire = {
    enable = lib.mkEnableOption "PipeWire audio";
  };

  config = lib.mkIf cfg.enable {
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
    };
  };
}
