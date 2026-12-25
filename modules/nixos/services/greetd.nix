{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixos.services.greetd;
in
{
  # greetd — login manager (auth + session launch).
  # Capability module (my.nixos.services.greetd.enable).
  # Decoupled from any specific WM/compositor: greetd is the login layer,
  # the session it launches (and the greeter UI) is a separate choice.
  # Greeter: Noctalia Greeter (noctalia-greeter, from nixpkgs).
  #
  # Greeter diagnostics: noctalia-greeter-session parks stdout/stderr by
  # default (logs go to syslog). NOCTALIA_GREETER_LOG=stderr makes the greeter
  # log to journald via greetd's unit. `debugLogging` additionally raises the
  # wlroots compositor to WLR_LOG=debug — useful when a cold boot hangs before
  # the greeter draws (DRM/seat backend init), too noisy to keep on normally.
  options.my.nixos.services.greetd = {
    enable = lib.mkEnableOption "greetd login manager";
    debugLogging = lib.mkEnableOption "verbose wlroots logging in the greeter (WLR_LOG=debug)";
  };

  config = lib.mkIf cfg.enable {
    # NOTE: plain assignment (not mkDefault) — the base PATH env for units is
    # injected at higher priority, which would otherwise override a mkDefault
    # attrset wholesale.
    systemd.services.greetd.environment = {
      NOCTALIA_GREETER_LOG = "stderr";
    }
    // lib.optionalAttrs cfg.debugLogging {
      WLR_LOG = "debug";
    };

    services.greetd = {
      enable = true;
      settings = {
        terminal.vt = 1;
        default_session = {
          command = lib.mkDefault "${pkgs.noctalia-greeter}/bin/noctalia-greeter-session";
          user = "greeter";
        };
      };
    };
  };
}
