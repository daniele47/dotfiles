# .bashrc

# system configs
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# user specific aliases and functions
if [ -d ~/.config/bashrc.d ]; then
    for rc in ~/.config/bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
