{
  description = "Reusable NixOS modules shared across Nix configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, ... }:
    let
      lib = nixpkgs.lib;
      systems = [
        "x86_64-linux"
        "aarch64-linux"
      ];
    in
    {
      # The aggregator provides the `my.nixos.*` option tree and imports every
      # capability module. Individual modules can be imported when a consumer
      # wants a smaller module surface.
      nixosModules = {
        default = ./modules/nixos;
        base = ./modules/nixos/base.nix;
        graphical = ./modules/nixos/profiles/graphical.nix;
        laptop = ./modules/nixos/profiles/laptop.nix;
        hyprland = ./modules/nixos/desktop/hyprland.nix;
        gpu = ./modules/nixos/hardware/gpu.nix;
        inputMethod = ./modules/nixos/input-method.nix;
        fonts = ./modules/nixos/programs/fonts.nix;
        firewall = ./modules/nixos/security/firewall.nix;
      };

      formatter = lib.genAttrs systems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.writeShellScriptBin "treefmt" ''
          export PATH="${pkgs.nixfmt}/bin:$PATH"
          exec ${pkgs.treefmt}/bin/treefmt --config-file ${./treefmt.toml} "$@"
        ''
      );
    };
}
