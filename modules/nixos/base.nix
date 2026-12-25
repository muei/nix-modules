{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixos.base;
in
{
  # System-wide base — composite module enabled on EVERY machine.
  # Enabled via my.nixos.base.enable; delegates to capability modules with
  # mkDefault so machines can opt out of individual pieces.
  options.my.nixos.base = {
    enable = lib.mkEnableOption "system-wide base profile";
  };

  config = lib.mkIf cfg.enable {
    # --- delegate to capability modules (all mkDefault, machines can opt out) ---
    my.nixos.services = {
      networkmanager.enable = lib.mkDefault true;
      openssh.enable = lib.mkDefault true;
      nix-ld.enable = lib.mkDefault true;
    };
    my.nixos.security.firewall.enable = lib.mkDefault true;

    # --- nix itself (flakes REQUIRED) ---
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    # NOTE: NO substituter/mirror/GC/maintenance tuning here on purpose — all
    # are personal/network-dependent choices (cache.nixos.org is auto-appended
    # by nixpkgs; gc/optimise cadence varies by disk/rollback needs). They
    # belong in the user repo machine config (hosts/<machine>/default.nix).

    # --- locale (English-first generic default; machines override with their locale) ---
    i18n.defaultLocale = lib.mkDefault "en_US.UTF-8";
    # Generic locale set only — region-specific locales (zh_CN, ...) are a
    # per-user choice (see docs/scenarios.md A-class boundary).
    i18n.supportedLocales = lib.mkDefault [ "en_US.UTF-8/UTF-8" ];

    # --- minimal system packages (programs live in home layer) ---
    environment.systemPackages = with pkgs; [
      neovim
      curl
      git
    ];
  };
}
