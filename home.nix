{ config, pkgs, ... }: {
  home.username = "deck";
  home.homeDirectory = "/home/deck";
  home.stateVersion = "26.05";   # set once, never change

  targets.genericLinux.enable = true;  # helps on non-NixOS distros

  home.packages = with pkgs; [
	bind
	mtr
	net-tools
	traceroute
	nmap
	ollama
	wezterm
	fio
	mdcat
  ];

  programs.bash.enable = true;
  programs.home-manager.enable = true;
}
