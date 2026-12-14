{
  pkgs,
  primaryUser,
  ...
}:
{
  networking.hostName = "amagaji-mac";

  # System PATH (`/run/current-system/sw/bin`) so GUI apps see `emacs` without
  # relying on Home Manager's per-user profile.
  environment.systemPackages = with pkgs; [
    emacs-macport # Yamamoto Mac port Emacs (provides `emacs` for Doom)
  ];

  # Spotlight / Launchpad / Finder: Homebrew casks live in /Applications.
  system.activationScripts.linkEmacsApp.text = ''
    src="${pkgs.emacs-macport}/Applications/Emacs.app"
    dest="/Applications/Emacs.app"
    if [ -d "$src" ]; then
      echo "linking Emacs.app -> $dest" >&2
      rm -rf "$dest"
      ln -s "$src" "$dest"
    fi
  '';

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
      # --- Productivity / messaging (previously on nix-dotfiles systemPackages) ---
      notion-app
      telegram-desktop
      the-unarchiver
      stats
      iina
      bitwarden-desktop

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
