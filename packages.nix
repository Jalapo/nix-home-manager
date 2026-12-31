{ pkgs, pkgs-unstable, ... }: {
  home.packages = with pkgs; [
        bind
        mtr
        net-tools
        traceroute
        nmap
        wezterm
        fio
        mdcat
	fish
	pkgs-unstable.fzf
	neovim
	hyprland
	  hyprlauncher
	  waybar
	  font-awesome
	  nerd-fonts.jetbrains-mono
	  hyprpolkitagent
	  hyprpaper
	  swaynotificationcenter
	  xdg-desktop-portal-hyprland
	  wl-clipboard
	  hyprpicker
  ];
}
