# suggest.zsh — zsh integration for the 'suggest' command helper
#
# Source this from ~/.zshrc:
#   source /path/to/suggest.zsh
#
# The 'suggest' Python script must be in your PATH (e.g. ~/.local/bin/suggest).
#
# How it works:
#   1. `command suggest "$@"` calls the Python executable (bypassing this
#      function) with all arguments forwarded.
#   2. The script handles all interactive I/O via /dev/tty, so it is invisible
#      to the $() subshell; only the confirmed command reaches stdout.
#   3. If the user chose [y], the script exits 0 and prints the command.
#      `print -z` places that command in the ZLE buffer so the user can
#      review or edit it before pressing Enter.
#   4. On [n] or any error the script exits non-zero and nothing is placed
#      on the command line.

suggest() {
    local _cmd
    _cmd=$(command suggest "$@") || return
    [[ -n "$_cmd" ]] && print -z -- "$_cmd"
}
