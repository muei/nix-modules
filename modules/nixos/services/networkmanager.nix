{ config, lib, ... }:
let
  cfg = config.my.nixos.services.networkmanager;
in
{
  # NetworkManager — system network management.
  # Capability module (my.nixos.services.networkmanager.enable).
  # Enabled by default via base.nix (mkDefault); machines can opt out.
  options.my.nixos.services.networkmanager = {
    enable = lib.mkEnableOption "NetworkManager";
  };

  config = lib.mkIf cfg.enable {
    networking.networkmanager.enable = true;

    # Boot latency: NetworkManager-wait-online blocks multi-user.target until
    # the link is up — 5.4 s here with a good AP, unbounded behind a bad one.
    # The only unit on this system ordered after network-online.target is
    # docker.service, which does not need connectivity to start. Machines that
    # really need "network is up" at boot can flip this back on.
    systemd.services.NetworkManager-wait-online.enable = false;
  };
}
