if {![file isdirectory [file join $dir itft1]]} { return }
if {![package vsatisfies [package provide Tcl] 8.4]} { return }

package ifneeded ttk::theme::itft1 0.14 \
    [list source [file join $dir itft1.tcl]]
