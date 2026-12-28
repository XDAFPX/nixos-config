{ inputs, ... }: {
  flake.nixosModules.nvim_app = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      neovim
      tree-sitter
      gcc
      pyright
      roslyn-ls
      lua-language-server
      nil
    ];

    environment.variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };

    home-manager.sharedModules = [
      { xdg.configFile."nvim".source = inputs.nvim-config; }
    ];
  };
}
