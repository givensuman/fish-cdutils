function _fish_cdutils_mkcd --description "Create a new directory and change into it"
    if test (count $argv) -ne 1
        echo "Usage: mkcd <directory_name>"
        return 1
    end

    mkdir -p -- $argv[1]
    and cd $argv[1]
end
