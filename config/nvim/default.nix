{ pkgs, inputs, ... }:
{
  home.packages = with pkgs; [
    neovim
    tree-sitter
    gcc

    # language servers
    pyright
    roslyn-ls
    lua-language-server
    nil
  ];

  xdg.configFile."nvim".source = inputs.nvim-config;
}
