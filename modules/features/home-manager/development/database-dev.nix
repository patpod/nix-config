_: {
  flake.homeModules.database-dev =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.home.database-dev;
    in
    {
      options.features.home.database-dev = {
        enable = lib.mkEnableOption "database client tooling";
      };

      config = lib.mkIf cfg.enable {
        home.packages = with pkgs; [
          # PostgreSQL client library and tools (psql, pg_dump)
          libpq
        ];
      };
    };
}
