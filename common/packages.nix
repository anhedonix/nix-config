{ pkgs, ... }:
{
  home = {
    packages = with pkgs; [
      # --- Network ---
      curl # HTTP client

      # --- Editors & multiplexers ---
      neovim # modal text editor
      tmux # terminal multiplexer
      joplin-desktop # note-taking app
      # Newer nixpkgs moved GoLand to the top level; the Linux lock predates that.
      (pkgs.goland or pkgs.jetbrains.goland)
      jetbrains-toolbox

      # --- System monitors ---
      htop # interactive process viewer
      btop # modern resource monitor

      # --- Package management ---
      bun
      uv # Python package and project manager

      # --- Files & search ---
      tree # directory tree listing
      ripgrep # fast recursive search
      eza # modern ls (used by shell aliases)
      bat # cat with syntax highlighting (shell alias)
      rm-improved # safer rm alternative as `rip` (shell alias)

      # --- Git & GitHub ---
      gh # GitHub CLI
      lazygit # terminal UI for git

      # --- Language tooling ---
      nil # Nix language server
      nixd # Nix language server
      biome # JS/TS linter and formatter
      nixfmt # Nix formatter (RFC style)
      prettier # code formatter (parity with Mac Homebrew)
      rustup # Rust toolchain installer

      # --- Media ---
      yt-dlp # video/audio downloader
      ffmpeg # media conversion
      ollama # local LLM runtime

      # --- Typesetting ---
      texliveFull # full TeX Live: pdflatex, latexmk, and PDF packages
    ];
  };
}
