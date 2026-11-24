{ inputs, ... }:
{
  flake.homeModules.herdr =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.home.herdr;
    in
    {
      options.features.home.herdr = {
        enable = lib.mkEnableOption "Herdr terminal multiplexer";
      };

      config = lib.mkIf cfg.enable {
        home.packages = [
          inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
        ];
      };
    };
}
