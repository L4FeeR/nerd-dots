#!/usr/bin/bash

packages=("git" "hyprland" "waybar" "mako" "awww" "rofi"  "fuzzel" "wlogout" "kitty" "firefox")


pacman_pkg=()
wall(){
	printf "\nSetting minimal wallpaper..."
	wall="$HOME/Pictures/wallpapers"
	mkdir -p "$wall" >/dev/null
	cp wall/* "$wall/"
	printf "\n[✓]Wallpaper done\n"
}
backup_config(){
	config_path="$HOME/.config"
	
	if gum confirm "Backup existing config? ";then
		mkdir -p ~/Backup
		tar -cvzf $HOME/Backup/config_backup.tar.gz $config_path/*
	else
		printf "\nSkipped backup\n"
	fi
}


install_yay(){
	if pacman -Q yay > /dev/null 2>&1; then
		printf "\n[✓] yay found"

	else
		printf "\n[✗] yay not found"
		printf "\nInstalling Yay! \n"

		(sudo pacman -S --needed git base-devel && git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si && cd .. && rm -rvf yay )
	fi
}

missing_pkg=()
install_confirm(){
	if gum confirm "Install the dotfile?" ;then 
		printf "Installation on progress!"
	else 
		printf "Installation abort"
		exit
	fi
}

check_pkg(){

if pacman -Q "$1" >/dev/null 2>&1; then 
	printf "\n[✓] $1 found"
else
	printf "\n[✗] $1 not found"
	missing_pkg+=("$1")

fi
}

print_missing(){
	printf  "\n\nMissing Packages : "
	for pkg in "${missing_pkg[@]}";do
		printf "\n$pkg"
	done
	printf "\n"
}

install_pkg() {
	if yay -S --needed --noconfirm "${missing_pkg[@]}";then
		echo ""
	else
		printf "[!] Error installing package \n"
		exit 1
	fi
	missing_pkg=()
}

install_config(){
	printf "Copying config files on ~/.config"
	cp -rvf config/. "$HOME/.config/" 
	printf "\n[✓]Copied successfully\n"
}
