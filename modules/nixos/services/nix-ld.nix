{ config, lib, ... }:
let
  cfg = config.my.nixos.services.nix-ld;
in
{
  # nix-ld — run prebuilt dynamically-linked binaries on NixOS.
  # Capability module (my.nixos.services.nix-ld.enable).
  # Default libraries (zlib/zstd/gcc-libs/curl/openssl, etc.) cover common
  # prebuilt binaries (e.g. fnm node needs libstdc++ + libatomic).
  # Enabled by default via base.nix (mkDefault); machines can opt out.
  options.my.nixos.services.nix-ld = {
    enable = lib.mkEnableOption "nix-ld (run prebuilt dynamically-linked binaries)";
  };

  config = lib.mkIf cfg.enable {
    programs.nix-ld.enable = true;
  };
}
