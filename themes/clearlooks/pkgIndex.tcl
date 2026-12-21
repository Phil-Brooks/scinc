if {[file isdirectory [file join $dir clearlooks]]} {
    package ifneeded ttk::theme::clearlooks 0.1 \
        [list source [file join $dir clearlooks.tcl]]
}

