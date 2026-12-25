{ config, lib, ... }:
let
  cfg = config.my.nixos.services.polkit;
in
{
  # polkit — desktop authentication agent (mount/power dialogs).
  # Capability module (my.nixos.services.polkit.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.polkit = {
    enable = lib.mkEnableOption "polkit authentication agent";
  };

  config = lib.mkIf cfg.enable {
    security.polkit.enable = true;
  };
}
