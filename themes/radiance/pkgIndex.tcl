if {[file isdirectory [file join $dir radiance]]} {
    package ifneeded ttk::theme::radiance 0.1 \
        [list source [file join $dir radiance.tcl]]
}

