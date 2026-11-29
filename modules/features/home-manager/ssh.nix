_: {

  flake.homeModules.ssh =
    {
      config,
      lib,
      ...
    }:
    let
      cfg = config.features.home.ssh;
      sshDir = "${config.home.homeDirectory}/.ssh";
      privateKeyPath = name: "${sshDir}/id_${name}";
    in
    {
      options.features.home.ssh = {
        enable = lib.mkEnableOption "OpenSSH client with sops-managed private keys";

        secretKeysFile = lib.mkOption {
          type = lib.types.path;
          default = ../../users/secrets/ssh.yaml;
          description = ''
            sops-encrypted YAML file holding the private keys. Every entry in
            `keys` must have a top-level entry with the same name.
          '';
        };

        keys = lib.mkOption {
          default = { };
          description = ''
            Registry of SSH keys, keyed by the name of their entry in
            `secretKeysFile`. Each key is installed as `~/.ssh/id_<name>`.
          '';
          type = lib.types.attrsOf (
            lib.types.submodule {
              options = {
                publicKey = lib.mkOption {
                  type = lib.types.str;
                  description = "Public key, written to `~/.ssh/id_<name>.pub`.";
                };

                hosts = lib.mkOption {
                  type = lib.types.listOf lib.types.str;
                  default = [ ];
                  example = [ "forgejo.example.com" ];
                  description = ''
                    ssh `Host` patterns that authenticate with this key only
                    (`IdentitiesOnly yes`).
                  '';
                };
              };
            }
          );
        };
      };

      config = lib.mkIf cfg.enable {
        # The private keys are decrypted by sops-nix into a runtime directory
        # and symlinked into ~/.ssh.
        sops.secrets = lib.mapAttrs' (
          name: _:
          lib.nameValuePair "ssh/${name}" {
            sopsFile = cfg.secretKeysFile;
            key = name;
            path = privateKeyPath name;
            mode = "0600";
          }
        ) cfg.keys;

        home.file = lib.mapAttrs' (
          name: key: lib.nameValuePair ".ssh/id_${name}.pub" { text = "${key.publicKey}\n"; }
        ) cfg.keys;

        programs.ssh = {
          enable = true;
          enableDefaultConfig = false;

          # Directive names are passed through to ssh_config verbatim.
          settings = lib.mkMerge (
            [
              {
                "*" = {
                  AddKeysToAgent = "no";
                  ServerAliveInterval = 60;
                };
              }
            ]
            ++ lib.concatLists (
              lib.mapAttrsToList (
                name: key:
                map (host: {
                  ${host} = {
                    # A list, so keys sharing a host merge instead of conflicting.
                    IdentityFile = [ (privateKeyPath name) ];
                    IdentitiesOnly = true;
                  };
                }) key.hosts
              ) cfg.keys
            )
          );
        };
      };
    };
}
