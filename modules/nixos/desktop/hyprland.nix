{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixos.desktop.hyprland;
in
{
  # Hyprland WM — compositor layer (system side).
  # Capability module (my.nixos.desktop.hyprland.enable).
  # The login layer (greetd) is a SEPARATE module (my.nixos.services.greetd) —
  # this module only configures the compositor itself (session/portal/dbus).
  # Home-side config is in home/programs/hyprland.nix (imported via the user's
  # home config).
  options.my.nixos.desktop.hyprland = {
    enable = lib.mkEnableOption "Hyprland window manager";
  };

  config = lib.mkIf cfg.enable {
    # Hyprland session (nixpkgs module: enables polkit, portal, session entry)
    # Launch Hyprland under UWSM for full systemd session management (env,
    # XDG autostart, clean shutdown). This also deploys the wayland-
    # session-bindpid unit so the hyprland-uwsm desktop entry works.
    programs.hyprland = {
      enable = true;
      withUWSM = true;
    };

    # Desktop portals — the nixpkgs `programs.hyprland` module already enables
    # xdg.portal and adds hyprland's own portal (portalPackage). Only add the
    # GTK fallback here (the module does NOT add gtk).
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
      ];
    };

    # NOTE: system dbus needs no switch — `services.dbus.enable` is an internal
    # option (default false) since 26.11, the daemon is always started.

    # Default greetd session: pick the UWSM-managed Hyprland entry when greetd is
    # enabled (xdg-autostart such as fcitx5/Rime needs UWSM).
    services.greetd.settings.default_session.command = lib.mkIf config.my.nixos.services.greetd.enable (
      "${pkgs.writeShellScript "noctalia-greeter-session-uwsm" ''
        exec ${pkgs.noctalia-greeter}/bin/noctalia-greeter-session --session 'Hyprland (uwsm-managed)'
      ''}"
    );

    # Display tools (Wayland-common)
    environment.systemPackages = with pkgs; [
      wl-clipboard # clipboard (wl-copy/wl-paste)
      grim # screenshot
      slurp # region select
    ];
  };
}
