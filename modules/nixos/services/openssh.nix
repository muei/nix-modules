{ config, lib, ... }:
let
  cfg = config.my.nixos.services.openssh;
in
{
  # OpenSSH server — remote administration / deployment.
  # Capability module (my.nixos.services.openssh.enable).
  # Enabled by default via base.nix (mkDefault); machines can opt out.
  options.my.nixos.services.openssh = {
    enable = lib.mkEnableOption "OpenSSH server";
  };

  config = lib.mkIf cfg.enable {
    services.openssh.enable = true;
  };
}
