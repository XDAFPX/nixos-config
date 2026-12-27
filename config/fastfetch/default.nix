{ pkgs, inputs,  ... }:
{
  home.packages = with pkgs; [
    fastfetch
  ];

  xdg.configFile."fastfetch".source = inputs.fastfetch-config;
}
