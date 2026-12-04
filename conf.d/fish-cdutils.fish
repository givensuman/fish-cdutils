alias uncd _fish_cdutils_uncd
alias cdup _fish_cdutils_cdup
alias mkcd _fish_cdutils_mkcd
alias recd _fish_cdutils_recd
alias back prevd
alias next nextd

function _fish_cdutils_uninstall --on-event fish-cdutils_uninstall
    functions --erase \
        uncd \
        cdup \
        mkcd \
        recd \
        back \
        next
end
