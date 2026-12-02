{ inputs, ... }:
{
  flake.homeModules.rex =
    { config, lib, ... }:
    let
      cfg = config.features.home.rex;
    in
    {
      imports = [
        inputs.rex.homeModules.default
      ];

      options.features.home.rex = {
        enable = lib.mkEnableOption "Rex multiplexer with a per-user server";
      };

      config = lib.mkIf cfg.enable {
        programs.rex.enable = true;
        services.rex = {
          enable = true;
          # Rex runs its own tailnet node (separate from the system tailscaled).
          tailscale.enable = true;
        };
      };
    };
}
