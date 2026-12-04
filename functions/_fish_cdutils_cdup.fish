function _fish_cdutils_cdup --description "Change to the parent directory, or a specified number of levels up"
    set -l distance 1
    if test (count $argv) -eq 1
        set distance $argv[1]
    end

    if test (count $argv) -gt 1; or not string match -qr '^[1-9][0-9]*$' -- $distance
        echo "Usage: cdup [distance]"
        return 1
    end

    cd (string repeat -n $distance '../')
end
