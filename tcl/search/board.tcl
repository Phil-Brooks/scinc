###
### search/board.tcl: Board (and Moves) Search routines for Scid.
###

set searchInVars 0
set sBoardIgnoreCols 0
set sBoardSearchType Exact
set checkTest 0
set sMoves {}

# ::search::board
#   Opens the search window for the current board position.
#
proc ::search::board {} {
  global glstart searchInVars sBoardType sBoardIgnoreCols refDatabase

  set w .sb
  if {[winfo exists $w]} {
    wm deiconify $w
    raiseWin $w
    return
  }

  toplevel $w
  wm withdraw $w
  wm title $w "$::tr(BoardSearch)"

  bind $w <Escape> "$w.b.cancel invoke"
  bind $w <Return> "$w.b.search invoke"
  bind $w <F1> { helpWindow Searches Board }

  label $w.type -textvar ::tr(SearchType) -font font_Bold
  pack $w.type -side top
  pack [frame $w.g] -side top -fill x
  radiobutton $w.g.exact -textvar ::tr(SearchBoardExact) \
      -variable sBoardSearchType -value Exact
  radiobutton $w.g.pawns -textvar ::tr(SearchBoardPawns) \
      -variable sBoardSearchType -value Pawns
  radiobutton $w.g.files -textvar ::tr(SearchBoardFiles) \
      -variable sBoardSearchType -value Fyles
  radiobutton $w.g.material -textvar ::tr(SearchBoardAny) \
      -variable sBoardSearchType -value Material
  set row 0
  foreach i {exact pawns files material} {
    grid $w.g.$i -row $row -column 0 -sticky w
    incr row
  }
  addHorizontalRule $w

  pack [frame $w.refdb] -side top -fill x
  checkbutton $w.refdb.cb -textvar ::tr(SearchInRefDatabase) -variable ::searchRefBase \
               -command "checkState ::searchRefBase $w.refdb.lb"

  set found -1
  ttk::combobox $w.refdb.lb -textvariable refDatabase -state readonly
  if {![info exists refDatabase]} {
    set refDatabase 0
  }

  # Add clipbase to possible bases
  set baseName [file tail [sc_base filename [sc_base count total]]]
  set ::listbases $baseName
  if {$baseName == $refDatabase} {set found 0}

  # and then the rest
  for {set i 1} {$i < [sc_base count total]} {incr i} {
    if {[sc_base inUse $i]} {
      set baseName [file tail [sc_base filename $i]]
      lappend ::listbases $baseName
      if {$baseName == $refDatabase} {set found $i}
    }
  }
  $w.refdb.lb configure -values $::listbases

  if {$found > -1} {
    if {[catch {
      $w.refdb.lb current $found
    }]} {
    # hmmm - still can throw error
    $w.refdb.lb current [expr {[llength $::listbases] - 1}]
    }
  } else {
    $w.refdb.lb current [expr {[llength $::listbases] - 1}]
  }

  checkState ::searchRefBase $w.refdb.lb

  pack $w.refdb.cb -side left
  pack $w.refdb.lb -side left -padx 20
  addHorizontalRule $w

  ::search::addFilterOpFrame $w
  addHorizontalRule $w

  ### Progress bar

  canvas $w.progress -height 20 -width 300  -relief solid -border 1
  $w.progress create rectangle 0 0 0 0 -fill $::progcolor -outline $::progcolor -tags bar
  $w.progress create text 295 10 -anchor e -font font_Regular -tags time \
      -fill black -text "0:00 / 0:00"

  frame $w.b2
  pack $w.b2 -side top
  frame $w.b
  checkbutton $w.b2.vars -textvar ::tr(LookInVars) -padx 10 -pady 5 \
      -onvalue 1 -offvalue 0 -variable searchInVars
  checkbutton $w.b2.flip -textvar ::tr(IgnoreColors) -padx 10 -pady 5 \
      -onvalue 1 -offvalue 0 -variable sBoardIgnoreCols

  dialogbutton $w.b.stop -textvar ::tr(Stop) -command sc_progressBar
  $w.b.stop configure -state disabled

  dialogbutton $w.b.search -textvar ::tr(Search) -command {
    busyCursor .
    .sb.b.stop configure -state normal
    grab .sb.b.stop
    sc_progressBar .sb.progress bar 301 21 time

    if { $::searchRefBase } {
      ### Search a particular base rather than the one that is open

      # Find the base number by searching the basenames for a match with combobox variable refDatabase
      set found 0
      set base  9 ; # this line not really needed
      for {set i 1} {$i <= [sc_base count total]} {incr i} {
	if {[sc_base inUse $i]} {
	  if {[file tail [sc_base filename $i]] == $::refDatabase} {
	    set base $i
	    set found 1
	    break
	  }
	}
      }

      if {$found} {
	set str [sc_search board $::search::filter::operation $sBoardSearchType $searchInVars $sBoardIgnoreCols $base]
      } else {
	set str {Database not open}
      }
    } else {
      set str [sc_search board $::search::filter::operation $sBoardSearchType $searchInVars $sBoardIgnoreCols ]
    }

    unbusyCursor .
    grab release .sb.b.stop
    .sb.b.stop configure -state disabled
    .sb.status configure -text $str
    set glstart 1

    set gamesFound [lindex $str 0]
    if { $::searchRefBase && $gamesFound > 0 && $gamesFound != {Database}} {
      ::file::SwitchToBase $base
      ::search::loadFirstGame
    }
    ::windows::stats::Refresh
  }

  dialogbutton $w.b.cancel -textvar ::tr(Close) -command "focus .main ; destroy $w"
  pack $w.b2.vars $w.b2.flip -side left -pady 2 -padx 5
  packbuttons right $w.b.cancel .sb.b.stop .sb.b.search
  label $w.status -text "" -width 1 -font font_Small -relief sunken -anchor w
  pack $w.status -side bottom -fill x
  pack $w.b -side bottom -fill x
  pack $w.progress -side bottom -pady 2
  wm resizable $w 0 0
  standardShortcuts $w
  ::search::Config

  placeWinOverParent $w .
  wm state $w normal
  focus $w.b.search
}

proc ::search::moves {} {

  global glstart sSideToMove checkTest

  set w .sm
  if {[winfo exists $w]} {
    wm deiconify $w
    raiseWin $w
    return
  }

  toplevel $w
  wm withdraw $w
  wm title $w "$::tr(Moves) $::tr(Search)"

  bind $w <Escape> "$w.b.cancel invoke"
  bind $w <Return> "$w.b.search invoke"
  bind $w <F1> { helpWindow Searches Move }

  label $w.type -textvar ::tr(Moves) -font font_Bold
  pack $w.type -side top
  pack [frame $w.g] -side top -fill x
  pack [entry $w.g.moves -textvariable sMoves]

  addHorizontalRule $w

  ### Side to move
  pack [frame $w.ends] -side top -fill x -expand 1
  label $w.ends.label -textvar ::tr(SideToMove) -font font_Bold
  pack $w.ends.label -side top
  pack [frame $w.ends.radio ] -side top
  radiobutton $w.ends.radio.white -textvar ::tr(White) -variable sSideToMove -value w
  radiobutton $w.ends.radio.black -textvar ::tr(Black) -variable sSideToMove -value b
  radiobutton $w.ends.radio.both -textvar ::tr(Both) -variable sSideToMove -value wb
  pack $w.ends.radio.white $w.ends.radio.black $w.ends.radio.both -side left -padx 15

  addHorizontalRule $w

  ### Check test
  pack [frame $w.mate] -side top -fill x -expand 1
  label $w.mate.label -textvar tr(CheckTest) -font font_Bold
  pack $w.mate.label -side top
  pack [frame $w.mate.radio ] -side top

  ### position.h: (These checks take time)
  # (should we do it automaticslly if '+' or '#' are in entry field ?
  # SAN_NO_CHECKTEST = 0, SAN_CHECKTEST  = 1, SAN_MATETEST = 2;
  radiobutton $w.mate.radio.no -textvar ::tr(No) -variable checkTest -value 0
  radiobutton $w.mate.radio.check -text Check -variable checkTest -value 1
  radiobutton $w.mate.radio.mate -text Mate   -variable checkTest -value 2
  pack $w.mate.radio.no $w.mate.radio.check $w.mate.radio.mate -side left -padx 15

  addHorizontalRule $w

  ::search::addFilterOpFrame $w
  addHorizontalRule $w

  ### Progress bar

  canvas $w.progress -height 20 -width 300  -relief solid -border 1
  $w.progress create rectangle 0 0 0 0 -fill $::progcolor -outline $::progcolor -tags bar
  $w.progress create text 295 10 -anchor e -font font_Regular -tags time \
      -fill black -text "0:00 / 0:00"

  frame $w.b
  dialogbutton $w.b.stop -textvar ::tr(Stop) -command sc_progressBar
  $w.b.stop configure -state disabled

  dialogbutton $w.b.search -textvar ::tr(Search) -command {
    # Make a nice clean list of the moves
    set moves {}
    foreach i [.sm.g.moves get] {
      lappend moves $i
    }
    if {$moves == {}} {
      set str {No move(s) specified}
    } else {
      busyCursor .
      .sm.b.stop configure -state normal
      grab .sm.b.stop
      sc_progressBar .sm.progress bar 301 21 time

      ### hmmm - sc_search returns meaningful error results, that get ignored
      ### if we catch them, but grab/cursor dont get released *&^!*
      # catch

      set str [sc_search moves $::search::filter::operation $moves $checkTest $sSideToMove ]

      unbusyCursor .
      grab release .sm.b.stop
      .sm.b.stop configure -state disabled
      ::search::loadFirstGame
      ::windows::stats::Refresh
    }
    .sm.status configure -text $str
  }

  dialogbutton $w.b.cancel -textvar ::tr(Close) -command "focus .main ; destroy $w"
  packbuttons right $w.b.cancel .sm.b.stop .sm.b.search
  label $w.status -text "" -width 1 -font font_Small -relief sunken -anchor w
  pack $w.status -side bottom -fill x
  pack $w.b -side bottom -fill x
  pack $w.progress -side bottom -pady 2
  wm resizable $w 0 0
  ::search::Config

  placeWinOverParent $w .
  wm state $w normal
  focus $w.g.moves
}

set ::search::cqlStripSwitch 0
set ::search::cqlCommentSwitch 0

proc ::search::cql {} {
  global glstart tr

  set w .scql
  if {[winfo exists $w]} {
    wm deiconify $w
    raiseWin $w
    parseCommentForCQL
    return
  }

  toplevel $w
  wm withdraw $w
  wm title $w "CQL $tr(Search)"
  setWinLocation $w
  setWinSize $w

  bind $w <Escape> "$w.b.cancel invoke"
  #bind $w <Return> "$w.b.search invoke"
  bind $w <F1> { helpWindow CQL }

  # Main Building Blocks window
  ::search::cqlKitFrame $w.kit
  pack $w.kit -side top -fill x -padx 4 -pady 2

  pack [frame $w.line7 -height 4 -borderwidth 4 -relief sunken] -fill x -pady 5 -side top

  label $w.type -textvar tr(CQLLabel) -font font_Bold
  pack  $w.type -side top

  frame $w.s
  label $w.s.strip -font font_Bold -textvar tr(CQLStrip)
  radiobutton $w.s.stripyes -textvar tr(Yes) -variable ::search::cqlStripSwitch -value 1
  radiobutton $w.s.stripno  -textvar tr(No)  -variable ::search::cqlStripSwitch -value 0

  label $w.s.comment -font font_Bold -textvar tr(CQLComments)
  radiobutton $w.s.commentyes -textvar tr(Yes) -variable ::search::cqlCommentSwitch -value 1 -command checkCQLSearch
  radiobutton $w.s.commentno  -textvar tr(No)  -variable ::search::cqlCommentSwitch -value 0 -command checkCQLSearch
  pack $w.s.comment $w.s.commentyes $w.s.commentno [label $w.s.space -width 5] \
       $w.s.strip   $w.s.stripyes   $w.s.stripno   -side left -pady 1

  canvas $w.progress -height 20 -width 300  -relief solid -border 1
  $w.progress create rectangle 0 0 0 0 -fill $::progcolor -outline $::progcolor -tags bar
  $w.progress create text 295 10 -anchor e -font font_Regular -tags time \
      -fill black -text "0:00 / 0:00"

  frame $w.b
  dialogbutton $w.b.stop -textvar tr(Stop) -command sc_progressBar -state disabled

  dialogbutton $w.b.search -textvar tr(Search) -command {
    set w .scql

    if {[string trim [$w.g.syntax get 1.0 end]] == {}} {
      $w.status configure -text $::tr(CQLEmpty)
      return
    }
    $w.status     configure -text {}

    busyCursor .
    $w.b.stop configure -state normal
    grab $w.b.stop
    sc_progressBar $w.progress bar 301 21 time

    set cqlSyntax [$w.g.syntax get 0.0 end]

    # Only allow CQL commenting for the clipbase
    set allowComments [expr  {([sc_base current] == [sc_info clipbase]) && $::search::cqlCommentSwitch}]

    set err [catch {
      set str [sc_search cql $::search::filter::operation $::search::cqlStripSwitch $allowComments $cqlSyntax]
    } result]

    unbusyCursor .
    grab release $w.b.stop
    $w.b.stop configure -state disabled

    if {$err} {
      tk_messageBox -title Scid -type ok -icon warning \
        -message "Fatal error returned from CQL query:\n$result"
      return
    }

    if {[sc_filter count] > 0} {
      ::search::loadFirstGame
    } else {
      # current game could be altered
      if {$::search::cqlStripSwitch && $::search::cqlCommentSwitch} {
        ::game::Reload
      }
    }
    ::windows::stats::Refresh

    set index [string first "|" $str]
    if { $index > 5 } {
      set str "[string range $str 0 $index-1] -- [string range $str $index+1 end]"
    }

    $w.status configure -text $str
  }

  dialogbutton $w.b.cancel -textvar tr(Close) -command "focus .main ; destroy $w"

  packbuttons right $w.b.cancel $w.b.stop $w.b.search

  dialogbutton $w.b.save -textvar tr(Save) -command ::search::cqlSave
  dialogbutton $w.b.load -textvar tr(LoadGame) -command ::search::cqlLoad

  packbuttons left  $w.b.save $w.b.load

  label $w.status -text "" -font font_Small -relief sunken -anchor w

  pack $w.status     -side bottom -fill x
  pack $w.b          -side bottom -fill x

  pack $w.progress   -side bottom -pady 2
  pack [frame $w.line4 -height 2 -borderwidth 2 -relief sunken] -fill x -pady 5 -side bottom

  ::search::addFilterOpFrame $w 0 bottom
  pack [frame $w.line5 -height 2 -borderwidth 2 -relief sunken] -fill x -pady 5 -side bottom

  pack $w.s          -side bottom
  pack [frame $w.line6 -height 2 -borderwidth 2 -relief sunken] -fill x -pady 5 -side bottom

  ### pack text widget last to allow for nice resizing

  frame $w.g
  pack $w.g -side top -expand 1 -fill both -padx 2 -pady 1

  text $w.g.syntax -height 3 -width 64 -wrap word -yscrollcommand "$w.g.ybar set" -undo 1
  scrollbar $w.g.ybar -command "$w.g.syntax yview" -takefocus 0

  pack $w.g.ybar -side right -fill y
  pack $w.g.syntax -side left -fill both -expand 1

  bind $w.g.syntax <Control-a> {.scql.g.syntax tag add sel 0.0 end-1c ; break}
  bind $w.g.syntax <Control-z> {catch {.scql.g.syntax edit undo} ; break}; # Control-z is default text binding anyway
  bind $w.g.syntax <Control-y> {catch {.scql.g.syntax edit redo} ; break}; # but the others are not
  bind $w.g.syntax <Control-r> {catch {.scql.g.syntax edit redo} ; break}
  bind $w.g.syntax <<Modified>> {::search::cqlKitSay ; %W edit modified 0}


  ::search::Config
  checkCQLSearch

  # a size saved by an older version may be too small for the building blocks
  update idletasks
  wm minsize $w [winfo reqwidth $w] [winfo reqheight $w]

  bind $w <Configure> "recordWinSize $w"
  wm state $w normal
  focus $w.g.syntax
  parseCommentForCQL
}

### CQL building blocks. Clicking a block writes a query into the text box:
### Queries are from White's point of view, "Both colours" adds flipcolor.
### If a block has values, %r in its query is the chosen rank and %s the rank above,
### or %f is the chosen file and %l %g the files beside it (at the edge both are the same).
### For two files like c+d, %f %t are the two files and %l %g the files beside them.
### For pieces, %p is the chosen piece. They are shown by name, and the first one is the default.
### The list is: tab {group {name query values ...} ...} ...

set ::search::cqlKitList {
  CQLTabMates {
    CQLMates {
      Checkmate     {btm mate} {}
      BackRankMate  {btm mate k[a-h8] attack ([RQ][a-h8] k)} {}
      SmotheredMate {btm mate attack (N k) not [_A] on anydirection 1 k} {}
      MateBy         {btm mate attack (%p k)} {N Q R B P}
      ArabianMate    {flip {btm mate kh8 Rh7 Nf6}} {}
      EpauletteMate  {btm mate shifthorizontal {kd8 [qrbnp]c8 [qrbnp]e8}} {}
      Stalemate     {stalemate} {}
    }
    CQLTactics {
      KnightFork     {btm piece $x in N {countsquares 2 100 attack ($x [kqr]) not attack ([pbn] $x) {not attack (a $x) or attack (A $x)}}} {}
      PawnFork       {btm piece $x in P[a-h3-7] {countsquares 2 100 attack ($x [kqrbn]) {not attack (a $x) or attack (A $x)}}} {}
      PinDiagonal   {ray diagonal ([BQ] [nrq] k)} {}
      PinLine       {ray orthogonal ([RQ] [nb] k)} {}
      PinOnQueen     {ray diagonal (B [nr] q) or ray orthogonal (R [nb] q)} {}
      Skewer        {btm {ray diagonal ([BQ] k [qr]) or ray orthogonal ([RQ] k [qr])}} {}
    }
    CQLChecks {
      DoubleCheck   {btm {attack (N k) attack ([BRQ] k)} or {attack (B k) attack ([RQ] k)} or {attack (R k) attack (Q k)} or {attack (P k) attack ([BRQ] k)}} {}
      Promotion      {move promote [QRBN]} {}
      Underpromotion {move promote [RBN]} {}
    }
  }
  CQLPawns {
    CQLPassed {
      PassedPawn    {shifthorizontal {Pd%r not p[c%s-8,d%s-8,e%s-8]}} {4 5 6 7}
      ConnectedPassed {shifthorizontal {P[d%r-7] P[e%r-7] not p[c%s-8,d%s-8,e%s-8,f%s-8]}} {4 5 6}
      ProtectedPassed {shifthorizontal {Pd%r not p[c%s-8,d%s-8,e%s-8] attack (P Pd%r)}} {4 5 6 7}
      BlockadedPassed {shifthorizontal {Pd%r not p[c%s-8,d%s-8,e%s-8] [nbrqk]d%s}} {4 5 6}
      RookBehindPassed {shifthorizontal {Pd%r not p[c%s-8,d%s-8,e%s-8] ray up (R Pd%r)}} {4 5 6 7}
      PassedOnFile   {{P%f4 not p[%l5-8,%f5-8,%g5-8]} or {P%f5 not p[%l6-8,%f6-8,%g6-8]} or {P%f6 not p[%l7-8,%f7-8,%g7-8]} or {P%f7 not p[%l8,%f8,%g8]}} {a b c d e f g h}
    }
    CQLWeakPawns {
      IsolatedPawn  {P[%f2-7] not P[%l2-7,%g2-7]} {a b c d e f g h}
      DoubledPawns   {countsquares 2 8 P[%f2-7]} {a b c d e f g h}
      DoubledIsolated {countsquares 2 8 P[%f2-7] not P[%l2-7,%g2-7]} {a b c d e f g h}
      TripledPawns  {shifthorizontal countsquares 3 P[b2-7]} {}
    }
    CQLPawnPlay {
      PawnRoller     {shifthorizontal {Pc%r Pd%r Pe%r}} {4 5 6}
      PawnStorm      {k[g8,h8] K[a-c1] P[g4-6] P[h4-6]} {}
      QueensideMajority {not [Qq] countsquares 3 3 P[a-c2-7] countsquares 2 2 p[a-c2-7] movenumber 30 1000} {}
      PawnsVsPiece   {not [QRBN] countsquares 1 [qrbn] [bn] countsquares 2 8 P not p} {}
      PawnsVsQueen   {not [QRBN] countsquares 1 q not [rbn] countsquares 1 8 P} {}
    }
  }
  CQLTabStructures {
    CQLQueenPawn {
      HangingPawns  {P%f4 P%t4 not P[%l2-7,%g2-7] not p[%f2-7,%t2-7]} {b+c c+d d+e e+f}
      BlockedIQP     {Pd4 not P[c2-7,e2-7] nd5} {}
      Carlsbad       {Pd4 Pe3 pd5 pc6 not P[c2-7] not p[e2-7]} {}
      Slav           {Pc4 Pd4 pc6 pd5} {}
      ExchangeSlav   {Pd4 pd5 not [Pp][c2-7] P[e2-3] p[e6-7]} {}
      Stonewall      {Pc3 Pd4 Pe3 Pf4} {}
      NimzoDoubled   {Pc3 Pc4 Pd4} {}
    }
    CQLFrenchCaro {
      FrenchChain    {Pd4 Pe5 pd5 pe6} {}
      FrenchExchange {Pd4 pd5 not [Pp][e2-7]} {}
      CaroAdvance    {Pd4 Pe5 pc6 pd5 pe6} {}
      CaroClassical  {Pd4 pc6 pe6 not p[d2-7] not P[e2-7]} {}
      ClosedRuy      {Pd4 Pe4 pd6 pe5} {}
      RuyExchange    {countsquares 2 2 p[c2-7] Pe4 not P[d2-7] not p[d2-7]} {}
    }
    CQLSicilian {
      OpenSicilian   {Pe4 not P[d2-7] not p[c2-7] p[d6-7] p[e5-7]} {}
      Scheveningen   {Pe4 not P[d2-7] not p[c2-7] pd6 pe6} {}
      SicilianE5     {Pe4 not P[d2-7] not p[c2-7] pd6 pe5} {}
      Dragon         {Pe4 not P[d2-7] not p[c2-7] pd6 pg6} {}
      Maroczy        {Pc4 Pe4 not P[d2-7] pd6 not p[c2-7]} {}
      Hedgehog       {Pa3 Pb3 Pd3 Pe3 not P[c2-7] pc5 pe5 not p[d2-7]} {}
    }
    CQLIndianCentre {
      KIDClosed      {Pc4 Pd5 Pe4 pd6 pe5} {}
      ModernBenoni   {Pd5 Pe4 pc5 pd6 not p[e2-7] not P[c2-7]} {}
      CzechBenoni    {Pc4 Pd5 Pe4 pc5 pd6 pe5} {}
      BigCentre      {Pd4 Pe4 not p[d2-7,e2-7]} {}
      OpenCentre     {not [Pp][d2-7,e2-7]} {}
      ClosedCentre   {{Pd4 Pe5 pd5 pe6} or {Pd5 Pe4 pd6 pe5}} {}
    }
  }
  CQLPieces {
    CQLHeavy {
      RooksOnRank    {countsquares 2 R[a-h%r]} {2 3 4 5 6 7 8}
      DoubledRooks   {ray vertical (R R)} {}
      RookOpenFile   {R[%f1-8] not [Pp][%f2-7]} {a b c d e f g h}
      RookHalfOpen   {R[%f1-8] not P[%f2-7] p[%f2-7]} {a b c d e f g h}
      RookOn7King    {R[a-h7] k[a-h8]} {}
    }
    CQLMinor {
      KnightOutpost {shifthorizontal {{Nd5 attack (P Nd5) not p[c6,c7,e6,e7]} or {Nd6 attack (P Nd6) not p[c7,e7]}}} {}
      BishopPair     {countsquares 2 B not N countsquares 1 b countsquares 1 n} {}
      BishopVsKnight {countsquares 1 B not N countsquares 1 n not b} {}
      BishopsVsKnights {countsquares 2 B not N countsquares 2 n not b} {}
      Fianchetto     {Bg2 Pg3 K[g1,h1]} {}
    }
    CQLKing {
      OppCastling   {K[g1,h1] k[a8,b8,c8] movenumber 1 20} {}
      KingWalk      {K[a-h%r-8] [Qq] movenumber 1 30} {4 5 6}
      KingInCentre   {K[d1,e1,d2,e2] Q q movenumber %r 1000} {15 20 25 30}
      KingExposed    {K[g1,h1] not P[g2-3,h2-3] q} {}
      LongCastling   {K[b1,c1] movenumber 1 20} {}
    }
  }
  CQLTabEndings {
    CQLEndType {
      PawnEnding    {not [QRBNqrbn] [Pp]} {}
      KnightEnding   {countsquares 1 N countsquares 1 n not [QRBqrb]} {}
      BishopEnding   {countsquares 1 B countsquares 1 b not [QRNqrn]} {}
      RookEnding    {countsquares 1 R countsquares 1 r not [QBNqbn]} {}
      QueenEnding   {countsquares 1 Q countsquares 1 q not [RBNrbn]} {}
      MinorEnding   {[BN] [bn] not [QRqr]} {}
    }
    CQLUnequal {
      RookVsMinor   {countsquares 1 [QRBN] R countsquares 1 [qrbn] [bn]} {}
      QueenVsRook    {countsquares 1 [QRBN] Q countsquares 1 [qrbn] r} {}
      BishopVsKnightEnd {countsquares 1 B countsquares 1 n not [QRNqrb]} {}
      BishopsVsKnightsEnd {countsquares 2 B not [QRN] countsquares 2 n not [qrb]} {}
      OppBishops    {B[a1,a3,a5,a7,b2,b4,b6,b8,c1,c3,c5,c7,d2,d4,d6,d8,e1,e3,e5,e7,f2,f4,f6,f8,g1,g3,g5,g7,h2,h4,h6,h8] b[a2,a4,a6,a8,b1,b3,b5,b7,c2,c4,c6,c8,d1,d3,d5,d7,e2,e4,e6,e8,f1,f3,f5,f7,g2,g4,g6,g8,h1,h3,h5,h7] countsquares 1 B countsquares 1 b not [QRNqrn]} {}
      RookVsPawns    {countsquares 1 R not [QBN] not [qrbn] p} {}
    }
    CQLMaterial {
      MaterialPlus   {wtm not check not attack (a [QRBN]) powerdifference %r 100 (A a)} {1 2 3 5}
      ExchangeUp     {wtm not check not attack (a [QRBN]) powerdifference 5 5 (R r) powerdifference -3 -3 ([BN] [bn]) powerdifference 0 0 (Q q)} {}
      TwoRooksVsQueen {wtm not check not attack (a [QRBN]) powerdifference 10 10 (R r) powerdifference -9 -9 (Q q) powerdifference 0 0 ([BN] [bn])} {}
      RookMinorVsQueen {wtm not check not attack (a [QRBN]) powerdifference 5 5 (R r) powerdifference 3 3 ([BN] [bn]) powerdifference -9 -9 (Q q)} {}
      ThreeMinorsVsQueen {wtm not check not attack (a [QRBN]) powerdifference 9 9 ([BN] [bn]) powerdifference -9 -9 (Q q) powerdifference 0 0 (R r)} {}
      TwoMinorsVsRook {wtm not check not attack (a [QRBN]) powerdifference 6 6 ([BN] [bn]) powerdifference -5 -5 (R r) powerdifference 0 0 (Q q)} {}
    }
    CQLSpecial {
      RookPawnVsRook {countsquares 1 R countsquares 1 P countsquares 1 r not [QBNqbnp]} {}
      RookBishopVsRook {countsquares 1 R countsquares 1 B not [QNP] countsquares 1 r not [qbnp]} {}
      QueenVsPawn7   {countsquares 1 Q not [RBNP] not [qrbn] countsquares 1 p[a-h2]} {}
      KBNvK          {not [QRP] countsquares 1 B countsquares 1 N not [qrbnp]} {}
      Opposition     {not [QRBNqrbn] ray orthogonal (K _ k)} {}
    }
  }
  CQLTabGame {
    CQLResult {
      ResultWin      {result 1-0} {}
      ResultDraw     {result 1/2-1/2} {}
      ResultLoss     {result 0-1} {}
    }
    CQLToMove {
      WhiteToMove    {wtm} {}
      Check          {btm check} {}
    }
    CQLPlayers {
      EloBoth        {elo white %r 4000 elo black %r 4000} {2000 2200 2400 2500 2600}
      EloSide        {elo white %r 4000} {2000 2200 2400 2500 2600}
      EloSideBelow   {elo white 0 %r} {2000 2200 2300 2400}
      EloOpponent    {elo black %r 4000} {2000 2200 2400 2500 2600}
      YearFrom       {year %r 3000} {1980 1990 2000 2010 2020}
      YearTo         {year 0 %r} {1980 1990 2000 2010 2020}
    }
  }
}
array set ::search::cqlKitValue {PassedPawn 6 ConnectedPassed 5 ProtectedPassed 5 IsolatedPawn d DoubledPawns c
  HangingPawns c+d RooksOnRank 7 RookOpenFile d KingWalk 5 KingInCentre 20 MaterialPlus 2 EloBoth 2400
  BlockadedPassed 5 RookBehindPassed 6 DoubledIsolated c RookHalfOpen c EloSide 2500 EloSideBelow 2200
  EloOpponent 2500 YearFrom 2010 YearTo 2000 PassedOnFile a PawnRoller 5}
set ::search::cqlKitBoth 1
set ::search::cqlKitMoves 0
set ::search::cqlKitFrom {}
set ::search::cqlKitTo {}
set ::search::cqlKitLast {}
set ::search::cqlKitText {}

proc ::search::cqlKitFrame {f} {
  frame $f
  ttk::notebook $f.nb
  set i 0
  foreach {tab groups} $::search::cqlKitList {
    set p $f.nb.p$i
    frame $p
    $f.nb add $p -text $::tr($tab)
    set k 0
    foreach {group items} $groups {
      set g $p.g$k
      frame $g
      label $g.l -textvar tr($group) -font font_Bold
      pack $g.l -anchor w
      set j 0
      foreach {name query values} $items {
        set ::search::cqlKit($name) 0
        frame $g.c$j
        checkbutton $g.c$j.b -textvar tr(CQL$name) -variable ::search::cqlKit($name) -command "::search::cqlKitWrite"
        pack $g.c$j.b -side left
        if {$values != {}} {
          if {[string is upper [lindex $values 0]]} {
            set names {}
            foreach x $values {
              lappend names $::tr([lindex {Queen Rook Bishop Knight Pawn} [string first $x QRBNP]])
            }
            set ::search::cqlKitNames($name) $names
            set values $names
            set v [lindex $names 0]
          } else {
            set v $::search::cqlKitValue($name)
          }
          set wd 1
          foreach x $values {
            if {[string length $x] > $wd} { set wd [string length $x] }
          }
          spinbox $g.c$j.v -width [expr {$wd + 1}] -state readonly -textvar ::search::cqlKitValue($name) -values $values \
            -command "if {!\$::search::cqlKit($name)} {set ::search::cqlKit($name) 1} ; ::search::cqlKitWrite"
          # -values sets the first value
          set ::search::cqlKitValue($name) $v
          pack $g.c$j.v -side left
        }
        pack $g.c$j -anchor w -padx {8 0}
        incr j
      }
      grid $g -row 0 -column $k -sticky nw -padx 4 -pady 2
      incr k
    }
    grid columnconfigure $p {0 1 2 3} -weight 1
    incr i
  }
  pack $f.nb -side top -fill x

  frame $f.o
  checkbutton $f.o.both -textvar tr(CQLBothColours) -variable ::search::cqlKitBoth -command ::search::cqlKitWrite
  checkbutton $f.o.l -textvar tr(CQLMoves) -variable ::search::cqlKitMoves -command ::search::cqlKitWrite
  entry $f.o.from -width 4 -textvariable ::search::cqlKitFrom
  label $f.o.to -text "-"
  entry $f.o.till -width 4 -textvariable ::search::cqlKitTo
  button $f.o.clear -textvar tr(CQLClear) -command ::search::cqlKitClear
  pack $f.o.both -side left
  pack $f.o.l -side left -padx {12 0}
  pack $f.o.from $f.o.to $f.o.till -side left
  pack $f.o.clear -side right
  pack $f.o -side top -fill x -pady 2
  # typing a move number ticks Moves
  set typed {if {$::search::cqlKitFrom != {} || $::search::cqlKitTo != {}} {set ::search::cqlKitMoves 1} ; ::search::cqlKitWrite}
  bind $f.o.from <KeyRelease> $typed
  bind $f.o.till <KeyRelease> $typed

  # what the query does, in words
  set ::search::cqlKitSaid {}
  label $f.say -textvar ::search::cqlKitSaid -anchor w -justify left
  pack $f.say -side top -fill x
  bind $f.say <Configure> {%W configure -wraplength [expr {%w - 8}]}
}

proc ::search::cqlKitClear {} {
  foreach name [array names ::search::cqlKit] {
    set ::search::cqlKit($name) 0
  }
  set ::search::cqlKitMoves 0
  set ::search::cqlKitFrom {}
  set ::search::cqlKitTo {}
  ::search::cqlKitWrite
}

proc ::search::cqlKitWrite {} {
  global tr
  set t .scql.g.syntax
  set body {}
  set said {}
  set i 0
  foreach {tab groups} $::search::cqlKitList {
    set n 0
    foreach {group items} $groups {
      foreach {name query values} $items {
        if {!$::search::cqlKit($name)} {
          continue
        }
        incr n
        set text $tr(CQL$name)
        if {$values != {}} {
          set v $::search::cqlKitValue($name)
          if {[string is integer $v]} {
            set query [string map [list %r $v %s [expr {$v + 1}]] $query]
          } elseif {[info exists ::search::cqlKitNames($name)]} {
            set x [lindex $values [lsearch $::search::cqlKitNames($name) $v]]
            set query [string map [list %p $x] $query]
          } else {
            # one file, or two files like c+d
            set ff [string index $v 0]
            set tt [string index $v end]
            set l [lindex {b a b c d e f g} [lsearch {a b c d e f g h} $ff]]
            set g [lindex {b c d e f g h g} [lsearch {a b c d e f g h} $tt]]
            set query [string map [list %f $ff %t $tt %l $l %g $g] $query]
          }
          append text " $v"
        }
	append body " \{$query\}"
	lappend said $text
      }
    }
    if {$n} {
      .scql.kit.nb tab $i -text "$tr($tab) ($n)"
    } else {
      .scql.kit.nb tab $i -text $tr($tab)
    }
    incr i
  }
  if {$body == {}} {
    # nothing ticked: remove our own query, but not one typed by hand
    if {[string trim [$t get 1.0 end]] == $::search::cqlKitLast} {
      $t delete 1.0 end
    }
    set ::search::cqlKitText {}
    ::search::cqlKitSay
    return
  }
  set said "$tr(CQLSearching) [join $said " $tr(CQLAnd) "]"
  set from $::search::cqlKitFrom
  set to $::search::cqlKitTo
  if {$::search::cqlKitMoves && ([string is integer -strict $from] || [string is integer -strict $to])} {
    if {![string is integer -strict $from]} { set from 1 }
    if {![string is integer -strict $to]} { set to 1000 }
    append body " movenumber $from $to"
    append said ", $tr(CQLMoves) $::search::cqlKitFrom-$::search::cqlKitTo"
  }
  if {$::search::cqlKitBoth} {
    set q "cql() flipcolor \{$body \}"
    append said " ($tr(CQLBothColours))"
  } else {
    set q "cql() \{$body \}"
    append said " ($tr(CQLWhiteOnly))"
  }
  # one undo step, so Control-z brings back the old text
  $t configure -autoseparators 0
  $t edit separator
  $t delete 1.0 end
  $t insert end $q
  $t edit separator
  $t configure -autoseparators 1
  set ::search::cqlKitLast $q
  set ::search::cqlKitText $said
  ::search::cqlKitSay
}

# called by sc_search cql while it searches
proc ::search::cqlProgress {found done total} {
  if {[winfo exists .scql]} {
    .scql.status configure -text "$::tr(CQLFound) $found   ($done / $total)"
  }
}

# explain the query, unless it was not written by the blocks
proc ::search::cqlKitSay {} {
  set q [string trim [.scql.g.syntax get 1.0 end]]
  if {$q == {}} {
    set ::search::cqlKitSaid {}
  } elseif {$q == $::search::cqlKitLast} {
    set ::search::cqlKitSaid $::search::cqlKitText
  } else {
    set ::search::cqlKitSaid $::tr(CQLOwnQuery)
  }
}

proc ::search::cqlSave {} {
  set w .scql

  set ftype {
    { "CQL file" {".cql"} }
  }
  set fName [tk_getSaveFile -initialdir $::initialDir(sso) -filetypes $ftype \
             -parent $w -title {Save a CQL Query}]
  if {$fName == ""} { return }
  set ::initialDir(sso) [file dirname $fName]

  if {[string compare [file extension $fName] ".cql"] != 0} {
    append fName ".cql"
  }

  if {[catch {set searchF [open $fName w]}]} {
    tk_messageBox -title Error -type ok -icon error -message "Unable to create CQL file: $fName"
    return
  }
  puts $searchF [$w.g.syntax get 0.0 end]
  close $searchF
}

proc ::search::cqlLoad {} {
  set w .scql

  set ftype {
    {{CQL files}  {.cql} }
    {{Text files} {.txt} }
    {{All files}       * }
  }
  if {! [file isdirectory $::initialDir(sso)] } {
    set ::initialDir(sso) $::env(HOME)
  }
  set fName [tk_getOpenFile -initialdir $::initialDir(sso) -filetypes $ftype -title "Select a CQL query file"]

  if {$fName != ""} {
    if {![catch {open $fName r} fd]} {
      $w.g.syntax delete 0.0 end
      while {[gets $fd line] >= 0} {
        $w.g.syntax insert end "$line\n"
        if {[eof $fd]} { break }
      }
      close $fd
      set ::initialDir(sso) [file dirname $fName]
    } else {
      tk_messageBox -title Error -type ok -icon error -message "Unable to open CQL file $fName for reading."
    }
  }


}

### Validate/set configure status of some CQL widgets

proc checkCQLSearch {} {
  set w .scql.s

  if {![winfo exists $w]} {return}

  if {[sc_base current] != [sc_info clipbase]} {
    foreach i {comment commentyes commentno strip stripyes stripno} {
      $w.$i configure -state disabled
    }
  } else {
    foreach i {comment commentyes commentno} {
      $w.$i configure -state normal
    }

    if {$::search::cqlCommentSwitch} {
      set s normal
    } else {
      set s disabled
    }
    foreach i {strip stripyes stripno} {
      $w.$i configure -state $s
    }

  }
}

### Check current position for '%draw,full,SQUARE,color' comments and insert them as CQL search params

proc parseCommentForCQL {} {
  set comment [sc_pos getComment]
  if {[string match {*%draw full,*} $comment]} {
    set squares {}
    foreach line [split $comment %] {
      set line [string map {, \ } $line]
      if  {[scan $line %s%s%s%s a b c d] >= 4 && $a == "draw" && $b == "full"} {
        set piece [string index [sc_pos board] [::board::sq $c]]
        if {$piece == "."} {set piece {_}} ; # empty squares
        lappend squares $piece$c
      }
    }
    if {$squares != {}} {
      .scql.g.syntax delete 0.0 end
      .scql.g.syntax insert end "cql () $squares"
    }
  }
}
