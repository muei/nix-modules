{ config, lib, ... }:
let
  cfg = config.my.nixos.services.gvfs;
in
{
  # GVfs — virtual filesystem mount/trash support (needed by file managers
  # like nemo: trash, network/remote mounts, recent files).
  # Capability module (my.nixos.services.gvfs.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  options.my.nixos.services.gvfs = {
    enable = lib.mkEnableOption "GVfs (file manager mount/trash support)";
  };

  config = lib.mkIf cfg.enable {
    services.gvfs.enable = true;
  };
}
