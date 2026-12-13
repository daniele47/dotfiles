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
    dnf -y remove neochat krfb mediawriter krdc kleopatra filelight
    dnf -y remove kamoso plasma-welcome kdebugsettings kfind kmahjongg
    dnf -y remove kmines skanpage kpat kcharselect plasma-drkonqi
    dnf -y remove im-chooser kjournald kmouth kolourpaint setroubleshoot
    dnf -y remove gnome-abrt firewall-config plasma-browser-integration kwalletmanager5
    dnf -y remove dnf-plugins-core libreoffice-draw libreoffice-impress libreoffice-math
    dnf -y remove plasma-browser-integration flatpak PackageKit-command-not-found
    dnf -y autoremove

    # avoid pkgs from being reinstalled as weak deps
    printf '%s\n' \
        '[main]' \
        'exclude_from_weak=plasma-browser-integration,kwalletmanager5,PackageKit-command-not-found,flatpak' \
        >/etc/dnf/libdnf5.conf.d/10-init-script.conf

    # install codecs
    dnf -y install "https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm" \
        "https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm"
    dnf config-manager setopt fedora-cisco-openh264.enabled=1
    dnf -y swap ffmpeg-free ffmpeg --allowerasing

    # gui apps
    dnf -y install gpxsee haruna koko keepassxc keepsecret

    # cli utilities
    dnf -y install git bat neovim lsd rclone podman encapsule

    # update
    dnf -y update
}

sudo bash -c "$(declare -f root_init); root_init"
