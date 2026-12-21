###
### tactics.tcl (and opening.tcl)
### Copyright (C) 2007  Pascal Georges
###
###
######################################################################
### Solve tactics (mate in n moves for example)
# Progress is stored in the user config file tactics.dat, not in the bases,
# so a new installation of Scid does not reset it
#
### Lichess puzzle support copyright Patrick Goetz 2026
#
# Lichess puzzles (bases/lichess/lichess, https://database.lichess.org/#puzzles, CC0) are all in one base.
# The Event tag has the themes (" fork pin short "), so a theme is a filter with the header search.
# They have a rating (WhiteElo) and the solution, and start with the opponent's move.
# The other bases are checked by the engine, as before.
#
# S.A: Updated a little 6 Sept, 2010
# "Show Solution" checkbox now adds solution as PGN for browsing, and pauses main loop
# ... I still havent checked the "Win Won" functionality

namespace eval tactics {

  set infoEngineLabel ""

  set basePath $::scidBasesDir

  set baseList {}
  # done(dir/base:gameNumber) is 1 if solved, 0 if failed
  array set done {}
  set progressLoaded 0
  # the engine is not started for Lichess puzzles
  set analysisEngine(analyzeMode) 0
  # Lichess puzzles: key "lichess:PuzzleId". tries(key): number of tries, themesOf(key): themes
  array set tries {}
  array set themesOf {}
  set lichess 0
  set rating 1500
  set ratingCount 0
  set ratingText {}
  # -300 easier, 0 normal, 300 harder
  set difficulty 0
  set trainThemes {}
  set theme {}
  set sol {}
  set ply 0
  # marked: the result of the loaded puzzle is recorded (only once)
  set marked 0
  # puzzleHistory: list of {key ok seconds rating date theme gameNumber}, newest last
  set puzzleHistory {}
  set baseKinds {}
  set lichessFile {}
  set lichessThemes {
    mateIn1 mateIn2 mateIn3 mateIn4 mateIn5 mate backRankMate smotheredMate hookMate arabianMate
    anastasiaMate bodenMate doubleBishopMate dovetailMate epauletteMate cornerMate operaMate pillsburysMate
    morphysMate swallowstailMate triangleMate vukovicMate balestraMate blindSwineMate killBoxMate
    fork pin skewer discoveredAttack discoveredCheck doubleCheck deflection attraction clearance
    interference intermezzo xRayAttack capturingDefender hangingPiece trappedPiece sacrifice quietMove
    defensiveMove zugzwang promotion underPromotion advancedPawn enPassant castling exposedKing
    kingsideAttack queensideAttack attackingF2F7 collinearMove pawnEndgame rookEndgame bishopEndgame
    knightEndgame queenEndgame queenRookEndgame opening middlegame endgame crushing advantage equality
    short long veryLong oneMove master masterVsMaster superGM
  }
  set prevScore 0
  set prevLine ""
  set nextEngineMove ""
  set matePending 0
  set askToReplaceMoves_old 0
  set showSolution 0
  set labelSolution {}
  # set labelSolution {. . . . . . }
  set lastGameLoaded 0
  set prevFen ""

  # Don't try to find the exact best move but to win a won game (that is a mate in 5 is ok even if there was a pending mate in 2)
  set winWonGame 0


  ### Current base must contain games with Tactics flag and special **** markers
  # (as prepared by the Find Best Move in analysis annotation).
  # The first var should contain the best move (the next best move
  # is at least 1.0 point away.
  # TODO preset the filter on flag == Tactics to speed up searching

  proc findBestMove {} {
    bind .main.board  <Double-Button-1> ::tactics::findBestMove
    set ::gameInfo(hideNextMove) 1
    if {[winfo exists .pgnWin]} {
      destroy .pgnWin
    }

    set found 0

    if {![sc_base inUse] || [sc_base numGames] == 0} {
      tk_messageBox -type ok -icon info -title {Find Best Move} -message "No games in database"
      return
    }

    busyCursor .
    update

    # Try to find in current game, from current pos (exit vars first)
    catch {
      # if gamenumber == 0, sc_game flag T returns no boolean
      if {[sc_game flag T [sc_game number]]} {
	while {[sc_var level] != 0} { sc_var exit }
	  if {[llength [gotoNextTacticMarker] ] != 0} {
	    set found 1
	  }
      }
    }

    if {!$found} {
      # Then search other 'T' flagged games in DB
      for {set g [expr [sc_game number] +1] } { $g <= [sc_base numGames]} { incr g} {
        if {![sc_game flag T $g]} {
          continue
        }
        sc_game load $g
        # go through all moves and look for tactical markers ****D->
        if {[llength [gotoNextTacticMarker] ] != 0} {
          set found 1
          break
        } else {
          # A tactical flagged game (without ****D-> markers) with non-standard start position,
	  # begins probably with a tactical position.
          if {[sc_game startBoard]} {
	    sc_move start
            set found 1
            break
          }
        }
      }
    }

    unbusyCursor .

    if { ! $found } {
      tk_messageBox -type ok -icon info -title {Find Best Move} -message "No (more) relevant games found."
      sc_game load 1
    } else  {
      sideToMoveAtBottom
    }
    updateBoard -pgn
    ::windows::gamelist::Refresh
    updateTitle
  }

  ################################################################################
  # returns a list with depth score prevscore
  # or an empty list if marker not found

  proc gotoNextTacticMarker {} {
    while {![sc_pos isAt end]} {
      sc_move forward
      set cmt [sc_pos getComment]

      if {[string match {*\*\*\*\*D*->*} $cmt]} {
        # anything non-null
        return $cmt
      }
    }
    return {}
  }


  ### Configuration dialog for Mate in N puzzle
  # (Had some associated core dumps here, possibly when scidBasesDir is wrongly set in config S.A)

  proc config {} {
    global ::tactics::basePath ::tactics::baseList ::tactics::baseDesc tr
    set basePath $::scidBasesDir

    if {[winfo exists .tacticsWin]} {
      destroy .tacticsWin
    }

    set w .configTactics
    if {[winfo exists $w]} {
      raiseWin $w
      return
    }

    update
    toplevel $w
    wm title $w [tr ToolsTrainTactics]
    setWinLocation $w

    if {[sc_base count free] == 0} {
      tk_messageBox -type ok -icon info -title Scid -message "Too many databases are open; close one first"
      return
    }

    loadProgress
    set prevBase [sc_base current]
    # go through all bases and take descriptions
    set baseList {}
    set baseDesc {}
    set ::tactics::baseKinds {}
    set fileList [  lsort -dictionary [ glob -nocomplain -directory $basePath *.si4 ] ]
    foreach file  $fileList {
      if {[sc_base slot $file] == 0} {
        sc_base open [file rootname $file]
        set wasOpened 0
      } else  {
        sc_base switch [sc_base slot $file]
        set wasOpened 1
      }

      set solvedCount 0
      foreach key [array names ::tactics::done -glob "[baseKey $file]:*"] {
        incr solvedCount $::tactics::done($key)
      }
      lappend baseList "$file" "[sc_base description]  ($solvedCount/[sc_base numGames])"
      lappend baseDesc [sc_base description]
      lappend ::tactics::baseKinds engine
      if {! $wasOpened } {
        sc_base switch $prevBase
        sc_base close [sc_base slot $file]
      }
    }

    # then the themes of the Lichess puzzles
    set ::tactics::lichessFile [lichessBase]
    if {$::tactics::lichessFile != {}} {
      foreach {key ok} [array get ::tactics::done lichess:*] {
        if {$ok && [info exists ::tactics::themesOf($key)]} {
          foreach t $::tactics::themesOf($key) { incr solved($t) }
        }
      }
      set slot [sc_base slot $::tactics::lichessFile]
      if {$slot == 0} {
        sc_base open [file rootname $::tactics::lichessFile]
      } else {
        sc_base switch $slot
      }
      set themes {}
      foreach t $::tactics::lichessThemes {
        sc_search header -event "\"* $t *\""
        if {[sc_filter count] > 0} { lappend themes [list [themeName $t] $t [sc_filter count]] }
      }
      sc_filter reset
      sc_base switch $prevBase
      if {$slot == 0} { sc_base close [sc_base slot $::tactics::lichessFile] }
      # a heading line, which cannot be selected
      lappend baseList {} "--- $tr(LichessPuzzles) ---"
      lappend baseDesc {}
      lappend ::tactics::baseKinds heading
      foreach item [lsort -dictionary -index 0 $themes] {
        lassign $item name t n
        lappend baseList $t "$name  ([expr {[info exists solved($t)] ? $solved($t) : 0}]/$n)"
        lappend baseDesc $name
        lappend ::tactics::baseKinds theme
      }
    }

    updateMenuStates
    updateStatusBar
    updateTitle

    frame $w.fconfig -relief raised -borderwidth 1
    label $w.fconfig.l1 -text $tr(ChooseTrainingBase)
    pack $w.fconfig.l1 -pady 3

    frame $w.fconfig.flist

    listbox $w.fconfig.flist.lb -selectmode extended -exportselection 0 \
        -yscrollcommand "$w.fconfig.flist.ybar set" -height 15 -width 30
    bind $w.fconfig.flist.lb <Double-Button-1> "::tactics::start $w"
    bind $w.fconfig.flist.lb <<ListboxSelect>> ::tactics::baseSelected

    scrollbar $w.fconfig.flist.ybar -command "$w.fconfig.flist.lb yview"
    pack $w.fconfig.flist.ybar -side right -fill y
    pack $w.fconfig.flist.lb -side left -fill both -expand 1
    for {set i 1} {$i<[llength $baseList]} {incr i 2} {
      $w.fconfig.flist.lb insert end [lindex $baseList $i]
    }
    $w.fconfig.flist.lb selection set 0

    frame $w.fconfig.reset
    button $w.fconfig.reset.button -text $tr(ResetScores) -command {
      if {[.configTactics.fconfig.flist.lb curselection] != {} && [tk_messageBox -type yesno -parent .configTactics -icon question \
	     -title {Confirm Reset} -message "Confirm resetting \"[::tactics::selDesc]\""] == {yes}} {
	::tactics::resetScores
      }
    }
    # all Lichess themes; each puzzle then comes from one of them
    button $w.fconfig.reset.all -text $tr(SelectAll) -command ::tactics::selectAllThemes
    pack $w.fconfig.reset.button $w.fconfig.reset.all -side left -padx 5

    # in order to limit CPU usage, limit time for analysis (this prevents noise on laptops)
    frame $w.fconfig.flimit
    label $w.fconfig.flimit.blimit -text "$tr(limitanalysis) ($tr(seconds))" -relief flat
    scale $w.fconfig.flimit.analysisTime -orient horizontal -from 1 -to 30 -length 120 \
      -variable ::tactics::analysisTime -resolution 1
    pack $w.fconfig.flimit.blimit -side top
    pack $w.fconfig.flimit.analysisTime -side bottom

    # Lichess puzzles are chosen near the player's rating
    frame $w.fconfig.frating
    label $w.fconfig.frating.l -text "$tr(YourRating) $::tactics::rating"
    pack $w.fconfig.frating.l -side top
    foreach {v t} {-300 PuzzleEasier 0 PuzzleNormal 300 PuzzleHarder} {
      radiobutton $w.fconfig.frating.r$v -text $tr($t) -variable ::tactics::difficulty -value $v
      pack $w.fconfig.frating.r$v -side left
    }

    frame $w.fconfig.fbutton
    dialogbutton $w.fconfig.fbutton.ok -text Ok -command "::tactics::start $w"
    dialogbutton $w.fconfig.fbutton.help -text $tr(Help) -command {helpWindow TacticsTrainer}
    dialogbutton $w.fconfig.fbutton.cancel -text $tr(Quit) -command "focus .main ; destroy $w"
    pack $w.fconfig.fbutton.ok $w.fconfig.fbutton.help $w.fconfig.fbutton.cancel -expand yes -side left -padx 10 -pady 2
    # the list gets the extra space when the window is bigger
    pack $w.fconfig -fill both -expand 1
    pack $w.fconfig.flist -side top -fill both -expand 1
    pack $w.fconfig.reset -side top

    addHorizontalRule $w.fconfig

    pack $w.fconfig.flimit -pady 5 -side top
    if {$::tactics::lichessFile != {}} {
      pack $w.fconfig.frating -pady 5 -side top
    }

    addHorizontalRule $w.fconfig

    pack $w.fconfig.fbutton -pady 5 -side bottom
    bind $w <Configure> "recordWinSize $w"
    bind $w <F1> {helpWindow TacticsTrainer}
  }


  proc start {parent} {
    global ::tactics::analysisEngine ::askToReplaceMoves ::tactics::askToReplaceMoves_old tr

    if {[.configTactics.fconfig.flist.lb curselection] == {}} { return }
    set ::tactics::lichess [selThemes]
    if {$::tactics::lichess} {
      set ::tactics::trainThemes [selFiles]
      set base $::tactics::lichessFile
    } else {
      set base [selFiles]
    }
    set desc [selDesc]

    if {![::tactics::loadBase [file rootname $base] $parent]} {
      return
    }

    destroy $parent

    set ::gameInfo(hideNextMove) 1
    if {[winfo exists .pgnWin]} {
      destroy .pgnWin
    }

    set ::tactics::lastGameLoaded 0

    if { !$::tactics::lichess && ![::tactics::launchengine] } { return }

    set askToReplaceMoves_old $askToReplaceMoves
    set askToReplaceMoves 0

    set w .tacticsWin
    if {[winfo exists $w]} {
      raiseWin $w
      return
    }

    toplevel $w
    wm title $w $desc
    setWinLocation $w
    # because sometimes the 2 buttons at the bottom are hidden
    wm minsize $w 170 170
    frame $w.f1 -relief groove -borderwidth 1
    label $w.f1.labelInfo -textvariable ::tactics::infoEngineLabel -bg linen
    checkbutton $w.f1.cbWinWonGame -text $tr(WinWonGame) -variable ::tactics::winWonGame
    pack $w.f1.labelInfo -expand yes -fill both -side top
    if {!$::tactics::lichess} {
      pack $w.f1.cbWinWonGame -expand yes -fill both -side top
    }

    frame $w.clock
    ::gameclock::new $w.clock 1 100 0
    ::gameclock::reset 1
    ::gameclock::start 1

    frame $w.f2 -relief groove
    checkbutton $w.f2.solution -text $tr(ShowSolution) -variable ::tactics::showSolution \
      -command ::tactics::toggleSolution
    label $w.f2.solved -textvariable ::tactics::labelSolution -wraplength 120
    label $w.f2.rating -textvariable ::tactics::ratingText
    pack $w.f2.solution $w.f2.solved -expand yes -fill both -side top
    if {$::tactics::lichess} {
      pack $w.f2.rating -expand yes -fill both -side top
    }

    frame $w.buttons -relief groove -borderwidth 1
    pack $w.f1 -expand yes -fill both
    pack $w.clock
    pack $w.f2 $w.buttons -expand yes -fill both

    setInfoEngine $tr(LoadingBase)

    button $w.buttons.next -textvar tr(Next) -command {
      ::tactics::stopAnalyze
      # mark game as solved if solution shown
      if {$::tactics::showSolution && !$::tactics::lichess} {
	::tactics::markDone 1
      }
      ::tactics::loadNextGame
    }
    button $w.buttons.history -textvar tr(PuzzleHistory) -command ::tactics::showHistory
    button $w.buttons.close -textvar tr(Quit) -command {::tactics::endTraining ; ::tactics::config}
    pack $w.buttons.next -expand yes -fill both -padx 20 -pady 10
    if {$::tactics::lichess} {
      pack $w.buttons.history -expand yes -fill both -padx 20 -pady 10
    }
    pack $w.buttons.close -expand yes -fill both -padx 20 -pady 10
    bind $w <Destroy> { ::tactics::endTraining }
    bind $w <Configure> "recordWinSize $w"
    bind $w <F1> { helpWindow TacticsTrainer }

    setInfoEngine "---"
    ::tactics::loadNextGame
    if {!$::tactics::lichess} {
      ::tactics::mainLoop
    }
  }
  ################################################################################
  #
  ################################################################################
  proc endTraining {} {
    set w .tacticsWin
    bind $w <Destroy> {}
    ::tactics::stopAnalyze
    cancelTimers
    destroy .tacticsHistory
    # the game was changed by the training, but must not be saved
    catch {sc_game load $::tactics::lastGameLoaded}
    ::file::Close

    set ::askToReplaceMoves $::tactics::askToReplaceMoves_old
    focus .main
    destroy $w

    set ::gameInfo(hideNextMove) 0

    catch { ::uci::closeUCIengine $::tactics::engineSlot }
  }

  proc toggleSolution {} {
    global ::tactics::showSolution ::tactics::labelSolution ::tactics::analysisEngine

    if {$::tactics::lichess} {
      cancelTimers
      if {$showSolution} {
        markResult 0
        # reload the game, so the solution can be browsed
        sc_game load $::tactics::lastGameLoaded
        sc_move start
        sc_move forward
        set labelSolution [lrange $::tactics::sol 1 end]
        updateBoard -pgn
      } else {
        set labelSolution {}
        setupGame
      }
      return
    }

    if {$showSolution} {
      # pause main loop
      after cancel ::tactics::mainLoop
      if {![sc_pos isAt start]} {
	# not sure why...but have to move back one
	sc_move back
      }

      # add solution
      sc_move addSan $analysisEngine(moves)

      sc_move start

      set labelSolution $analysisEngine(moves)
      if {$analysisEngine(score) != {-327.0}} {
	append labelSolution "\n(score $analysisEngine(score))"
      }
    } else  {
      # restart this game
      sc_game load $::tactics::lastGameLoaded
      after 1000  ::tactics::mainLoop
      set labelSolution {}
    }
    updateBoard -pgn
    update
  }

  proc resetScores {} {
    set lb .configTactics.fconfig.flist.lb
    set sel [$lb curselection]
    if {[selThemes]} {
      # the Lichess puzzles with one of the selected themes
      set themes [selFiles]
      foreach key [array names ::tactics::done lichess:*] {
        set hit [expr {$themes == {}}]
        foreach t $themes {
          if {[info exists ::tactics::themesOf($key)] && [lsearch -exact $::tactics::themesOf($key) $t] >= 0} { set hit 1 }
        }
        if {$hit} { unset ::tactics::done($key) }
      }
    } else {
      foreach key [array names ::tactics::done -glob "[baseKey [selFiles]]:*"] {
        unset ::tactics::done($key)
      }
    }
    saveProgress
    # new counts in the list
    destroy .configTactics
    config
    $lb selection clear 0 end
    foreach i $sel { $lb selection set $i }
  }

  ################################################################################
  # Progress: "dir/base:gameNumber" of each puzzle, 1 solved, 0 failed

  proc baseKey {file} {
    set base [file rootname $file]
    return "[file tail [file dirname $base]]/[file tail $base]"
  }

  proc loadProgress {} {
    if {$::tactics::progressLoaded} { return }
    set ::tactics::progressLoaded 1
    catch {source [scidConfigFile tactics]}
  }

  proc saveProgress {} {
    if {[catch {open [scidConfigFile tactics] w} f]} { return }
    puts $f "array set ::tactics::done [list [array get ::tactics::done]]"
    puts $f "array set ::tactics::tries [list [array get ::tactics::tries]]"
    puts $f "array set ::tactics::themesOf [list [array get ::tactics::themesOf]]"
    puts $f "set ::tactics::rating $::tactics::rating"
    puts $f "set ::tactics::ratingCount $::tactics::ratingCount"
    puts $f "set ::tactics::puzzleHistory [list [lrange $::tactics::puzzleHistory end-999 end]]"
    close $f
  }

  proc markDone {ok} {
    set ::tactics::done([baseKey [sc_base filename]]:[sc_game number]) $ok
    saveProgress
  }

  ################################################################################
  # Lichess puzzles

  # mateIn2 -> "Mate in 2"
  proc themeName {theme} {
    if {$theme == {}} { return "Mix of all" }
    regsub -all {([A-Z])} $theme { \1} name
    regsub {in([0-9])} [string tolower $name] {in \1} name
    set name [string map {"super g m" "super GM" "x ray" x-ray "f2 f7" f2/f7 morphys "Morphy's" pillsburys "Pillsbury's"} $name]
    return [string toupper $name 0]
  }

  # The user may have changed the bases directory, so also look where Scid is installed
  proc lichessBase {} {
    foreach dir [list $::scidBasesDir [file join $::scidShareDir bases]] {
      set file [file join $dir lichess lichess.si4]
      if {[file exists $file]} { return $file }
    }
    return {}
  }

  # Selected old base (file), or selected Lichess themes ({} if all are selected)
  proc selFiles {} {
    set files {}
    foreach i [.configTactics.fconfig.flist.lb curselection] {
      lappend files [lindex $::tactics::baseList [expr {$i * 2}]]
    }
    if {[llength $files] > 1 && [llength $files] == [llength [lsearch -all $::tactics::baseKinds theme]]} {
      return {}
    }
    return $files
  }

  proc selThemes {} {
    set i [lindex [.configTactics.fconfig.flist.lb curselection] 0]
    return [expr {$i != {} && [lindex $::tactics::baseKinds $i] == "theme"}]
  }

  # Names of the selection, for titles and messages
  proc selDesc {} {
    set names {}
    foreach i [.configTactics.fconfig.flist.lb curselection] {
      lappend names [lindex $::tactics::baseDesc $i]
    }
    if {[llength $names] > 3} { set names [concat [lrange $names 0 2] ...] }
    return [join $names ", "]
  }

  # The heading cannot be selected, and several bases only of the Lichess themes
  proc baseSelected {} {
    set lb .configTactics.fconfig.flist.lb
    foreach i [$lb curselection] {
      if {[lindex $::tactics::baseKinds $i] == "heading"} { $lb selection clear $i }
    }
    if {[llength [$lb curselection]] > 1} {
      foreach i [$lb curselection] {
        if {[lindex $::tactics::baseKinds $i] != "theme"} { $lb selection clear $i }
      }
    }
  }

  proc selectAllThemes {} {
    set lb .configTactics.fconfig.flist.lb
    $lb selection clear 0 end
    set i 0
    foreach kind $::tactics::baseKinds {
      if {$kind == "theme"} { $lb selection set $i }
      incr i
    }
  }

  proc gameKey {} {
    if {[regexp {PuzzleId "([^"]*)"} [sc_game tags get Extra] -> id]} { return lichess:$id }
    return "[baseKey [sc_base filename]]:[sc_game number]"
  }

  ### Record the result of a Lichess puzzle (1 solved, 0 failed), once for each time it is loaded.
  # Only the first try changes the rating
  proc markResult {ok} {
    global ::tactics::done ::tactics::rating ::tactics::ratingCount
    if {$::tactics::marked} { return }
    set ::tactics::marked 1
    set key [gameKey]
    if {![info exists done($key)]} {
      set pr [sc_game tags get WhiteElo]
      set k [expr {$ratingCount < 30 ? 40 : 20}]
      set old $rating
      set rating [expr {round($rating + $k * ($ok - 1.0 / (1 + pow(10, ($pr - $rating) / 400.0))))}]
      incr ratingCount
      set ::tactics::ratingText "$::tr(Rating) $pr\n$::tr(YourRating) $rating ([format %+d [expr {$rating - $old}]])"
    }
    set done($key) $ok
    set ::tactics::themesOf($key) [string trim [sc_game tags get Event]]
    lappend ::tactics::puzzleHistory [list $key $ok [expr {abs([::gameclock::getSec 1])}] [sc_game tags get WhiteElo] \
      [clock seconds] $::tactics::theme [sc_game number]]
    incr ::tactics::tries($key)
    if {[winfo exists .tacticsHistory]} { showHistory }
    saveProgress
  }

  ### Lichess puzzles already played, with the last try: green solved, red failed. Click to play again
  proc showHistory {} {
    global ::tactics::tries
    set w .tacticsHistory
    set head [list $::tr(PuzzleTheme) # $::tr(Rating) $::tr(Time) $::tr(Date) $::tr(PuzzleTries)]
    set fmt "%-20s"
    foreach h [lrange $head 1 end] min {6 4 5 8 2} {
      append fmt "  %[expr {max($min, [string length $h])}]s"
    }
    set line [format $fmt {*}$head]
    if {[winfo exists $w]} {
      raiseWin $w
    } else {
      toplevel $w
      wm title $w $::tr(PuzzleHistory)
      setWinLocation $w
      text $w.t -width [string length $line] -height 20 -font font_Fixed -cursor hand2 -yscrollcommand "$w.y set"
      scrollbar $w.y -command "$w.t yview"
      pack $w.y -side right -fill y
      pack $w.t -side left -fill both -expand 1
      $w.t tag configure 1 -background PaleGreen
      $w.t tag configure 0 -background pink
      bind $w <Configure> "recordWinSize $w"
      bind $w <Escape> "destroy $w"
    }
    $w.t configure -state normal
    $w.t delete 1.0 end
    $w.t insert end $line\n
    set i 0
    foreach h [lreverse $::tactics::puzzleHistory] {
      lassign $h key ok sec elo date theme g
      if {![string match lichess:* $key] || [info exists shown($key)]} { continue }
      set shown($key) 1
      set n [expr {[info exists tries($key)] ? $tries($key) : 1}]
      set time [format "%d:%02d" [expr {$sec / 60}] [expr {$sec % 60}]]
      set values [list [string range [themeName $theme] 0 19] [string range $key 8 end] $elo $time \
        [clock format $date -format %y-%m-%d] $n]
      $w.t insert end "[format $fmt {*}$values]\n" [list $ok h[incr i]]
      $w.t tag bind h$i <ButtonRelease-1> [list ::tactics::replay $key $g $theme]
    }
    $w.t configure -state disabled
  }

  # the puzzle keeps the theme it was chosen for
  proc replay {key g {theme {}}} {
    if {![winfo exists .tacticsWin] || $g < 1 || $g > [sc_base numGames]} { return }
    # the puzzle must be in this base
    sc_game load $g
    if {[gameKey] != $key} {
      catch {sc_game load $::tactics::lastGameLoaded}
      return
    }
    cancelTimers
    ::tactics::resetValues
    set ::tactics::theme $theme
    loadLichess $g
  }

  ### A random Lichess puzzle of this theme ({}: all), not solved, with a rating from lo to hi
  proc pickGame {theme lo hi} {
    if {$theme == {}} {
      sc_search header -welo [list $lo $hi]
    } else {
      sc_search header -event "\"* $theme *\"" -welo [list $lo $hi]
    }
    set n [sc_filter count]
    if {$n == 0} { return 0 }
    # start at a random puzzle and take the next one not solved
    set g [sc_filter index [expr {1 + int(rand() * $n)}]]
    for {set i 0} {$i < $n} {incr i} {
      if {$g == 0} { set g [sc_filter next 0] }
      sc_game load $g
      if {$g != $::tactics::lastGameLoaded && !([info exists ::tactics::done([gameKey])] && $::tactics::done([gameKey]))} {
        return $g
      }
      set g [sc_filter next $g]
    }
    return 0
  }

  ### A Lichess puzzle near the player's rating (plus difficulty). With several themes, each puzzle
  # comes from a random one, so that each comes equally often. Nothing near: look further away
  proc pickLichess {} {
    set lo [expr {$::tactics::rating + $::tactics::difficulty - 100}]
    set hi [expr {$lo + 200}]
    set order {}
    foreach theme $::tactics::trainThemes { lappend order [list [expr {rand()}] $theme] }
    set themes {}
    foreach item [lsort -real -index 0 $order] { lappend themes [lindex $item 1] }
    if {$themes == {}} { set themes [list {}] }
    for {set more 0} {$more < 4000} {incr more 100} {
      foreach theme $themes {
        set g [pickGame $theme [expr {$lo - $more}] [expr {$hi + $more}]]
        if {$g != 0} {
          set ::tactics::theme $theme
          return $g
        }
      }
    }
    return 0
  }

  proc loadLichess {g} {
    sc_game load $g
    set ::tactics::lastGameLoaded $g
    wm title .tacticsWin "Lichess: [themeName $::tactics::theme]"
    ::gameclock::reset 1
    ::gameclock::start 1
    ::tree::refresh
    ::windows::stats::Refresh
    updateMenuStates
    updateTitle
    updateStatusBar
    setupGame
  }

  ### Read the solution and show the opponent's first move, then it is the player's turn
  proc setupGame {} {
    cancelTimers
    set ::tactics::sol {}
    sc_move start
    while {![sc_pos isAt end]} {
      sc_move forward
      lappend ::tactics::sol [sc_game info previousMoveNT]
    }
    sc_move start
    set ::tactics::ply 0
    set ::tactics::ratingText "$::tr(YourRating) $::tactics::rating"
    setInfoEngine "---"
    sc_move forward
    sideToMoveAtBottom
    sc_move back
    updateBoard -pgn
    after 800 ::tactics::firstMove
  }

  proc cancelTimers {} {
    after cancel ::tactics::mainLoop
    after cancel ::tactics::firstMove
    after cancel ::tactics::reply
  }

  proc puzzleSolved {} {
    ::gameclock::stop 1
    markResult 1
    setInfoEngine $::tr(PuzzleSolved) PaleGreen3
    raiseWin .tacticsWin
    focus .tacticsWin.buttons.next
  }

  proc firstMove {} {
    sc_move forward
    set ::tactics::ply 1
    updateBoard -pgn -animate
    ::tactics::mainLoop
  }

  ### Check the player's move against the stored solution (any mate is accepted), and play the reply
  proc storedLoop {} {
    global ::tactics::sol ::tactics::ply

    if {[isPlayerTurn]} {
      after 200 ::tactics::mainLoop
      return
    }
    if {[sc_pos location] != $ply + 1} {
      # position was changed with move back / forward etc
      sc_game load $::tactics::lastGameLoaded
      setupGame
      return
    }
    set move [sc_game info previousMoveNT]
    if {$move != [lindex $sol $ply] && [string index $move end] != "#"} {
      # wrong move: take it back
      ::board::waitForAnimation
      markResult 0
      sc_move back
      updateBoard -pgn
      setInfoEngine "$move ?  $::tr(WrongMove)" PaleVioletRed
      after 200 ::tactics::mainLoop
      return
    }
    incr ply
    if {[string index $move end] == "#" || $ply >= [llength $sol]} {
      puzzleSolved
      return
    }
    setInfoEngine $::tr(GoodMove) PaleGreen3
    # short pause, so the opponent's reply can be seen
    after 600 ::tactics::reply
  }

  proc reply {} {
    set move [lindex $::tactics::sol $::tactics::ply]
    if {[sc_game info nextMoveNT] == $move} {
      sc_move forward
    } else {
      sc_move addSan $move
    }
    incr ::tactics::ply
    updateBoard -pgn -animate
    if {$::tactics::ply >= [llength $::tactics::sol]} {
      puzzleSolved
      return
    }
    after 200 ::tactics::mainLoop
  }

  proc loadNextGame {} {
    ::tactics::resetValues
    setInfoEngine $::tr(LoadingGame)
    if {$::tactics::lichess} {
      set g [pickLichess]
      if {$g == 0} {
        tk_messageBox -title Scid -icon info -type ok -message $::tr(AllExercisesDone)
        return
      }
      loadLichess $g
      return
    }
    set newGameFound 0
    # find a game not solved
    set prefix "[baseKey [sc_base filename]]:"
    for {set g [ expr $::tactics::lastGameLoaded +1 ] } { $g <= [sc_base numGames]} { incr g} {
      if {![info exists ::tactics::done($prefix$g)] || !$::tactics::done($prefix$g)} {
        sc_game load $g
        set newGameFound 1
        break
      }
    }
    # it seems we finished the serial
    if {! $newGameFound } {
      tk_messageBox -title Scid -icon info -type ok -message $::tr(AllExercisesDone)
      return
    }
    set ::tactics::lastGameLoaded $g

    sideToMoveAtBottom

    ::gameclock::reset 1
    ::gameclock::start 1

    updateBoard -pgn
    set ::tactics::prevFen [sc_pos fen]
    ::tree::refresh
    ::windows::stats::Refresh
    updateMenuStates
    updateTitle
    updateStatusBar
    ::tactics::startAnalyze
    ::tactics::mainLoop
  }
  ################################################################################
  # flips the board if necessary so the side to move is at the bottom
  ################################################################################
  proc sideToMoveAtBottom {} {
    if { [sc_pos side] == "white" && [::board::isFlipped] || [sc_pos side] == "black" &&  ![::board::isFlipped] } {
      toggleRotateBoard
    }
  }

  ################################################################################
  #
  ################################################################################

  # We should probably disable "flip board" button, as it breaks game
  proc isPlayerTurn {} {
    if { [sc_pos side] == "white" &&  ![::board::isFlipped] || \
         [sc_pos side] == "black" &&  [::board::isFlipped] } {
      return 1
    } else {
      return 0
    }
  }

  ################################################################################
  #
  ################################################################################
  proc exSolved {} {
    ::tactics::stopAnalyze
    ::gameclock::stop 1
    markDone 1
    if {$::tactics::showSolution} {
      return
    }
    tk_messageBox -title Scid -icon info -type ok -message $::tr(MateFound)
    ::tactics::loadNextGame
  }
  ################################################################################
  # Handle the case where position was changed not during normal play but certainly with
  # move back / forward / rewind commands
  ################################################################################
  proc abnormalContinuation {} {
    ::tactics::stopAnalyze
    ::tactics::resetValues
    ::tree::refresh
    ::windows::stats::Refresh
    updateMenuStates
    updateTitle
    updateStatusBar
    if { [sc_pos side] == "white" && [::board::isFlipped] \
      || [sc_pos side] == "black" &&  ![::board::isFlipped] } {
      ::board::flip .main.board
    }
    updateBoard -pgn
    set ::tactics::prevFen [sc_pos fen]
    ::tactics::startAnalyze
    ::tactics::mainLoop
  }

  ################################################################################
  # waits for the user to play and check the move played
  ################################################################################
  proc mainLoop {} {
    global ::tactics::prevScore ::tactics::prevLine ::tactics::analysisEngine ::tactics::nextEngineMove

    after cancel ::tactics::mainLoop

    if {$::tactics::lichess} {
      storedLoop
      return
    }

    if {[sc_pos fen] != $::tactics::prevFen && [sc_pos isAt start]} {
      ::tactics::abnormalContinuation
      return
    }

    # is this player's turn (which always plays from bottom of the board)
    if { [::tactics::isPlayerTurn] } {
      after 1000  ::tactics::mainLoop
      return
    }

    set ::tactics::prevFen [sc_pos fen]

    # check if player's move is a direct mate : no need to wait for engine analysis in this case
    set move_done [sc_game info previousMove]
    if { [string index $move_done end] == "#"} { ::tactics::exSolved; return }

    # if the engine is still analyzing, wait the end of it
    if {$analysisEngine(analyzeMode)} { vwait ::tactics::analysisEngine(analyzeMode) }

    if {[sc_pos fen] != $::tactics::prevFen  && [sc_pos isAt start]} {
      ::tactics::abnormalContinuation
      return
    }

    # the player moved and analysis is over : check if his move was as good as expected
    set prevScore $analysisEngine(score)
    set prevLine $analysisEngine(moves)
    ::tactics::startAnalyze

    # now wait for the end of analyzis
    if {$analysisEngine(analyzeMode)} { vwait ::tactics::analysisEngine(analyzeMode) }
    if {[sc_pos fen] != $::tactics::prevFen  && [sc_pos isAt start]} {
      ::tactics::abnormalContinuation
      return
    }

    # compare results
    set res [::tactics::foundBestLine]
    if {  $res != ""} {
      tk_messageBox -title Scid -icon info -type ok -message "$::tr(BestSolutionNotFound)\n$res"
      # take back last move so restore engine status
      set analysisEngine(score) $prevScore
      set analysisEngine(moves) $prevLine
      markDone 0
      sc_move back
      updateBoard -pgn
      set ::tactics::prevFen [sc_pos fen]
    } else  {
      catch { sc_move addSan $nextEngineMove }
      set ::tactics::prevFen [sc_pos fen]
      updateBoard -pgn
      if { $::tactics::matePending } {
        # continue until end of game
      } else  {
        setInfoEngine $::tr(GoodMove)
        markDone 1
      }
    }

    after 1000 ::tactics::mainLoop
  }
  ################################################################################
  # Returns "" if the user played the best line, otherwise an explanation about the missed move :
  # - guessed the same next move as engine
  # - mate found in the minimal number of moves
  # - combinaison's score is close enough (within 0.5 point)
  ################################################################################
  proc foundBestLine {} {
    global ::tactics::analysisEngine ::tactics::prevScore ::tactics::prevLine ::tactics::nextEngineMove ::tactics::matePending
    set score $analysisEngine(score)
    set line $analysisEngine(moves)

    set s [ regsub -all "\[\.\]{3} " $line "" ]
    set s [ regsub -all "\[0-9\]+\[\.\] " $s "" ]
    set nextEngineMove [ lindex [ split $s ] 0 ]
    set ply [ llength [split $s] ]

    # check if the player played the same move predicted by engine
    set s [ regsub -all "\[\.\]{3} " $prevLine "" ]
    set s [ regsub -all "\[0-9\]+\[\.\] " $s "" ]
    set prevBestMove [ lindex [ split $s ] 1 ]
    if { [sc_game info previousMoveNT] == $prevBestMove} {
      return ""
    }

    # Case of mate
    if { [string index $prevLine end] == "#"} {
      set matePending 1
      #  Engine may find a mate then put a score != 300 but rather 10
      if {[string index $line end] != "#"} {
        if {! $::tactics::winWonGame } {
          return $::tr(MateNotFound)
        } else  {
          # win won game but still have to find a mate
          if {[sc_pos side] == "white" && $score < -300 || [sc_pos side] == "black" && $score > 300} {
            return ""
          } else  {
            return $::tr(MateNotFound)
          }
        }
      }
      # Engine found a mate, search in how many plies
      set s [ regsub -all "\[\.\]{3} " $prevLine "" ]
      set s [ regsub -all "\[0-9\]+\[\.\] " $s "" ]
      set prevPly [ llength [ split $s ] ]
      if { $ply > [ expr $prevPly - 1 ] && ! $::tactics::winWonGame } {
        return $::tr(ShorterMateExists)
      } else  {
        return ""
      }
    } else  {
      # no mate case
      set matePending 0
      set threshold 0.5
      if {$::tactics::winWonGame} {
        # Only alert when the advantage clearly changes side
        if {[sc_pos side] == "white" && $prevScore < 0 && $score >= $threshold  || \
              [sc_pos side] == "black" &&  $prevScore >= 0 && $score < [expr 0 - $threshold]  } {
          return "$::tr(ScorePlayed) $score\n$::tr(Expected) $prevScore"
        } else  {
          return ""
        }
      }
      if {[ expr abs($prevScore) ] > 3.0 } { set threshold 1.0 }
      if {[ expr abs($prevScore) ] > 5.0 } { set threshold 1.5 }
      # the player moved : score is from opponent side
      if {[sc_pos side] == "white" && $score < [ expr $prevScore + $threshold ] || \
            [sc_pos side] == "black" && $score > [ expr $prevScore - $threshold ] } {
        return ""
      } else  {
        return "$::tr(ScorePlayed) $score\n$::tr(Expected) $prevScore"
      }
    }
  }

  ################################################################################
  # Loads a base bundled with Scid (in ./bases directory)
  ################################################################################
  proc loadBase {name parent} {

    if {[sc_base count free] == 0} {
      tk_messageBox -type ok -icon info -title Scid -message "Too many databases are open; close one first" -parent $parent
      return 0
    }
    # check if the base is already opened
    if {[sc_base slot $name] != 0} {
      sc_base switch [sc_base slot $name]
    } else  {
      if { [catch { sc_base open $name }] } {
        tk_messageBox -type ok -icon warning -title Scid -message "Unable to open base" -parent $parent
        return 0
      }
    }
    ::tree::refresh
    ::windows::stats::Refresh
    updateMenuStates
    updateBoard -pgn
    updateTitle
    updateStatusBar
    return 1
  }

  ################################################################################
  ## resetValues
  #   Resets global data.
  ################################################################################
  proc resetValues {} {
    set ::tactics::prevScore 0
    set ::tactics::prevLine ""
    set ::tactics::nextEngineMove ""
    set ::tactics::matePending 0
    set ::tactics::showSolution 0
    set ::tactics::labelSolution ""
    set ::tactics::prevFen ""
    set ::tactics::ratingText ""
    set ::tactics::marked 0
  }

  ################################################################################
  #
  ################################################################################
  proc  restoreAskToReplaceMoves {} {
    set ::askToReplaceMoves $::tactics::askToReplaceMoves_old
  }

  ################################################################################
  #
  ################################################################################
  proc setInfoEngine { s { color linen } } {
    set ::tactics::infoEngineLabel $s
    .tacticsWin.f1.labelInfo configure -background $color
  }

  ################################################################################
  #  Will start engine
  # in case of an error, return 0, or 1 if the engine is ok
  ################################################################################
  proc launchengine {} {
    global ::tactics::analysisEngine

    set analysisEngine(analyzeMode) 0

    # Use Toga
    set index 0
    foreach e $::engines(list) {
      if { [string equal -nocase -length 4 [lindex $e 0] "toga" ] } {
	# Start engine in analysis mode
        set ::tactics::engineSlot $index
	::uci::startSilentEngine $index
	return 1
      }
      incr index
    }

    # failsafe only ???
    set ::tactics::engineSlot 0

    tk_messageBox -type ok -icon warning -parent . -title Scid \
      -message "Unable to find engine.\nPlease configure engine with Toga as name"
    return 0

  }

  # ======================================================================
  # sendToEngine:
  #   Send a command to a running analysis engine.
  # ======================================================================
  proc sendToEngine {text} {
    ::uci::sendToEngine $::tactics::engineSlot $text
  }

  # ======================================================================
  # startAnalyzeMode:
  #   Put the engine in analyze mode
  # ======================================================================
  proc startAnalyze {} {
    global ::tactics::analysisEngine ::tactics::analysisTime
    setInfoEngine "$::tr(Thinking) ..." PaleVioletRed
    .tacticsWin.f2.solution configure -state disabled

    # Check that the engine has not already had analyze mode started:
    if {$analysisEngine(analyzeMode)} {
      ::tactics::sendToEngine  "exit"
    }

    set analysisEngine(analyzeMode) 1
    after cancel ::tactics::stopAnalyze
    ::tactics::sendToEngine "position fen [sc_pos fen]"
    ::tactics::sendToEngine "go infinite"
    after [expr 1000 * $analysisTime] ::tactics::stopAnalyze
  }

  # ======================================================================
  # stopAnalyzeMode:
  #   Stop the engine analyze mode
  # ======================================================================
  proc stopAnalyze {} {
    global ::tactics::analysisEngine ::tactics::analysisTime
    # Check that the engine has already had analyze mode started:
    if {!$analysisEngine(analyzeMode)} { return }

    set pv [lindex $::analysis(multiPV$::tactics::engineSlot) 0]
    set analysisEngine(score) [lindex $pv 1]
    set analysisEngine(moves) [lindex $pv 2]

    set analysisEngine(analyzeMode) 0
    ::tactics::sendToEngine  "stop"
    setInfoEngine $::tr(AnalyzeDone) PaleGreen3
    .tacticsWin.f2.solution configure -state normal
  }

}

###
### End of file: tactics.tcl
###
# ------------------------------------------------------------------------------------------
### opening.tcl: part of Scid.
### Copyright (C) 2007  Pascal Georges
### Copyright (C) 2026  stevenaaus
###

namespace eval opening {
  set repBase -1
  # list of elements of type fenMovesEvalList (fen move1 nag1 .... movei nagi)
  set allLinesFenList {}
  set fenMovesEvalList {}
  # list of hash lists, one list per game (a game = a line)
  set allLinesHashList {}
  set hashList {}

  set playerBestMove 1
  set opBestMove 1
  set onlyFlaggedLines 0
  set repColor "w"
  set resetStats 0

  set movesLoaded 0
  set fenLastUpdate 0
  set fenLastStatsUpdate 0
  set lastMainLoopFen 0
  set lastMainLoopFlipped [sc_pos side]

  # parameters for opening trainer window
  set tCM {}
  set lastCMFen {}
  set lastCMGames {}
  set lastCM -1
  set listStats {} ;# list of {fen x y z t} where x:good move played, y:dubious move, z:move out of rep, t:position played

  ################################################################################
  # Configuration
  ################################################################################
  proc config {} {
    global tr ::opening::playerBestMove ::opening::opBestMove ::opening::repColor ::opening::maxDepth ::opening::removeGames

    set w .openingConfig
    if {[winfo exists $w]} {
      raiseWin $w
      return
    }
    if {[winfo exists .openingWin]} {
      raiseWin .openingWin
      return
    }

    toplevel $w
    wm title $w $tr(Repertoiretrainingconfiguration)
    setWinLocation $w
    frame $w.f0 -relief groove

    radiobutton $w.f0.rbRepColorW -value w -variable ::opening::repColor -text $tr(White)
    radiobutton $w.f0.rbRepColorB -value b -variable ::opening::repColor -text $tr(Black)
    radiobutton $w.f0.rbRepColorWB -value wb -variable ::opening::repColor -text $tr(Both)
    pack $w.f0.rbRepColorW $w.f0.rbRepColorB $w.f0.rbRepColorWB -side left  -expand yes -fill both

    frame $w.f1
    checkbutton $w.f1.cbPlayerBestMove -text $tr(PlayerBestMove) -variable ::opening::playerBestMove
    checkbutton $w.f1.cbOpBestMove -text $tr(OpponentBestMove) -variable ::opening::opBestMove
    checkbutton $w.f1.cbRemoveGames -text $tr(RemoveGames) -variable ::opening::removeGames
    checkbutton $w.f1.cbOnlyFlaggedLines -text $tr(OnlyFlaggedLines) -variable ::opening::onlyFlaggedLines
    checkbutton $w.f1.cbResetStats -text $tr(resetStats) -variable ::opening::resetStats
    frame       $w.f1.maxDepth
    label       $w.f1.maxDepth.label -textvar ::tr(MaxPly)
    entry       $w.f1.maxDepth.entry -textvar ::opening::maxDepth -width 4 -justify center
    pack        $w.f1.maxDepth.label $w.f1.maxDepth.entry -padx 5 -anchor w -side left
    pack $w.f1.cbPlayerBestMove $w.f1.cbOpBestMove $w.f1.cbRemoveGames $w.f1.cbOnlyFlaggedLines $w.f1.cbResetStats $w.f1.maxDepth -anchor w -side top

    frame $w.f2
    dialogbutton $w.f2.ok -text Ok -command "destroy $w ; ::opening::openRep"
    dialogbutton $w.f2.help -text $tr(Help) -command {helpWindow OpeningTrainer}
    dialogbutton $w.f2.cancel -text $tr(Quit) -command "focus . ; destroy $w"
    pack $w.f2.ok $w.f2.help $w.f2.cancel -expand yes -side left -padx 20 -pady 10

    pack $w.f0 $w.f1 $w.f2 -side top -fill both

    bind $w <F1> {helpWindow OpeningTrainer}
    bind $w <Escape> "destroy $w"
    bind $w <Destroy> ""
    bind $w <Configure> "recordWinSize $w"
  }
  ################################################################################
  # Open a repertoire
  ################################################################################
  proc openRep {} {
    global ::windows::switcher::base_types ::opening::repColor ::opening::repBase ::opening::fenLastUpdate
    global ::opening::allLinesHashList ::opening::allLinesFenList ::opening::lastCMFen ::opening::lastCM
    global ::opening::CMGames ::opening::lastCMGames
    set allLinesHashList {}
    set allLinesFenList
    set lastCMFen {}
    set lastCM -1
    set tCM {}
    set lastCMGames {}

    set fenLastUpdate 0
    if {$::opening::resetStats} {
      set ::opening::listStats {}
    } else  {
      loadStats
    }

    set repBase -1
    set typeW [lsearch $base_types {Openings for White} ]
    set typeB [lsearch $base_types {Openings for Black} ]
    set typeWB [lsearch $base_types {Openings for either color} ]

    for {set x 1} {$x <= [ expr [sc_base count total]-1 ]} {incr x} {
      if {![sc_base inUse $x]} {
        continue
      }
      set type [sc_base type $x]
      if {$type == $typeW && $repColor == "w" || $type == $typeB && $repColor == "b" || $type == $typeWB && $repColor == "wb"} {
        set repBase  $x
        break
      }
    }

    if {$repBase == -1} {
      tk_messageBox -title $::tr(Repertoirenotfound) -type ok -icon warning -message $::tr(NoRepertoireFound)
      return
    }

    sc_base switch $repBase
    loadRep "$repBase - [sc_base filename $repBase]" "[sc_base description]"
    sc_base switch clipbase

    if {$::opening::movesLoaded == 0} {
      tk_messageBox -title $::tr(Repertoirenotfound) -type ok -icon error -message "No moves loaded."
      sc_base switch $repBase
      return
    }

    # add a blank game for training in clipbase
    sc_game new
    sc_game tags set -event $::tr(Openingtrainer)
    sc_game save 0
    # flip board if Black Repo S.A
    if {$repColor == "b" && ![::board::isFlipped]} {
      ::board::flip .main.board
    }
    updateBoard -pgn -animate
    ::windows::gamelist::Refresh
    updateTitle

    ::opening::openingWin
    ::opening::mainLoop
  }
  ################################################################################
  # Loads a repertoire
  # Go through all games and variations and build a tree of positions encountered
  ################################################################################
  proc loadRep {name desc} {
    global ::opening::repBase ::opening::fenMovesEvalList ::opening::allLinesFenList \
        ::opening::allLinesHashList ::opening::hashList ::opening::onlyFlaggedLines \
        ::opening::movesLoaded ::opening::lastCMFen

    set movesLoaded 0
    set allLinesFenList {}
    set allLinesHashList {}
    set lastCMFen {}
    set hashList {}
    set fenMovesEvalList {}

    # This progressWindow is broken for big databases S.A
    # Maybe it's just cpu busy because of "lsort -unique $hashList" below

    progressWindow Scid $::tr(Loadingrepertoire) $::tr(Cancel) ::opening::sc_progressBar
    set ::opening::interrupt 0
    busyCursor .
    update 

    set numGames [sc_filter count]
    set g [sc_filter first]
    set idx 1
    while {$g > 0 && ! $::opening::interrupt} {
      updateProgressWindow $idx $numGames
      if {$onlyFlaggedLines && ![sc_game flag WhiteOpFlag $g] && ![sc_game flag BlackOpFlag $g]} {
        set g [sc_filter next $g]
        continue
      }
      set fenMovesEvalList {}
      set hashList  {}
      sc_game load $g
      sc_move start
      parseGame
      lappend allLinesFenList $fenMovesEvalList
      set hashList [lsort -unique $hashList]
      lappend allLinesHashList $hashList
      set g [sc_filter next]
      incr idx
    }

    closeProgressWindow
    unbusyCursor .
  }

  proc sc_progressBar {} {
    set ::opening::interrupt 1
  }

  ################################################################################
  # parse one game and fill the list
  ################################################################################
  proc parseGame {} {
    while {![sc_pos isAt vend] && [sc_pos location] < $::opening::maxDepth} {
      fillFen
      # Go through all variants
      for {set v 0} {$v < [sc_var count]} {incr v} {
        # enter each var (beware the first move is played)
        sc_var enter $v
        parseVar
      }
      # now treat the main line
      sc_move forward
    }
  }
  ################################################################################
  # parse recursively variants.
  ################################################################################
  proc parseVar {} {
    while {![sc_pos isAt vend] && [sc_pos location] < $::opening::maxDepth} {
      fillFen
      # Go through all variants
      for {set v 0} {$v < [sc_var count]} {incr v} {
        sc_var enter $v
        fillFen
        # we are at the start of a var, before the first move : start recursive calls
        parseVar
      }
      sc_move forward
    }
    # at the end of a var : exit it
    sc_var exit
  }
  ################################################################################
  # fill the tree with repertoire information
  # we are at a given position :
  # - fill hash list in order to speed up searches
  # - fill fenMovesEvalList with {fen {move eval} {move eval} .... }
  ################################################################################
  proc fillFen {} {
    global ::opening::fenMovesEvalList ::opening::hashList ::opening::movesLoaded

    if {[sc_pos isAt vend] && [sc_var count] == 0 } {
      return
    }

    set fen [lrange [sc_pos fen] 0 3]
    set newFen {}
    set moves {}
    set newIndex -1
    incr movesLoaded

    lappend hashList [sc_pos hash]

    # check if the fen already exists in the list
    for {set i 0} { $i < [llength $fenMovesEvalList]} {incr i} {
      set f [lindex $fenMovesEvalList $i]
      if {[lindex $f 0] == $fen} {
        set newFen $fen
        set moves [lindex $f 1]
        set newIndex $i
        break
      }
    }
    set newFen $fen

    # the main move
    if {! [sc_pos isAt vend] } {
      set m [sc_game info nextMove]
      sc_move forward
      set nag [sc_pos getNags]
      sc_move back
      if {[lsearch $moves $m] == -1 } {
        lappend moves $m $nag
      } else  {
        # the move already exists : check if NAG values are coherent
        set lmoves [lsearch -all $moves $m]
        foreach i $lmoves {
          if {[lindex $moves [expr $i +1]] != $nag} {
            puts "redundancy and incoherence $m $nag for $newFen"
          }
        }
      }
    }
    # Go through all variants
    for {set v 0} {$v < [sc_var count]} {incr v} {
      sc_var enter $v
      set nag [sc_pos getNags]
      set m [sc_game info previousMove]
      if {[lsearch $moves $m] == -1 } {
        lappend moves $m $nag
      } else  {
        # the move already exists : check if NAG values are coherent
        set lmoves [lsearch -all $moves $m]
        foreach i $lmoves {
          if {[lindex $moves [expr $i +1]] != $nag} {
            puts "var redundancy and incoherence $m $nag for $newFen"
          }
        }
      }
      sc_var exit
    }

    # put the newFen in the list
    if {$newIndex == -1} {
      lappend fenMovesEvalList [list $fen $moves ]
    } else  {
      lset fenMovesEvalList $newIndex [list $fen $moves]
    }
  }
  ################################################################################
  # main loop called every second to trigger playing
  ################################################################################
  proc mainLoop {} {
    global ::opening::allLinesHashList ::opening::allLinesFenList

    after cancel ::opening::mainLoop

    # Handle case of player's turn (which always plays from bottom of the board)
    if {[sc_pos side] == "white" &&  ![::board::isFlipped] || [sc_pos side] == "black" &&  [::board::isFlipped]} {
      # it is player's turn : update UI
      ::opening::updateCMdisplay
      ::opening::updateStats
      after 1000 ::opening::mainLoop
      return
    }

    # check the position has not been treated already
    if {[sc_pos fen] == $::opening::lastMainLoopFen && [::board::isFlipped] == $::opening::lastMainLoopFlipped} {
      after 1000 ::opening::mainLoop
      return
    }

    # the player moved : check if his move was in the repertoire and as good as expected
    set move_done [sc_game info previousMove]
    if { $move_done != "" } {
      sc_move back
      set cm [getCM]
      sc_move forward
      # No move available : reached the end of a line
      if { [llength $cm] == 0 } {
        ::opening::updateCMdisplay
        ::opening::updateStats
        after 1000 ::opening::mainLoop
        return
      }

      # we know there are some CM
      set l [lsearch -all $cm $move_done]
      # move not in repertoire
      if {[llength $l] == 0} {
        tk_messageBox -type ok -message $::tr(Movenotinrepertoire) -icon info -parent .main.board
        sc_move back
        sc_game truncate
        addStats -good 0 -dubious 0 -absent 1 -total 1
        ::opening::updateCMdisplay
        ::opening::updateStats
        updateBoard -pgn -animate
        after 1000 ::opening::mainLoop
        return
      }

      # The move played is in repertoire !
      set moveOK 1

      if {$::opening::playerBestMove} {
        foreach i $l {
          if {! [ ::opening::isGoodMove [ lindex $cm [expr $i+1] ] ] } {
            addStatsPrev -good 0 -dubious 1 -absent 0 -total 1
            set moveOK 0
            set nag [ lindex $cm [expr $i+1] ]
            break
          }
        }

        # The move is not good : offer to take back
        if {!$moveOK} {
          # addStatsPrev -good 0 -dubious 0 -absent 1 -total 0
          set answer [tk_messageBox -icon question -title $::tr(OutOfOpening) -type yesno \
              -message "$::tr(yourmoveisnotgood) ($nag) \n $::tr(DoYouWantContinue)" ]
          if {$answer == "no"} {
            sc_move back
            updateBoard -pgn
            after 1000 ::opening::mainLoop
            return
          }
        } else  { ;# the move is a good one
          addStatsPrev -good 1 -dubious 0 -absent 0 -total 1
        }
      } else  { ;# player is allowed to play bad moves
        foreach i $l {
          set goodMove 1
          if {! [ ::opening::isGoodMove [ lindex $cm [expr $i+1] ] ] } {
            set goodMove 0
            break
          }
        }
        if {$goodMove} {
          addStatsPrev -good 1 -dubious 0 -absent 0 -total 1
        } else  {
          addStatsPrev -good 1 -dubious 1 -absent 0 -total 1
        }
      }

    }
    # end of player's move check
    # now it is computer's turn
    set cm [getCM]

    if {[llength $cm] != 0} {
      ::opening::play $cm
    }
    set ::opening::lastMainLoopFen [sc_pos fen]
    set ::opening::lastMainLoopFlipped [::board::isFlipped]

    ::opening::updateCMdisplay
    ::opening::updateStats
    after 1000 ::opening::mainLoop
  }
  ################################################################################
  # isGoodMove : returns true if the nag list in parameter is empty or contains !? ! !!
  ################################################################################
  proc isGoodMove { n } {
    if { [lsearch -exact $n "?"] != -1 || [lsearch -exact $n "?!"] != -1 || [lsearch -exact $n "??"] != -1} {
      return 0
    }
    return 1
  }
  ################################################################################
  # get all candidate moves in the repertoire from current position
  # the list returned is of the form {move1 nag1 move2 nag2 ....}
  # the moves are not unique
  ################################################################################
  proc getCM {} {
    global ::opening::allLinesHashList ::opening::allLinesFenList ::opening::lastCMFen ::opening::lastCM
    global ::opening::CMGames ::opening::lastCMGames ;# dynamic var in sync with getCM which shows which game a move is from S.A.

    set fen [sc_pos fen]
    # avoids calculation
    if {$fen == $lastCMFen} {
      return $lastCM
    }
    set fen [lrange $fen 0 3]

    set cm {}
    set CMGames {}
    # Find the position in hash lists
    for {set i 0} {$i < [llength $allLinesHashList]} {incr i} {
      if {[lsearch -sorted [lindex $allLinesHashList $i] [sc_pos hash]] != -1} {

	foreach f [lindex $allLinesFenList $i] {
	  if {[lindex $f 0] == $fen} {
	    set cm [concat $cm [lindex $f 1]]
            lappend CMGames $i
	  }
	}

      }
    }

    set lastCM $cm
    set lastCMFen $fen
    if {$CMGames != {}} {
      set lastCMGames $CMGames
    }

    return $cm
  }
  ################################################################################
  # play one of the candidate moves
  ################################################################################
  proc play {cm} {
    # addStatsPrev -good 0 -dubious 0 -absent 0 -total 1
    set r [expr int(rand()*[llength $cm]/2)]
    set m [lindex $cm [expr $r * 2]]

    if {[sc_pos moveNumber] == 1 && [sc_pos side] == "white"} {
      ::game::Clear
    }

    if {![catch {sc_move addSan [::untrans $m] }]} {
      # wtf S.A.
    }
    updateBoard -pgn -animate
  }
  ################################################################################
  # Main Opening Trainer window
  ################################################################################
  proc openingWin {} {
    global tr ::opening::displayCM ::opening::displayCMValue ::opening::tCM ::opening::fenLastUpdate

    set w .openingWin
    if {[winfo exists $w]} {
      raiseWin $w
      return
    }
    toplevel $w

    wm title $w "$::tr(Openingtrainer) ($tr(Depth) $::opening::maxDepth)"
    setWinLocation $w
    frame $w.f1
    frame $w.f2
    frame $w.f3

    checkbutton $w.f1.cbDisplayCM  -text $tr(DisplayCM) -variable ::opening::displayCM -relief flat -command {
      set fenLastUpdate 0
      ::opening::updateCMdisplay 1
    }
    checkbutton $w.f1.cbDisplayCMValue  -text $tr(DisplayCMValue) -variable ::opening::displayCMValue -relief flat -command {
      set fenLastUpdate 0
      ::opening::updateCMdisplay 1
    }
    label $w.f1.lCM -textvariable ::opening::tCM
    pack $w.f1.cbDisplayCM $w.f1.cbDisplayCMValue -anchor w -side top
    pack $w.f1.lCM -side top -anchor center

    checkbutton $w.f2.cbDisplayStats  -text $tr(DisplayOpeningStats) -variable ::opening::displayOpeningStats -relief flat \
        -command "::opening::updateStats 1"
    label $w.f2.lStats1 -textvariable ::opening::lStats1 -width 4 -anchor center -background green
    label $w.f2.lStats2 -textvariable ::opening::lStats2 -width 4 -anchor center -background yellow
    label $w.f2.lStats3 -textvariable ::opening::lStats3 -width 4 -anchor center -background red
    label $w.f2.lStats4 -textvariable ::opening::lStats4 -width 4 -anchor center -background white

    label $w.f2.lStats1exp -text $tr(NumberOfGoodMovesPlayed)
    label $w.f2.lStats2exp -text $tr(NumberOfDubiousMovesPlayed)
    label $w.f2.lStats3exp -text $tr(NumberOfMovesPlayedNotInRepertoire)
    label $w.f2.lStats4exp -text $tr(NumberOfTimesPositionEncountered)

    grid $w.f2.cbDisplayStats -row 0 -column 0 -columnspan 2
    grid $w.f2.lStats4 -row 1 -column 0 -sticky w -padx 5
    grid $w.f2.lStats1 -row 2 -column 0 -sticky w -padx 5
    grid $w.f2.lStats2 -row 3 -column 0 -sticky w -padx 5
    grid $w.f2.lStats3 -row 4 -column 0 -sticky w -padx 5

    grid $w.f2.lStats4exp -row 1 -column 1 -sticky w -padx 5
    grid $w.f2.lStats1exp -row 2 -column 1 -sticky w -padx 5
    grid $w.f2.lStats2exp -row 3 -column 1 -sticky w -padx 5
    grid $w.f2.lStats3exp -row 4 -column 1 -sticky w -padx 5

    button $w.f3.next   -textvar tr(NextGame) -command {
      ::game::Clear
      ::windows::gamelist::Refresh

      if {$::opening::removeGames} {
	# Remove this game for nexttime
        # Bit of a hack but easiest way to implement to play-each-game-once feature
	set i [lindex $::opening::lastCMGames 0]
	set hash {}
	set fen  {}
	if {$i > 0} {
	  set hash [lrange $::opening::allLinesHashList 0 $i-1]
	  set fen [lrange $::opening::allLinesFenList 0 $i-1]
	}
	if {$i < [llength $::opening::allLinesHashList]} {
	  set hash [concat $hash [lrange $::opening::allLinesHashList $i+1 end]]
	  set fen  [concat $fen  [lrange $::opening::allLinesFenList $i+1 end]]
	}
	set ::opening::allLinesHashList $hash
	set ::opening::allLinesFenList $fen
	if {[llength $::opening::allLinesHashList] == 0} {
	  tk_messageBox -type ok -icon info -title {Scid} -message "All games finished"
          ::opening::endTraining
          return
	}
      }
      ::opening::mainLoop
    }
    button $w.f3.report -textvar tr(ShowReport) -command ::opening::report
    button $w.f3.close -textvar tr(Quit) -command ::opening::endTraining

    pack $w.f3.next -side top -anchor center -fill x -pady 10
    pack $w.f3.report $w.f3.close -side top -anchor center -fill x
    pack $w.f1 $w.f2 $w.f3 -fill x -pady 8 -padx 5

    bind $w <F1> {helpWindow OpeningTrainer}
    bind $w <Escape> ::opening::endTraining
    bind $w <Destroy> ::opening::endTraining
    bind $w <Configure> "recordWinSize $w"
    wm minsize $w 45 0
  }
  ################################################################################
  #
  ################################################################################
  proc endTraining {} {
    bind .openingWin <Destroy> ""
    after cancel ::opening::mainLoop
    saveStats
    focus .
    destroy .openingWin
  }
  ################################################################################
  # display the candidate moves list (with NAG values)
  ################################################################################
  proc  updateCMdisplay { {forceUpdate 0} } {
    global ::opening::displayCM ::opening::displayCMValue ::opening::tCM ::opening::fenLastUpdate

    # If current fen is the same as the one used during latest update call, do nothing
    if {$fenLastUpdate == [sc_pos fen] && ! $forceUpdate} {
      return
    }

    set cm [getCM]

    if { [llength $cm] == 0 } {
      .openingWin.f1.lCM configure -bg LightCoral
      set tCM $::tr(EndOfVar)
      set fenLastUpdate [sc_pos fen]
      ::opening::updateStats
      after idle {after cancel ::opening::mainLoop}
      return
    }

    if {!$displayCM} {
      set tCM ""
      set fenLastUpdate 0
      return
    }

    .openingWin.f1.lCM configure -bg linen

    set tmp ""

    for {set x 0} {$x < [llength $cm]} {incr x 2} {
      set m [lindex $cm $x]
      # if the move already found, skip it, even if it has other nags : to be corrected ?
      if {[string first $m $tmp] != -1} {
        continue
      }
      append tmp  $m " "
      set nlist [lindex $cm [expr $x+1] ]
      if {$nlist == 0} {
        continue
      }
      if {$displayCMValue} {
        foreach n $nlist {
          append tmp $n " "
        }
      }
      # go to new line every 3 (moves,nags)
      if {[expr $x % 3] == 2} { append tmp "\n" }
    }

    set fenLastUpdate [sc_pos fen]
    set tCM $tmp
  }
  ################################################################################
  #
  ################################################################################
  proc loadStats {} {
    set optionsFile [scidConfigFile optrainer]
    if {[catch {source $optionsFile} ]} {
      ::splash::add "Unable to find the options file: [file tail $optionsFile]"
    } else {
      ::splash::add "Your options file \"[file tail $optionsFile]\" was found and loaded."
    }
  }
  ################################################################################
  #
  ################################################################################
  proc saveStats {} {
    set optrainerFile [scidConfigFile optrainer]
    if {[catch {open $optrainerFile w} f]} {
      return 0
    }
    puts $f "set ::opening::listStats { $::opening::listStats }"
    close $f
    return 1
  }
  ################################################################################
  # getStats
  # returns a list containing the 4 stats values for current pos
  # or an empty list if the stats are not available for current position
  ################################################################################
  proc getStats {} {
    # set s [split [sc_pos fen]]
    # set fen "[lindex $s 0] [lindex $s 1] [lindex $s 2] [lindex $s 3]"
    set fen [lrange [sc_pos fen] 0 3]
    set found 0
    set idx 0
    foreach l $::opening::listStats {
      if {[lindex $l 0] == $fen} {
        set found 1
        break
      }
      incr idx
    }
    if {$found} {
      return [lindex $l 1]
    }
    return {}
  }

  ################################################################################
  # addStats
  # x = success best moves only, y = success all moves z = failures t = coverage by computer
  ################################################################################
  proc addStats { args } {
    set dx 0
    set dy 0
    set dz 0
    set dt 0

    for {set i 0 } {$i < [llength $args]} {incr i 2} {
      if {[lindex $args $i] == "-good"} { set dx [lindex $args [expr $i + 1] ] ; continue }
      if {[lindex $args $i] == "-dubious"} { set dy [lindex $args [expr $i + 1] ] ; continue }
      if {[lindex $args $i] == "-absent"} { set dz [lindex $args [expr $i + 1] ] ; continue }
      if {[lindex $args $i] == "-total"} { set dt [lindex $args [expr $i + 1] ] ; continue }
    }

    # set s [split [sc_pos fen]]
    # set fen "[lindex $s 0] [lindex $s 1] [lindex $s 2] [lindex $s 3]"
    set fen [lrange [sc_pos fen] 0 3]
    set found 0
    set idx 0
    foreach l $::opening::listStats {
      if {[lindex $l 0] == $fen} {
        set found 1
        break
      }
      incr idx
    }

    if {$found} {
      set lval [lindex $l 1]
      set ::opening::listStats [ lreplace $::opening::listStats $idx $idx [list $fen [list \
          [expr [lindex $lval 0]+$dx] \
          [expr [lindex $lval 1]+$dy] \
          [expr [lindex $lval 2]+$dz] \
          [expr [lindex $lval 3]+$dt] \
          ] ] ]
    } else  {
      lappend ::opening::listStats [list $fen [list $dx $dy $dz $dt] ]
    }
    updateStats 1
  }
  ################################################################################
  #
  ################################################################################
  proc addStatsPrev { args } {
    if {[sc_pos isAt vstart] } { return }
    if {![catch {sc_move back}]} {
      eval addStats $args
      sc_move forward
    }
  }
  ################################################################################
  #
  ################################################################################
  proc updateStats { {force 0} } {
    global ::opening::fenLastStatsUpdate

    # If current fen is the same as the one used during latest update call, do nothing
    if {$fenLastStatsUpdate == [sc_pos fen] && !$force} {
      return
    }

    set fenLastStatsUpdate [sc_pos fen]

    if { $::opening::displayOpeningStats } {
      set gs [getStats]
      set ::opening::lStats1 [lindex $gs 0]
      set ::opening::lStats2 [lindex $gs 1]
      set ::opening::lStats3 [lindex $gs 2]
      set ::opening::lStats4 [lindex $gs 3]
    } else  {
      set ::opening::lStats1 " "
      set ::opening::lStats2 " "
      set ::opening::lStats3 " "
      set ::opening::lStats4 " "
    }
  }
  ################################################################################
  # shows a repertoire report (how much of the rep was trained)
  ################################################################################
  proc report {} {
    global ::opening::listStats ::opening::allLinesFenList
    set w ".openingWin.optrainerreport"
    if {[winfo exists $w]} {
      raiseWin $w
      return
    }

    toplevel $w
    wm title $w $::tr(Openingtrainer)
    setWinLocation $w

    frame $w.ft
    text $w.ft.text -height 10 -width 40 -wrap word -background white
    pack $w.ft.text
    pack $w.ft

    frame $w.fclose
    button $w.fclose.close -textvar ::tr(Close) -command "destroy $w"
    pack $w.fclose.close

    # builds stats report
    set posNotPlayed 0
    set posTotalPlayed 0
    set success 0
    set dubMoves 0
    set outOfRep 0
    set totalPos 0
    foreach line $allLinesFenList {
      incr totalPos [llength $line]
      foreach pos $line {
        set fenLine [lindex $pos 0]
        set idx 0
        set found 0
        foreach l $listStats {
          if {$fenLine == [lindex $l 0]} {
            set found 1
            break
          }
          incr idx
        }
        if { $found } {
          set stats [lindex [ lindex $listStats $idx ] 1]
          if { $stats != "" } {
            incr success [lindex $stats 0]
            incr dubMoves [lindex $stats 1]
            incr outOfRep [lindex $stats 2]
            incr posTotalPlayed [lindex $stats 3]
          }
        } else {
          incr posNotPlayed
        }
      }
    }
    $w.ft.text insert end "$::tr(PositionsInRepertoire) $totalPos\n"
    $w.ft.text insert end "$::tr(PositionsNotPlayed) $posNotPlayed\n"
    $w.ft.text insert end "$::tr(PositionsPlayed) [expr $totalPos - $posNotPlayed]\n"
    $w.ft.text insert end "$::tr(Success) $success\n"
    $w.ft.text insert end "$::tr(DubiousMoves) $dubMoves\n"
    $w.ft.text insert end "$::tr(OutOfRepertoire) $outOfRep\n"

    $w.ft.text configure -state disabled

    bind $w <F1> { helpWindow OpeningTrainer }
    bind $w <Escape> "destroy $w"
    bind $w <Destroy> ""
    bind $w <Configure> "recordWinSize $w"
    # wm minsize $w 45 0
  }
  ################################################################################
  #
  ################################################################################
}
###
### End of file: opening.tcl
###
