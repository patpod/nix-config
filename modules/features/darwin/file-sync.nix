_: {
  flake.darwinModules.file-sync =
    { config, lib, ... }:
    let
      cfg = config.features.darwin.file-sync;
    in
    {
      options.features.darwin.file-sync = {
        enable = lib.mkEnableOption "cloud storage sync clients and network share mounting";
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            assertion = config.features.darwin.homebrew.enable;
            message = "features.darwin.file-sync requires features.darwin.homebrew.enable";
          }
        ];

        features.darwin.homebrew.casks = [
          "connectmenow"
          "nextcloud"
          "onedrive"
        ];
      };
    };
}
