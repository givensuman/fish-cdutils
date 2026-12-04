function _fish_cdutils_uncd --description "Change to the previous directory and remove history entry"
    prevd >/dev/null
    # prevd appends the directory just left to the end of dirnext
    and set -g -e dirnext[-1]
end
