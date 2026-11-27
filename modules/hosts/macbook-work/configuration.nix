{ self, ... }:
{

  flake.darwinModules.config = _: {

    nixpkgs.config.allowUnfree = true;

    # Necessary for using flakes on this system.
    nix.settings = {
      experimental-features = "nix-command flakes";
    };

    # Enable zsh on system level to make it the default login shell
    programs.zsh.enable = true;

    # Set Git commit hash for darwin-version.
    system.configurationRevision = self.rev or self.dirtyRev or null;

    # Used for backwards compatibility, please read the changelog before changing.
    # $ darwin-rebuild changelog
    system.stateVersion = 6;

    system.primaryUser = "patrick.podbregar";

    # The platform the configuration will be used on.
    nixpkgs.hostPlatform = "aarch64-darwin";

    # `darwin-rebuild switch --flake .` without an explicit attribute resolves
    # the host from `scutil --get LocalHostName`. macOS silently renames that
    # to `LHQGQ5M2XX-2` when the name collides with another device on the
    # network, which then fails with "does not provide attribute
    # darwinConfigurations.LHQGQ5M2XX-2.system". Pin it so activation keeps
    # the LocalHostName in sync with the flake attribute.
    networking.localHostName = "LHQGQ5M2XX";
  };
}
