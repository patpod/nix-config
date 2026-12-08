{ self, ... }: {
  flake.homeModules.features = {
    imports = [
      self.homeModules.shell
      self.homeModules.pdf
      self.homeModules.neovim
      self.homeModules.sops
      self.homeModules.gpg
      self.homeModules.gpg-keys
      self.homeModules.ssh
      self.homeModules.ssh-keys
      self.homeModules.git
      self.homeModules.obsidian
      self.homeModules.nix-dev
      self.homeModules.containers
      self.homeModules.kubernetes
      self.homeModules.devtools
      self.homeModules.node-dev
      self.homeModules.markdown-dev
      self.homeModules.python-dev
      self.homeModules.java-dev
      self.homeModules.api-testing
      self.homeModules.database-dev
      self.homeModules.azure-dev
      self.homeModules.iac
      self.homeModules.network-tools
      self.homeModules.agentic-coding
      self.homeModules.herdr
      self.homeModules.rex
    ];
  };
}
