# System modules (`modules/nixos/`)

Self-contained NixOS system modules. Pure user-level programs go in
`home/programs/`, not here.

## Layout

- `default.nix` — aggregator; import the directory (`./modules/nixos`) in
  `flake.nix` to get every capability module + the `my.nixos` option tree.
- `base.nix` — composite profile, enabled on every machine
  (`my.nixos.base.enable = true`); delegates to capabilities with `mkDefault`.
- `profiles/` — composite capability groups:
  - `graphical.nix` — WM-agnostic desktop services (bluetooth/pipewire/polkit/
    rtkit/gvfs/tumbler/fonts)
  - `laptop.nix` — mobility/power (power-profiles/upower)
- `services/` — one module per system service, gated by
  `my.nixos.services.<name>.enable` (networkmanager/openssh/nix-ld/bluetooth/
  pipewire/rtkit/gvfs/tumbler/power-profiles/upower/polkit/greetd).
- `security/` — security capabilities (`my.nixos.security.firewall.enable`).
- `desktop/` — WM/compositor modules (`my.nixos.desktop.hyprland.enable`).
- `hardware/` — hardware modules (gpu via its own `gpu.*` options).
- `programs/` — system-level program/asset modules (`my.nixos.programs.fonts.enable`).

## Principle

Capability modules are gated by `enable` options and contribute nothing when
disabled. Composite profiles (`base`, `graphical`, `laptop`) enable groups via
`mkDefault`, so machines can opt out of individual pieces.

Login (greetd) is a SEPARATE service module from the WM — it is reusable with
any compositor. Noctalia Greeter is the default greeter option.
