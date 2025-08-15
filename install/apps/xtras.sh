#!/bin/bash

if [ -z "$OMARCHY_BARE" ]; then

  pacman -S --noconfirm --needed bitwarden bitwarden-cli 
  yay -S --noconfirm --needed \
    gnome-keyring \
    libreoffice \
    xournalpp localsend-bin

  # Packages known to be flaky or having key signing issues are run one-by-one
  for pkg in install do
    yay -S --noconfirm --needed "$pkg" ||
      echo -e "\e[31mFailed to install $pkg. Continuing without!\e[0m"
  done

# Copy over Omarchy applications
source omarchy-refresh-applications || true
