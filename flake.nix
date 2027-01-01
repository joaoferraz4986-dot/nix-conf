{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=v0.7.0";

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    vim-conf = {
      url = "github:joaoferraz4986-dot/vim-conf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    shell-conf = {
      url = "github:joaoferraz4986-dot/shell-conf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ambxst-conf = {
      url = "github:joaoferraz4986-dot/ambxst-conf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    end4-conf = {
      url = "github:joaoferraz4986-dot/end4-conf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    xournal-conf = {
      url = "github:joaoferraz4986-dot/xournal-conf";
      flake = false;
    };

    biblio-ai = {
      url = "github:joaoferraz4986-dot/biblio-ai";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim.follows = "vim-conf/nixvim";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mesa-tomate-driver = {
      url = "github:joaoferraz4986-dot/mesa-tomate-driver";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.home-manager.flakeModules.home-manager
        ./modules/flake
        ./modules/nixos
        ./pkgs
        ./hosts
      ];

      perSystem =
        { system, ... }:
        {
          _module.args.pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
        };
    };
}
