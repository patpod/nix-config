_: {
  # Key registry shared by all users. The matching private keys live in
  # secrets/ssh.yaml under the same names.
  flake.homeModules.ssh-keys = {
    features.home.ssh.keys = {
      bouncyhaus = {
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICCjm5NwYeS2L6nKYrK57qN+EaDs9F0iQpnKdLlLOKE3 admin@bouncyhaus.com";
        # Server admin key, installed but not tied to any host.
        hosts = [ ];
      };
      bouncyhaus-patrick = {
        publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJk7FzcTcbPl/VM5Ov6t/byKCFPP4ut5tDYPxn7h5WFR patrick@bouncyhaus.com";
        hosts = [ "forgejo.bouncyhaus.com" ];
      };
    };
  };
}
