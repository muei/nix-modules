{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixos.programs.fonts;
in
{
  # System-level fonts (available at login screen / greeter).
  # Capability module (my.nixos.programs.fonts.enable).
  # Part of the graphical profile (enabled via mkDefault); machines can opt out.
  # User-level fontconfig is NOT needed — system config covers everything.
  options.my.nixos.programs.fonts = {
    enable = lib.mkEnableOption "system fonts";
  };

  config = lib.mkIf cfg.enable {
    fonts.packages = with pkgs; [
      inter # English UI
      maple-mono.NF-CN # Maple Mono Nerd Font + CN (monospace, 2:1 CN/EN, icons)
      noto-fonts-cjk-sans # Chinese sans (Noto Sans CJK SC)
      noto-fonts-cjk-serif # Chinese serif (Noto Serif CJK SC)
    ];

    fonts.fontconfig = {
      antialias = true;
      hinting.enable = true;
      defaultFonts = {
        monospace = [
          "Maple Mono NF CN"
          "Noto Sans CJK SC"
        ];
        sansSerif = [
          "Inter"
          "Noto Sans CJK SC"
        ];
        serif = [ "Noto Serif CJK SC" ];
      };
    };
  };
}
