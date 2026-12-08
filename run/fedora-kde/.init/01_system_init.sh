#!/bin/bash

set -euo pipefail

function root_init() {
    # wipe flatpaks
    if command -v flatpak &>/dev/null; then
        flatpak uninstall --all --delete-data -y
    fi

    # dnf packages cleanup
    dnf -y remove akregator dragon kontact khelpcenter gwenview
    dnf -y remove kde-connect kmail korganizer elisa-player akonadi*
    dnf -y remove neochat krfb mediawriter krdc kleopatra
    dnf -y remove kamoso plasma-welcome kdebugsettings kfind kmahjongg
    dnf -y remove kmines skanpage kpat kcharselect plasma-drkonqi
    dnf -y remove im-chooser kjournald kmouth kolourpaint setroubleshoot
    dnf -y remove gnome-abrt firewall-config toolbox plasma-browser-integration flatpak
    dnf -y remove filelight
    dnf -y autoremove

    # cli utilities
    dnf -y install git bat neovim lsd

    # update
    dnf -y update
}

sudo bash -c "$(declare -f root_init); root_init"
