{
  description = "My first flake, based on Sly-Harvey/NixOS";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dank-greeter = {
      url = "github:AvengeMedia/dank-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dankcalendar = {
      url = "github:AvengeMedia/dankcalendar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms-plugin-registry = {
      url = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # my personal nvim config: provides a home-manager module only
    # (homeModules.default). Plugins are pinned by vim.pack itself, not Nix.
    nvim = {
      url = "github:cglavin50/nvim";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    matugen = {
      url = "github:/InioX/Matugen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # hyprpanel = {
    #   url = "github:Jas-SinghFSU/HyprPanel";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-nebula = {
      url = "github:JustAdumbPrsn/Nebula-A-Minimal-Theme-for-Zen-Browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    niri = {
      url = "github:LuckShiba/niri-flake/includes"; # temp dev branch for includes functionality
      # url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # noctalia = {
    #   url = "github:noctalia-dev/noctalia-shell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   inputs.quickshell.follows = "quickshell"; # re-add a quickshell input above to use this
    # };

    omp = {
      url = "github:nklmilojevic/omp-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    ...
  } @ inputs: let
    inherit (self) outputs; # lets us refer to self.outputs as outputs
    templates = import ./dev-shell;
    settings = {
      username = "cooper";
      EDITOR = "nvim"; # needed? WIP
      browser = "zen";
      terminal = "kitty";

      # system config
      hostname = "nixos-btw";
      timezone = "America/New_York";

      # TODO: generalize for laptop
      system = "x86_64-linux";
    };
    pkgs-unstable = import nixpkgs-unstable {
      system = settings.system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations = {
      ares = nixpkgs.lib.nixosSystem {
        system = settings.system;
        specialArgs =
          {
            inherit
              self
              inputs
              outputs
              pkgs-unstable
              ;
          }
          // settings;
        modules = [./hosts/ares/configuration.nix];
      };
      xps = nixpkgs.lib.nixosSystem {
        system = settings.system;
        specialArgs =
          {
            inherit
              self
              inputs
              outputs
              pkgs-unstable
              ;
          }
          // settings;
        modules = [./hosts/xps/configuration.nix];
      };
    };
  };
}
