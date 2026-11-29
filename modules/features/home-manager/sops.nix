{ inputs, ... }:
{

  # Shared sops setup for Home Manager. Feature modules that need user secrets
  # (gpg, ssh) read the age key location from `sops.age.keyFile`, so it is
  # configured in exactly one place.
  flake.homeModules.sops =
    { config, pkgs, ... }:
    {
      imports = [
        inputs.sops-nix.homeManagerModules.sops
      ];

      home.packages = with pkgs; [
        sops
        age
      ];

      sops = {
        defaultSopsFormat = "yaml";

        # Personal age key. sops itself only looks here on Linux (see the
        # README), so every consumer must pass this path explicitly.
        age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
      };
    };
}
