{ config, lib, ... }:
let
  flakeDir = "${config.home.homeDirectory}/Documents/GitHub/nix-config";
in
{
  programs.zsh = {
    shellAliases = {
      # Ensure HM profiles dir exists (Determinate Nix often omits the global one).
      sdr = "mkdir -p ~/.local/state/nix/profiles && sudo darwin-rebuild switch --flake ${flakeDir}/darwin#amagaji-mac";
      # Determinate Nix (`nix.enable = false`) does not pick up nix-darwin's
      # experimental-features, so pass them on the CLI.
      sdu = "nix --extra-experimental-features 'nix-command flakes' flake update --flake ${flakeDir}/darwin";
    };

    # Warn, then run real Homebrew (alias-only stub broke brew / dependent CLIs).
    initContent = lib.mkAfter ''
      brew() {
        echo "Homebrew is strictly managed by nix-darwin. Prefer editing darwin/homebrew.nix." >&2
        if [[ -x /opt/homebrew/bin/brew ]]; then
          /opt/homebrew/bin/brew "$@"
        else
          command brew "$@"
        fi
      }
    '';
  };
}
