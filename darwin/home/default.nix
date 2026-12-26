{ config, primaryUser, ... }:
{
  imports = [
    ./shell.nix
    ./dotfiles.nix
    ./wallpaper.nix
  ];

  home.homeDirectory = "/Users/${primaryUser}";

  # pip --user scripts (macOS). Same mechanism as ~/.local/bin in common/.
  home.sessionPath = [
    "${config.home.homeDirectory}/Library/Python/3.9/bin"
  ];
}
