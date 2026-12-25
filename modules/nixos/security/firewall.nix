{ config, lib, ... }:
let
  cfg = config.my.nixos.security.firewall;
in
{
  # Firewall — default network security boundary.
  # Capability module (my.nixos.security.firewall.enable).
  # Enabled by default via base.nix (mkDefault); machines opt out to open ports.
  options.my.nixos.security.firewall = {
    enable = lib.mkEnableOption "firewall";
  };

  config = lib.mkIf cfg.enable {
    networking.firewall.enable = true;
  };
}
