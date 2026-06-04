#!/usr/bin/bash

sudo pacman -S --noconfirm gum

source ./functions.sh

install_yay

for pkg in "${packages[@]}"; do
    check_pkg "$pkg"
done


print_missing

if [[ ${#missing_pkg[@]} -gt 0 ]]; then
    install_confirm
    install_pkg
fi

backup_config
install_config
wall
printf "\n[✓] Installation complete\n"
