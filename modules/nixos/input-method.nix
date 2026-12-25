{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixos.inputMethod;
in
{
  # Fcitx5 + Rime Chinese input method (system side).
  # Enabled via my.nixos.inputMethod.enable; fcitx5 starts through its own
  # XDG autostart desktop file under the UWSM-managed Hyprland session.
  # User-level Rime config lives in home/programs/fcitx5.nix.
  options.my.nixos.inputMethod = {
    enable = lib.mkEnableOption "Fcitx5 + Rime Chinese input method";
  };

  config = lib.mkIf cfg.enable {
    i18n.inputMethod = {
      enable = true;
      type = "fcitx5";
      fcitx5 = {
        addons = [
          (pkgs.fcitx5-rime.override {
            # rime-ice must come before rime-data: both ship
            # double_pinyin_flypy.schema.yaml, and the earlier package wins.
            # rime-data's old 小鶴雙拼 defaults to Traditional Chinese; the
            # rime-ice schema defaults to Simplified and matches our
            # default.yaml (double_pinyin_flypy + rime_ice).
            rimeDataPkgs = [
              pkgs.rime-ice
              pkgs.rime-data
            ];
          })
          pkgs.qt6Packages.fcitx5-configtool
        ];
        settings.inputMethod = {
          GroupOrder."0" = "Default";
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "rime";
          };
          "Groups/0/Items/0".Name = "rime";
        };
      };
    };
  };
}
