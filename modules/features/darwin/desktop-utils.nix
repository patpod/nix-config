{ inputs, ... }:
{
  flake.darwinModules.desktop-utils =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.darwin.desktop-utils;
    in
    {
      options.features.darwin.desktop-utils = {
        enable = lib.mkEnableOption "MacOS Desktop utilities that should be available on all my Macs";
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            assertion = config.features.darwin.homebrew.enable;
            message = "features.darwin.desktop-utils requires features.darwin.homebrew.enable";
          }
        ];

        environment.systemPackages = [
          pkgs.shottr
        ];

        features.darwin.homebrew = {
          taps."nickustinov/tap" = inputs.nickustinov-tap;
          casks = [
            "kde-connect"
            "nickustinov/tap/itsypad"
            "open-design"
            "proton-mail"
            "vivaldi"
          ];
        };
      };
    };
}
