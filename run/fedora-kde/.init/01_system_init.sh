#!/bin/bash

set -euo pipefail

# wipe flatpaks
if command -v flatpak &>/dev/null; then
    flatpak uninstall --all --delete-data -y
fi

function root_init() {
    # dnf packages cleanup
    dnf -y remove akregator dragon kontact khelpcenter gwenview
    dnf -y remove kde-connect kmail korganizer elisa-player akonadi*
    dnf -y remove neochat krfb mediawriter krdc kleopatra
    dnf -y remove kamoso plasma-welcome kdebugsettings kfind kmahjongg
    dnf -y remove kmines skanpage kpat kcharselect plasma-drkonqi
    dnf -y remove im-chooser kjournald kmouth kolourpaint setroubleshoot
    dnf -y remove gnome-abrt firewall-config toolbox plasma-browser-integration flatpak
    dnf -y remove filelight dnf-plugins-core libreoffice-draw libreoffice-impress libreoffice-math
    dnf -y remove kwalletmanager5 plasma-browser-integration
    dnf -y autoremove

    # install codecs
    dnf -y install "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
        "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"
    dnf config-manager setopt fedora-cisco-openh264.enabled=1
    dnf -y swap ffmpeg-free ffmpeg --allowerasing

    # gui apps
    dnf -y install gpxsee keepassxc haruna keepsecret

    # cli utilities
    dnf -y install git bat neovim lsd rclone podman htop
    dnf -y zsh zsh-autosuggestions zsh-syntax-highlighting

    # update
    dnf -y update
}

sudo bash -c "$(declare -f root_init); root_init"
