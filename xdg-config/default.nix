{ ... }: {
  xdg.configFile = {
    "fish/conf.d/fzf.fish".source = ./fish/fzf.fish;
    "hypr".source = ./hypr;
  };
}
