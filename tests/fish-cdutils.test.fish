set -g root (path resolve (status dirname)/..)
set -g tmp (mktemp -d)
set -gx TERM xterm
mkdir -p $tmp/bin $tmp/home $tmp/work

set -gx PATH $tmp/bin $PATH

# Run a script in a fresh interactive shell that has loaded the plugin
function run
    env HOME=$tmp/home root=$root tmp=$tmp fish --no-config --interactive -c "
        set -p fish_function_path \$root/functions
        cd \$tmp/work
        source \$root/conf.d/fish-cdutils.fish
        $argv" 2>&1
end


@test "recd stays put" "$(run 'recd; and path basename $PWD')" = work
@test "cdup moves up the given levels" "$(run 'mkdir -p a/b; cd a/b; cdup 2; path basename $PWD')" = work
@test "cdup rejects zero without moving" "$(run 'cdup 0 >/dev/null; path basename $PWD')" = work
@test "cdup rejects extra arguments without moving" "$(run 'cdup 1 2 >/dev/null; path basename $PWD')" = work
@test "mkcd creates and enters a directory" "$(run 'mkcd x/y; path basename $PWD')" = y
@test "uncd removes only the newest forward entry" "$(run 'set -g dirprev /usr; set -g dirnext /etc; set -l here $PWD; uncd; echo $dirnext')" = /etc

@test "an update event leaves the plugin loaded" "$(run 'emit fish-cdutils_update; functions -q recd; and echo yes')" = yes
@test "uninstall removes what the plugin defined" "$(run 'emit fish-cdutils_uninstall; for f in uncd cdup mkcd recd back next; functions -q $f; and echo $f; end' | string join ' ')" = ""

command rm -rf -- $tmp
