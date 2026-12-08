_: {
  flake.darwinModules.encryption =
    { config, lib, ... }:
    let
      cfg = config.features.darwin.encryption;
    in
    {
      options.features.darwin.encryption = {
        enable = lib.mkEnableOption "disk and file encryption applications";
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            assertion = config.features.darwin.homebrew.enable;
            message = "features.darwin.encryption requires features.darwin.homebrew.enable";
          }
        ];

        features.darwin.homebrew.casks = [
          "cryptomator"
          # Kernel extension that Cryptomator and VeraCrypt mount volumes through.
          "macfuse"
          "veracrypt"
        ];
      };
    };
}
