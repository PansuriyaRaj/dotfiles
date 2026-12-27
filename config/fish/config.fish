if status is-interactive
    # No welcome message
    set -g fish_greeting

    # Prompt: see "fish_config prompt show" for others
    fish_config prompt choose astronaut
end

# Text editor for git and other programs
set -gx EDITOR micro
