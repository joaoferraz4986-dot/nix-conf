{ inputs, ... }: {
  flake.nixosModules.corePackages =
    { pkgs, ... }:
    let
      _9router = pkgs.callPackage ../../../pkgs/9router/package.nix { };
      mcpNixos = pkgs.mcp-nixos.override {
        python3Packages = pkgs.python3Packages.overrideScope (
          _: prev: {
            fastmcp = prev.fastmcp.overridePythonAttrs (_: {
              doCheck = false;
            });
          }
        );
      };
    in
    {
      nixpkgs.config.allowUnfree = true;

      # Antigravity downloads its native `agy` backend outside the Nix store.
      # nix-ld provides the loader expected by that generic Linux binary.
      programs.nix-ld.enable = true;

      environment.systemPackages = with pkgs; [
        git
        gh
        spring-boot-cli
        androidStudioPackages.dev
        manim
        manim-slides
        claude-code
        _9router
        mcpNixos
        antigravity-cli
        antigravity-ide
        obsidian

        bitwarden-desktop
        bitwarden-cli
        nautilus
        vesktop
        kdePackages.okular
        foliate
        telegram-desktop
        localsend

        mpv
        file-roller
        btop

        kora-icon-theme
        bibata-cursors
        wl-clipboard
        cliphist
        xwayland-satellite
        zip
        gnutar
        gtk3
        gtk4
        adw-gtk3
        libsForQt5.qt5ct
        qt6Packages.qt6ct
        wezterm
        inotify-tools
        fastfetch
        rclone
        fuse3
      ];
    };
}
