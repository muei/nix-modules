{ config, lib, ... }:
let
  cfg = config.my.nixos.services.tumbler;
in
{
  # Tumbler — thumbnail service for file managers (nemo image/video previews).
  # Capability module (my.nixos.services.tumbler.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.tumbler = {
    enable = lib.mkEnableOption "Tumbler (file manager thumbnails)";
  };

  config = lib.mkIf cfg.enable {
    services.tumbler.enable = true;
  };
}
