{ ... }: {
  xdg.configFile = {
    "fish/conf.d/fzf.fish".source = ./fish/fzf.fish;
    # "hypr/hyprland.lua".source = ./hypr/hyprland.lua;
  };
}
