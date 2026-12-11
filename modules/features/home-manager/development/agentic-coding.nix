# This modules holds generic devtools and utilities which are usually installed
# on all my devlopment machines.
_: {
  flake.homeModules.agentic-coding =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.features.home.agentic-coding;
    in
    {
      options.features.home.agentic-coding = {
        enable = lib.mkEnableOption "AI driven development tools";
      };

      config = lib.mkIf cfg.enable {
        home.packages = with pkgs; [
          # Pi coding agent
          pi-coding-agent
          # Github CoPilot CLI
          github-copilot-cli
          # Open Code Claude authentication helper
          opencode-claude-auth
          # Claude Code coding agent
          # shortcut: downloads.claude.ai returns 403 here; remove when the upstream URL is reachable.
          (claude-code.overrideAttrs (old: {
            src = pkgs.fetchurl {
              url =
                lib.replaceStrings
                  [ "https://downloads.claude.ai" ]
                  [ "https://storage.googleapis.com/claude-code-dist-86c565f3-f756-42ad-8dfa-d59b1c096819" ]
                  old.src.url;
              sha256 = old.src.outputHash;
            };
          }))
        ];

        programs.opencode = {
          enable = true;
          settings = {
            plugins = [ "opencode-claude-auth" ];
          };
        };
      };
    };
}
