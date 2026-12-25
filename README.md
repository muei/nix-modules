# nix-modules

Reusable NixOS modules intended to be consumed independently of any personal
configuration.

## Outputs

```nix
nixosModules.default      # aggregator: my.nixos.* option tree + all modules
nixosModules.base
nixosModules.graphical
nixosModules.laptop
nixosModules.hyprland
nixosModules.gpu
nixosModules.inputMethod
nixosModules.fonts
nixosModules.firewall
```

The modules are capability-gated: importing a module does not enable a
service; the consumer explicitly sets options such as:

```nix
my.nixos = {
  base.enable = true;
  profiles.graphical.enable = true;
  profiles.laptop.enable = true;
  desktop.hyprland.enable = true;
  services.greetd.enable = true;
  inputMethod.enable = true;
};
```

`my.nixos.gpu.mode` and the related bus-ID options configure GPU support.

## Dependency boundary

```
nix-private -> nix -> nix-modules
```

These modules know nothing about `yy`, `tp`, `tb`, private repos, hardware
UUIDs, or corporate network values. Personal preferences and concrete hosts
belong in the consuming repositories.

## Verify

```bash
nix flake check --no-build
nix fmt -- --fail-on-change
```
