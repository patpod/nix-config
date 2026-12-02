# API testing and contract tooling: a GUI collection runner plus the CLI pieces
# that make the same requests repeatable in CI.
{ ... }:
{
  flake.homeModules.api-testing =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.home.api-testing;
    in
    {
      options.features.home.api-testing = {
        enable = lib.mkEnableOption "API testing and HTTP contract tooling";
      };

      config = lib.mkIf cfg.enable {
        home.packages = with pkgs; [
          # GUI API client with git-friendly, file-based collections
          bruno
          # Plain-text HTTP tests that run in CI and convert from OpenAPI
          hurl
          # OpenAPI linting, validation and doc generation
          redocly
          # Fast one-off HTTP requests from the terminal
          xh
        ];
      };
    };
}
