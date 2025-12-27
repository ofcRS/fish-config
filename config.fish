if status is-interactive
    # Commands to run in interactive sessions can go here
    set -a PATH :$HOME/.local/bin
    set -a PATH :$HOME/.bun/bin
    set -a PATH :$HOME/bin
end
