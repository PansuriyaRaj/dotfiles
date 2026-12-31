if status is-interactive
    # Welcome message: memory, disk, swap and a random saying (config/fastfetch)
    function fish_greeting
        fastfetch
    end

    # Colours while typing. The names are Kitty's slots, which Noctalia fills from the wallpaper
    set -g fish_color_command cyan --bold    # a command that exists; a wrong one is red
    set -g fish_color_param normal           # file names and other words
    set -g fish_color_option yellow          # -a, --help
    set -g fish_color_quote yellow           # "text in quotes"

    # What fish's own folder and git parts show in the prompt
    set -g fish_prompt_pwd_full_dirs 2                       # keep the last two folder names whole
    set -g __fish_git_prompt_showdirtystate yes              # changed files
    set -g __fish_git_prompt_showuntrackedfiles yes          # new files
    set -g __fish_git_prompt_showupstream informative        # commits to push or pull
    set -g __fish_git_prompt_use_informative_chars yes       # clearer symbols
    set -g __fish_git_prompt_color blue

    # Two lines: folder on the left and git on the right, then the command
    function fish_prompt
        set -l arrow (test $status -eq 0; and set_color --bold green; or set_color --bold red)'❯ '
        set -l folder (set_color --bold green)(prompt_pwd)(set_color normal)
        set -l git (fish_git_prompt ' %s')
        set -l space (math $COLUMNS - 1 - (string length --visible $folder))
        echo $folder(string pad --width $space -- "$git")
        echo -n $arrow(set_color normal)
    end

    # Free disk space. It does not ask first; mark a package as wanted with "sudo pacman -D --asexplicit name"
    function cleanup --description "Remove unneeded packages and old package files"
        yay -Yc --noconfirm     # packages nothing needs any more
        sudo paccache -rk2      # keep the last two versions of each package
        sudo paccache -ruk0     # and none of the removed ones
    end
end

# Text editor for git and other programs
set -gx EDITOR micro
