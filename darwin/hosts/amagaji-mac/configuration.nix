{
  pkgs,
  primaryUser,
  ...
}:
{
  networking.hostName = "amagaji-mac";

  # host-specific homebrew casks
  homebrew.casks = [
    # --- Messaging ---
    # "slack" # team chat (use slack@beta in darwin/homebrew.nix)

    # --- Browsers ---
    # Signed cask Firefox can create macOS profiles; nixpkgs Firefox hits
    # NS_ERROR_FILE_ACCESS_DENIED under Application Support/Firefox.
    "firefox"
  ];

  # host-specific home-manager configuration
  home-manager.users.${primaryUser} = {
    home.packages = with pkgs; [
      # --- Editors ---
      emacs-macport # Yamamoto Mac port Emacs (provides `emacs` for Doom)

      # --- Productivity / messaging (previously on nix-dotfiles systemPackages) ---
      notion-app
      telegram-desktop
      the-unarchiver
      stats
      iina
      bitwarden-desktop

      # --- Git & GitHub ---
      # graphite-cli # stacked PR workflow CLI
    ];

    programs = {
      zsh = {
        initContent = ''
          # Source shell functions
          source ${./shell-functions.sh}
        '';
      };
    };
  };
}
