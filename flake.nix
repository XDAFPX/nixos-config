{
  description = "my ultimate nixos config! BITCHES";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    yorha-grub = {
      url = "github:OliveThePuffin/yorha-grub-theme";
      flake = false;
    };

    kitty-config = {
      url = "github:XDAFPX/KittyConfig";
      flake = false;
    };
    nvim-config = {
      url = "github:XDAFPX/MyNvimConfig";
      flake = false;
    };
    fastfetch-config = {
      url = "github:XDAFPX/MyFastfetch";
      flake = false;
    };
    helium = {
      url = "github:schembriaiden/helium-browser-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    qylock = {
      url = "github:Darkkal44/qylock";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  }
