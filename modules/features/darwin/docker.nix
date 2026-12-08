{ inputs, ... }:
{
  flake.darwinModules.docker =
    { config, lib, ... }:
    let
      cfg = config.features.darwin.docker;
    in
    {
      options.features.darwin.docker = {
        enable = lib.mkEnableOption "Docker Desktop and Docker sandboxes";
      };

      config = lib.mkIf cfg.enable {
        assertions = [
          {
            assertion = config.features.darwin.homebrew.enable;
            message = "features.darwin.docker requires features.darwin.homebrew.enable";
          }
        ];

        features.darwin.homebrew = {
          taps."docker/tap" = inputs.docker-tap;
          casks = [
            "docker-desktop"
            "docker/tap/sbx"
          ];
        };
      };
    };
}
