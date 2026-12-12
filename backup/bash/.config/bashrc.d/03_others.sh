# open command if xdg-open is available
if command -v xdg-open &>/dev/null; then
    function open() {
        (for arg in "$@"; do nohup xdg-open "$arg" &>/dev/null & done && :)
    }
fi

# set editor
for editor in nvim vim vi; do
    if command -v "/bin/$editor" &>/dev/null; then
        export EDITOR="$editor"
        break
    fi
done
function vim() {
    "$EDITOR" "$@"
}

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin" ]]; then
    PATH="$HOME/.local/bin:$PATH"
fi
export PATH
