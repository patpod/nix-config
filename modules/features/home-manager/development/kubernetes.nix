# Kubernetes tooling for developing and operating clusters from the CLI.
{ ... }:
{
  flake.homeModules.kubernetes =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.home.kubernetes;
    in
    {
      options.features.home.kubernetes = {
        enable = lib.mkEnableOption "Kubernetes tooling";
      };

      config = lib.mkIf cfg.enable {
        home.packages = with pkgs; [
          # Cluster CLI
          kubectl
          # Switch between contexts and namespaces (kubectx / kubens)
          kubectx
          # Terminal UI for browsing workloads and logs
          k9s
          # Real-time log tailing across workloads
          kubetail
          # Local clusters backed by containers
          kind
          # Manifest templating and overlays
          kubernetes-helm
          kustomize
        ];
      };
    };
}
