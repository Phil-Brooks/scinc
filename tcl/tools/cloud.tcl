###
### cloud.tcl: part of Scid vs. PC.
### Cloud Database window - moves and evaluations from www.chessdb.cn, engine lines from the Lichess cloud evaluations,
### or game statistics from the Lichess opening explorer (masters and Lichess games, needs a personal Lichess token)
###
### copyright Patrick Goetz

# Results are kept in a cache (cloud.dat in the config dir) to spare the servers.
# Cached positions are asked again after ::cloud::maxAge days. Without a connection the old data is shown.
# books/cloud.dat holds the most common chessdb.cn positions, so these work offline too.
# The cache keeps the newest ::cloud::cacheSize positions of each source (never less than 10000).
# Several windows (.cloudWin1, .cloudWin2, ...) can show different sources. They share the cache.

namespace eval ::cloud {
  variable widths {7 6 6} ;# column widths of the last heading
  # For each window: source, current http request, delayed query, status line text, status shown last
  # (variable first: a global variable with the same name would be used otherwise)
  foreach v {src token afterId status lastMsg} {
    variable $v
    array set $v {}
  }
  set loaded 0        ;# cache files read
  set changed 0       ;# cache must be saved
  set blocked 0       ;# Lichess asks to wait a minute after "429 Too Many Requests"
  set tokenEntry {}   ;# token dialog
  set ratingRange {}  ;# filter dialog
  array set slider {margin 0 step 1}
  set downloadToken {} ;# http request of the game download
  set downloadStatus {}
  # Lichess broadcasts: months of the database, months from and to, tournaments {id name date players standings end},
  # the search text, the downloads still to do, the players of the tournaments shown in the preview
  set months {}
  array set broadcast {from {} to {} search {} status {} after {} player {} tour {} total {} selected {} skipped 0 shown {} asking {}}
  array set monthInfo {} ;# month -> {MB games}
  array set asked {}     ;# tournament -> 1, its players are asked
  set tours {}
  set queue {}
  array set players {}
  array set groups {} ;# tournament -> {group {{tournament name live} ...}}, when it has no players
  array set games {}  ;# tournament,player -> {player performance ratingChange {{opponent ... color points ratingChange} ...}}
  array set pgns {}   ;# game -> pgn, the games of the players shown
  # Training: the window and the cache key whose answer it waits for
  set trainingWait {}
  array set train {}  ;# training button of each window
  # Filter for Lichess games: {speeds ratings} of each window (::cloud::filters holds them by window number)
  array set filterOf {}
  set defaultFilter {{blitz rapid classical correspondence} {2000 2200 2500}}
  set allSpeeds {ultraBullet bullet blitz rapid classical correspondence}
  # Lichess counts the games in rating groups: 0 is 0 to 999, 1000 is 1000 to 1199 ... 2500 is 2500 and more
  set allRatings {0 1000 1200 1400 1600 1800 2000 2200 2500}
  set sliderColor {#9fd27a} ;# Patricks/Lichess hideous green
  array set filter {} ;# filter dialog
  # Source -> cache key prefix
  set sourceNames {Chessdb.cn {Lichess Eval} {Lichess Masters} {Lichess Games}}
  array set prefix {Chessdb.cn {} {Lichess Eval} L: {Lichess Masters} M: {Lichess Games} G:}
  # key -> {time {{uci score rank winrate} ...}} for chessdb.cn
  # key -> {time {{pv score depth} ...}} for Lichess (key starts with "L:")
  # key -> {time {{uci white draws black elo} ...} {{id uci result white whiteElo black blackElo date} ...}}
  #   for the Lichess explorer (key starts with "M:" or "G:"), the second list holds the top games
  array set cache {}
  array set nodata {} ;# key -> time of last unsuccessful query
}

proc ::cloud::Open {{n 1} {source {}}} {
  set w .cloudWin$n
  if {[winfo exists $w]} {
    raiseWin $w
    return
  }
  if {[::cloud::windows] == {}} {
    # Draw the bars again when a font changes
    trace add variable ::fontOptions write ::cloud::fontChanged
  }
  ### ::cloud::sources and ::cloud::filters hold the source and filter of each window
  # This is a bit chaotic. S.A. The sources originally look like
  # "set ::cloud::sources {Chessdb.cn {Lichess Eval} {Lichess Masters} {Lichess Games}}"
  # But can be totally changed according to combbobox and menus calling ::cloud::Open
  #
  # And we really only need a single filter as "Lichess Games" is the only window which uses them
  # but because of our dynamic implementation, we can have multiple "Lichess Games" windows.
  while {[llength $::cloud::sources] < $n} {lappend ::cloud::sources Chessdb.cn}
  while {[llength $::cloud::filters] < $n} {lappend ::cloud::filters $::cloud::defaultFilter}
  if {$source != {}} {lset ::cloud::sources $n-1 $source}
  # "Lichess" was renamed
  if {[lindex $::cloud::sources $n-1] == "Lichess"} {lset ::cloud::sources $n-1 {Lichess Eval}}
  set ::cloud::src($w) [lindex $::cloud::sources $n-1]
  set ::cloud::filterOf($w) [lindex $::cloud::filters $n-1]
  # The lowest rating group was saved as 400 before, Lichess calls it 0
  set i [lsearch -exact [lindex $::cloud::filterOf($w) 1] 400]
  if {$i >= 0} {lset ::cloud::filterOf($w) 1 $i 0}
  set ::cloud::token($w) {}
  set ::cloud::afterId($w) {}
  ::createToplevel $w
  setWinLocation $w
  setWinSize $w

  menu $w.menu
  ::setMenu $w $w.menu
  $w.menu add checkbutton -variable ::cloud::online -command ::cloud::refresh
  $w.menu add checkbutton -variable ::cloud::arrow -command ::cloud::refreshWin\ $w
  $w.menu add command -command [list ::cloud::chooseColor $w]
  # Training: this window plays the moves for the side to move, like the tree and engine windows
  set ::cloud::train($w) 0
  $w.menu add checkbutton -variable ::cloud::train($w) -command [list ::cloud::toggleTraining $w]
  $w.menu add cascade -menu $w.menu.train
  menu $w.menu.train
  $w.menu.train add radiobutton -variable ::cloud::trainingRandom -value 0
  $w.menu.train add radiobutton -variable ::cloud::trainingRandom -value 1
  $w.menu add separator
  $w.menu add command -command [list ::cloud::tokenDialog $w]
  $w.menu add command -command [list ::cloud::cacheInfo $w]
  $w.menu add command -command ::cloud::save
  $w.menu add command -command [list ::cloud::clearCache $w]
  $w.menu add cascade -menu $w.menu.age
  menu $w.menu.age
  foreach days {1 7 30 365} {
    $w.menu.age add radiobutton -variable ::cloud::maxAge -value $days
  }
  $w.menu add separator
  $w.menu add command -command {helpWindow Cloud}

  pack [frame $w.b] -side bottom -fill x

  ttk::combobox $w.b.source -width 15 -values $::cloud::sourceNames -state readonly \
      -textvariable ::cloud::src($w)
  bind $w.b.source <<ComboboxSelected>> [list ::cloud::setSource $w]
  pack $w.b.source -side left -pady 2

  dialogbutton $w.b.filter -textvar ::tr(Filter) -command "::cloud::filterDialog $w"

  dialogbutton $w.b.close -textvar ::tr(Close) -command "destroy $w"
  packbuttons right $w.b.close -padx 10
  pack [frame $w.s] -side bottom -fill x
  label $w.s.status -textvar ::cloud::status($w) -font font_Small -anchor w
  checkbutton $w.s.online -textvar ::tr(CloudOnline) -variable ::cloud::online -command ::cloud::refresh -font font_Small
  pack $w.s.online -side right -pady 3
  pack $w.s.status -side left -fill x -expand 1 -padx 5 -pady 3

  autoscrollframe $w.f text $w.text -wrap none -state disabled -width 32 -height 12 -cursor top_left_arrow -font font_Fixed
  pack $w.f -fill both -expand 1
  $w.text tag configure nextmove -background $::rowcolor
  $w.text tag configure heading -font font_Fixed

  bind $w <F1> {helpWindow Cloud}
  bind $w <Escape> "destroy $w"
  standardShortcuts $w
  bindConfigureResize $w
  bind $w <Destroy> "if {\"%W\" == \"$w\"} {::cloud::closeWin $w}"
  bind $w.text <Leave> {.main.board.bd delete cloudArrow}
  bindWheeltoFixed $w.text

  ::cloud::setLabels $w
  ::createToplevelFinalize $w
  ::cloud::refresh $w
}

# All open Cloud Database windows (not one that is still being made: the board can change meanwhile)
proc ::cloud::windows {} {
  set windows {}
  foreach w [lsort -dictionary [lsearch -all -inline -regexp [winfo children .] {^\.cloudWin\d*$}]] {
    if {[winfo exists $w.text]} {lappend windows $w}
  }
  return $windows
}

proc ::cloud::number {w} {
  # .cloudWin$n
  return [string range $w 9 end]
}

# Cloud menu: raise the window showing this source, or open a new one
proc ::cloud::openSource {source} {
  foreach w [::cloud::windows] {
    if {$::cloud::src($w) == $source} {
      raiseWin $w
      return
    }
  }
  # Create a new window
  set n 1
  while {[winfo exists .cloudWin$n]} {incr n}
  ::cloud::Open $n $source
}

proc ::cloud::setSource {w} {
  lset ::cloud::sources [::cloud::number $w]-1 $::cloud::src($w)
  ::cloud::setLabels $w
  ::cloud::refresh $w
}

# Without argument for all windows. The title shows the source, like the tree window shows the base
proc ::cloud::setLabels {{windows {}}} {
  if {$windows == {}} {set windows [::cloud::windows]}
  foreach w $windows {
    set title $::cloud::src($w)
    if {$title == "Lichess Games"} {
      pack $w.b.filter -side left -padx 8
    } else {
      pack forget $w.b.filter
    }
    ::setTitle $w "[tr Cloud] \[$title\]"
    ::utils::tooltip::Set $w.s.online [tr CloudOnlineTip]
    foreach i {0 1 2 3 4 6 7 8 9 10 12} \
        label {CloudOnline CloudArrow CloudArrowColour CloudTraining CloudTrainingMode CloudToken TreeFileCacheInfo TreeFileSave CloudClear CloudMaxAge Help} {
      $w.menu entryconfigure $i -label [tr $label]
    }
    $w.menu.train entryconfigure 0 -label [tr CloudTrainingMost]
    $w.menu.train entryconfigure 1 -label [tr CloudTrainingRandom]
    $w.menu.age entryconfigure 0 -label [tr CloudDay]
    foreach i {1 2 3} days {7 30 365} {
      $w.menu.age entryconfigure $i -label [format [tr CloudDays] $days]
    }
  }
}

proc ::cloud::chooseColor {parent} {
  set c [tk_chooseColor -initialcolor $::cloud::arrowColor -title [tr CloudArrowColour] -parent $parent]
  if {$c != {}} {set ::cloud::arrowColor $c}
}

proc ::cloud::cacheInfo {parent} {
  set w .cloudInfo
  if {[winfo exists $w]} {
    destroy $w
  }
  toplevel $w
  wm withdraw $w
  wm title $w [tr TreeFileCacheInfo]
  set row 0
  foreach name $::cloud::sourceNames {
    set n [::cloud::count $::cloud::prefix($name)]
    label $w.name$row -text $name
    label $w.used$row -text [tr CloudCacheUsed]
    label $w.n$row -text "$n / $::cloud::cacheSize"
    grid $w.name$row $w.used$row -sticky w -padx 8 -pady 2
    grid $w.n$row -row $row -column 2 -sticky e -padx 8
    incr row
  }
  dialogbutton $w.ok -text OK -command "destroy $w"
  grid $w.ok -columnspan 3 -pady 5
  bind $w <Escape> "destroy $w"
  bind $w <Return> "destroy $w"
  update
  placeWinOverParent $w $parent
  wm state $w normal
  focus $w.ok
}

# Number of cached positions with this key prefix
proc ::cloud::count {prefix} {
  if {$prefix != {}} {
    return [llength [array names ::cloud::cache $prefix*]]
  }
  # chessdb.cn keys have no prefix
  return [llength [lsearch -all -inline -not -regexp [array names ::cloud::cache] {^[A-Z]:}]]
}

proc ::cloud::fontChanged {args} {
  foreach w [::cloud::windows] {
    ::cloud::show $w $::cloud::lastMsg($w)
  }
}

proc ::cloud::closeWin {w} {
  if {[lindex $::cloud::trainingWait 0] == $w} {set ::cloud::trainingWait {}}
  catch {.main.board.bd delete cloudArrow}
  after cancel $::cloud::afterId($w)
  if {$::cloud::token($w) != {}} {
    ::http::reset $::cloud::token($w) ignore
  }
  # The last window
  set others [::cloud::windows]
  if {$others == {} || $others == $w} {
    trace remove variable ::fontOptions write ::cloud::fontChanged
  }
  ::cloud::save
}

# The current position: fen without the move counters
proc ::cloud::fen {} {
  return [join [lrange [split [sc_pos fen]] 0 3]]
}

# Cache key: the position with the prefix of the source in front
proc ::cloud::key {w} {
  set fen [::cloud::fen]
  set key $::cloud::prefix($::cloud::src($w))
  if {$::cloud::src($w) == "Lichess Games"} {
    # Each filter has its own entries: "G:blitz,rapid/2000,2200:fen"
    lassign $::cloud::filterOf($w) speeds ratings
    append key "[join $speeds ,]/[join $ratings ,]:"
  }
  return $key$fen
}

# Lichess opening explorer (masters or Lichess games)
proc ::cloud::isExplorer {w} {
  return [string match {Lichess [MG]*} $::cloud::src($w)]
}

# Read the positions coming with Scid, then the user's cache (newer entries win)
proc ::cloud::load {} {
  variable cache
  set ::cloud::loaded 1
  if {$::cloud::cacheSize < 10000} {set ::cloud::cacheSize 10000}
  foreach file [list [file join $::scidShareDir books cloud.dat] [scidConfigFile cloud]] {
    if {[catch {open $file r} f]} {continue}
    foreach line [split [read -nonewline $f] \n] {
      lassign [split $line \t] key time moves games
      if {![info exists cache($key)] || [lindex $cache($key) 0] < $time} {
        set cache($key) [list $time $moves $games]
      }
    }
    close $f
  }
}

# Write the newest ::cloud::cacheSize entries of each source
proc ::cloud::save {} {
  variable cache
  if {!$::cloud::changed} {return}
  set ::cloud::changed 0

  set list {}
  foreach key [array names cache] {
    lappend list [list [lindex $cache($key) 0] $key]
  }
  if {[catch {open [scidConfigFile cloud] w} f]} {return}
  foreach i [lsort -integer -decreasing -index 0 $list] {
    set key [lindex $i 1]
    set source [string range $key 0 [string first : $key]]
    if {[incr n($source)] > $::cloud::cacheSize} {continue}
    puts $f [join [concat [list $key] $cache($key)] \t]
  }
  close $f
}

# Delete everything received from the servers. The positions coming with Scid are loaded again
proc ::cloud::clearCache {parent} {
  set answer [tk_messageBox -parent $parent -type yesno -icon question -title [tr CloudClear] -message [tr CloudClearAsk]]
  if {$answer != "yes"} {return}
  array unset ::cloud::cache
  array unset ::cloud::nodata
  file delete [scidConfigFile cloud]
  set ::cloud::changed 0
  set ::cloud::loaded 0
  ::cloud::refresh
}

### Called when the board changes. Without argument for all windows

proc ::cloud::refresh {{windows {}}} {
  if {$windows == {}} {set windows [::cloud::windows]}
  foreach w $windows {
    ::cloud::refreshWin $w
  }
}

proc ::cloud::refreshWin {w} {
  variable cache
  if {!$::cloud::loaded} {::cloud::load}
  after cancel $::cloud::afterId($w)

  set key [::cloud::key $w]
  set now [clock seconds]
  if {[info exists cache($key)]} {
    ::cloud::show $w CloudCache
    if {!$::cloud::online || $now - [lindex $cache($key) 0] < $::cloud::maxAge * 86400 ||
        ([::cloud::isExplorer $w] && $::cloud::lichessToken == {})} {return}
  } elseif {!$::cloud::online} {
    ::cloud::show $w CloudOff
    ::cloud::trainingFailed $w $key
    return
  } elseif {[::cloud::isExplorer $w] && $::cloud::lichessToken == {}} {
    ::cloud::show $w CloudNoToken
    ::cloud::trainingFailed $w $key
    return
  } elseif {[info exists ::cloud::nodata($key)] && $now - $::cloud::nodata($key) < 600} {
    # don't ask again for 10 minutes
    ::cloud::show $w CloudUnknown
    ::cloud::trainingFailed $w $key
    return
  } else {
    ::cloud::show $w CloudWait
  }
  # Wait a little, the user may be moving through the game
  set ::cloud::afterId($w) [after 300 [list ::cloud::query $w]]
}

# Ask the server for the current position. The answer comes to ::cloud::done
proc ::cloud::query {w} {
  if {!$::cloud::online || ![winfo exists $w]} {return}
  if {$::cloud::token($w) != {}} {
    ::http::reset $::cloud::token($w) ignore
    set ::cloud::token($w) {}
  }
  set key [::cloud::key $w]
  set lichess [string match Lichess* $::cloud::src($w)]
  if {[info commands ::http::geturl] == {} ||
      ($lichess && [clock seconds] < $::cloud::blocked)} {
    ::cloud::failed $w
    return
  }
  # Lichess wants only one request at a time, so wait for the other window
  if {$lichess} {
    foreach other [::cloud::windows] {
      if {$other != $w && $::cloud::token($other) != {} && [string match Lichess* $::cloud::src($other)]} {
        set ::cloud::afterId($w) [after 200 [list ::cloud::query $w]]
        return
      }
    }
  }
  set headers {}
  if {$lichess} {
    if {!$::tb::online_available} {
      ::cloud::failed $w
      return
    }
    ::cloud::https
    set fen "[::cloud::fen] 0 1"
    switch $::cloud::src($w) {
      {Lichess Eval} {
        set url "https://lichess.org/api/cloud-eval?[::http::formatQuery fen $fen multiPv 5]"
      }
      {Lichess Masters} {
        set url "https://explorer.lichess.org/masters?[::http::formatQuery fen $fen moves 20 topGames 15]"
      }
      default {
        set url "https://explorer.lichess.org/lichess?[::http::formatQuery fen $fen moves 20 topGames 4 recentGames 0 \
            speeds [join [lindex $::cloud::filterOf($w) 0] ,] ratings [join [lindex $::cloud::filterOf($w) 1] ,]]"
      }
    }
    if {[::cloud::isExplorer $w]} {
      set headers [list Authorization "Bearer $::cloud::lichessToken"]
    }
  } else {
    # Plain http: the https handshake with this far away server stops Scid for about half a second
    set url "http://www.chessdb.cn/cdb.php?[::http::formatQuery action queryall board $key]"
  }
  # -binary: the answer is UTF-8 (player names), but without charset http would read it as iso8859-1
  if {[catch {::http::geturl $url -timeout 8000 -binary 1 -protocol [::cloud::protocol] -headers $headers \
                 -command [list ::cloud::done $w $key]} token]} {
    ::cloud::failed $w
  } elseif {[info exists ${token}(status)]} {
    # (Tcl 8.5 may have called the command already, for example after a time out)
    set ::cloud::token($w) $token
  }
}

# http callback. Answers for an earlier position are cached, but not shown
proc ::cloud::done {w key token} {
  variable cache
  set status [::http::status $token]
  set code [::http::ncode $token]
  set data [string trim [encoding convertfrom utf-8 [::http::data $token]]]
  ::http::cleanup $token
  if {$status == "ignore" || ![winfo exists $w]} {return}
  if {$token == $::cloud::token($w)} {set ::cloud::token($w) {}}
  set current [expr {$key == [::cloud::key $w]}]

  if {$code == 429} {
    set ::cloud::blocked [expr {[clock seconds] + 60}]
  }
  # The explorer refuses a missing or wrong token
  if {$code == 401} {
    if {$current} {::cloud::show $w CloudTokenBad}
    ::cloud::trainingFailed $w $key
    return
  }
  # Lichess answers 404 for positions without an evaluation
  if {$status != "ok" || ($code != 200 && $code != 404)} {
    if {$current} {::cloud::failed $w}
    ::cloud::trainingFailed $w $key
    return
  }

  set moves {}
  set games {}
  if {[string match {[MG]:*} $key]} {
    # {"white":..,"draws":..,"black":..,"moves":[{"uci":"e7e5","san":"e5","averageRating":2400,"white":..,"draws":..,"black":..,
    #   "game":null,"opening":{..}},..],"topGames":[..],"opening":{..}}  ("game" holds players as "white":{"name":..},
    #   so only numbers are taken)
    set i [string first {"topGames"} $data]
    if {$i < 0} {set i end}
    foreach m [lrange [split [string map [list "\{\"uci\":" \x01] [string range $data 0 $i]] \x01] 1 end] {
      if {![regexp {^"([a-h][1-8][a-h][1-8][qrbn]?)"} $m -> uci] ||
          ![regexp {"white":(\d+),"draws":(\d+),"black":(\d+)} $m -> white draws black]} {continue}
      set elo {}
      regexp {"averageRating":(\d+)} $m -> elo
      lappend moves [list $uci $white $draws $black $elo]
    }
    # "topGames":[{"uci":"e2e4","id":"aAbqI4ey","winner":"white","white":{"name":"Short, Nigel D","rating":2535},
    #   "black":{..},"year":1985,"month":"1985-04"},..]  (titled players have "title":"GM" before "name")
    foreach m [lrange [split [string map [list "\{\"uci\":" \x01] [string range $data $i end]] \x01] 1 end] {
      if {![regexp {^"([a-h][1-8][a-h][1-8][qrbn]?)"} $m -> uci] || ![regexp {"id":"(\w+)"} $m -> id]} {continue}
      set result \u00bd-\u00bd
      if {[regexp {"winner":"(white|black)"} $m -> winner]} {
        set result [expr {$winner == "white" ? "1-0" : "0-1"}]
      }
      set player {}
      foreach color {white black} {
        set name ?
        set elo {}
        regexp [string map [list COLOR $color] {"COLOR":\{[^\}]*"name":"([^"]*)"}] $m -> name
        regexp [string map [list COLOR $color] {"COLOR":\{[^\}]*"rating":(\d+)}] $m -> elo
        # JSON escapes like \u00e9 are the same in Tcl
        lappend player [subst -nocommands -novariables $name] $elo
      }
      set date {}
      if {![regexp {"month":"([0-9-]+)"} $m -> date]} {
        regexp {"year":(\d+)} $m -> date
      }
      lappend games [list $id $uci $result {*}$player $date]
    }
  } elseif {[string match L:* $key]} {
    # {"fen":"...","knodes":119133,"depth":60,"pvs":[{"moves":"e7e5 g1f3 ...","cp":22},...]}
    regexp {"depth":(\d+)} $data -> depth
    foreach {all pv type score} [regexp -all -inline {"moves":"([^"]*)","(cp|mate)":(-?\d+)} $data] {
      if {$type == "mate"} {set score "#$score"}
      lappend moves [list $pv $score $depth]
    }
  } else {
    # "move:e2e4,score:1,rank:2,note:! (20-06),winrate:50.08|move:..."
    foreach m [split $data |] {
      array unset r
      foreach item [split $m ,] {
        if {[regexp {^([a-z]+):(.*)$} $item -> name value]} {
          set r($name) $value
        }
      }
      if {![info exists r(move)] || ![string is integer -strict $r(score)]} {continue}
      if {![info exists r(winrate)]} {set r(winrate) {}}
      lappend moves [list $r(move) $r(score) $r(rank) $r(winrate)]
    }
  }

  if {$moves == {}} {
    set ::cloud::nodata($key) [clock seconds]
    if {$current} {
      ::cloud::show $w [expr {[info exists cache($key)] ? "CloudCache" : "CloudUnknown"}]
    }
    ::cloud::trainingFailed $w $key
    return
  }
  set cache($key) [list [clock seconds] $moves $games]
  set ::cloud::changed 1
  # Other windows with the same source show it too
  foreach other [::cloud::windows] {
    if {$key == [::cloud::key $other]} {::cloud::show $other CloudOnline}
  }
  # The training window waited for this answer
  if {[list $w $key] == $::cloud::trainingWait} {
    set ::cloud::trainingWait {}
    after idle [list ::cloud::trainingPlay $w]
  }
}

# No answer: show older cache data if there is some
proc ::cloud::failed {w} {
  if {[::cloud::isBlocked $w]} {
    ::cloud::show $w CloudBlocked
  } elseif {[info exists ::cloud::cache([::cloud::key $w])]} {
    ::cloud::show $w CloudOffline
  } else {
    ::cloud::show $w CloudNoConnection
  }
  ::cloud::trainingFailed $w [::cloud::key $w]
}

# Lichess asked to wait a minute ("429 Too Many Requests")
proc ::cloud::isBlocked {w} {
  return [expr {[string match Lichess* $::cloud::src($w)] && [clock seconds] < $::cloud::blocked}]
}

# Width on screen: Chinese, Japanese and Korean characters take two columns
proc ::cloud::len {s} {
  expr {[string length $s] + [regexp -all {[\u1100-\u115f\u2e80-\ua4cf\uac00-\ud7a3\uf900-\ufaff\uff00-\uff60]} $s]}
}

# Heading line. The columns are as wide as the data, or wider if a translated heading is longer
proc ::cloud::heading {heads mins} {
  set ::cloud::widths {}
  set line {}
  foreach h $heads m $mins right {0 1 1} {
    set w [expr {max($m, [::cloud::len $h])}]
    lappend ::cloud::widths $w
    set pad [string repeat { } [expr {$w - [::cloud::len $h]}]]
    if {$right} {append line " $pad$h"} else {append line $h$pad}
  }
  return $line
}

### Show the cached moves for the current position. Arg is the tr key for the status line

proc ::cloud::show {w msg} {
  variable cache
  set ::cloud::lastMsg($w) $msg
  set key [::cloud::key $w]
  set status [tr $msg]
  # Show when the cached data was received
  if {($msg == "CloudCache" || $msg == "CloudOffline") && [info exists cache($key)]} {
    append status " [clock format [lindex $cache($key) 0] -format %Y.%m.%d]"
  }
  set ::cloud::status($w) $status
  .main.board.bd delete cloudArrow
  set t $w.text
  $t configure -state normal
  $t delete 1.0 end
  foreach tag [$t tag names] {
    if {$tag != "nextmove" && $tag != "heading"} {$t tag delete $tag}
  }

  if {$msg == "CloudNoToken" || $msg == "CloudTokenBad"} {
    # Click opens the token dialog
    $t insert end "[tr CloudTokenNeeded]\n" tokenlink
    $t tag configure tokenlink -underline 1 -wrap word
    $t tag bind tokenlink <ButtonPress-1> [list ::cloud::tokenDialog $w]
  }
  if {[info exists cache($key)]} {
    if {[string match {[MG]:*} $key]} {
      ::cloud::showExplorer $t [lindex $cache($key) 1] [lindex $cache($key) 2]
    } elseif {[string match L:* $key]} {
      $t insert end "[::cloud::heading [list [tr CloudMove] [tr CloudEval] [tr Depth]] {7 6 5}]  [tr CloudLine]\n" heading
      ::cloud::showLichess $t [lindex $cache($key) 1]
    } else {
      $t insert end "[::cloud::heading [list [tr CloudMove] [tr CloudEval] [tr CloudScore]] {7 6 6}]\n" heading
      ::cloud::showChessdb $t [lindex $cache($key) 1]
    }
  }
  $t configure -state disabled
}

# uci -> san for the legal moves, for "array set"
proc ::cloud::sanMoves {} {
  set list {}
  foreach u [sc_pos movesUci] s [sc_pos moves] {
    lappend list $u $s
  }
  return $list
}

proc ::cloud::showChessdb {t moves} {
  array set san [::cloud::sanMoves]
  # Scores are for the side to move. Show them for White, like the tree window
  set black [expr {[sc_pos side] == "black"}]
  set line 1
  foreach m $moves {
    lassign $m uci score rank win
    if {![info exists san($uci)]} {continue}
    if {$black} {
      set score [expr {-$score}]
      if {$win != {}} {set win [expr {100.0 - $win}]}
    }
    if {$score >= 20000} {
      set score 1-0
    } elseif {$score <= -20000} {
      set score 0-1
    } else {
      set score [format %+.2f [expr {$score / 100.0}]]
    }
    if {$win != {}} {set win [format %.1f%% $win]}
    set mark [lindex {? { } !} $rank]
    lassign $::cloud::widths w1 w2 w3
    ::cloud::addLine $t $line $san($uci) [format "%*s %*s %s" $w2 $score $w3 $win $mark] $uci
    incr line
  }
}

# Like the tree window: move, number and share of the games, bar, score for White and draws.
# A click on a top game loads it
proc ::cloud::showExplorer {t moves games} {
  array set san [::cloud::sanMoves]
  set legal {}
  lassign {0 0 0} sumWhite sumDraws sumBlack
  foreach m $moves {
    lassign $m uci white draws black
    set uci [::cloud::uciMove $uci]
    if {![info exists san($uci)] || $white + $draws + $black == 0} {continue}
    lappend legal [list $uci $white $draws $black]
    incr sumWhite $white
    incr sumDraws $draws
    incr sumBlack $black
  }
  if {$legal == {}} {return}
  set sum [expr {$sumWhite + $sumDraws + $sumBlack}]

  # The bar goes before the third word of the heading, as in the tree window
  set head [tr TreeTitleRowShort]
  if {![regexp {^(\s*\S+\s+\S+ )(.*)$} $head -> head1 head2]} {lassign [list $head {}] head1 head2}
  $t insert end $head1 heading
  $t insert end "$head2\n" heading
  $t window create end-14c -create [list ::cloud::bar %W.head 0 0 0 {}]
  set line 1
  foreach m $legal {
    lassign $m uci white draws black
    set n [expr {$white + $draws + $black}]
    set tags [::cloud::lineTags $line $san($uci)]
    $t insert end [format "%2d: %-6s%7s:%5.1f%%" $line [::trans $san($uci)] [::cloud::games $n] [expr {100.0 * $n / $sum}]] $tags
    $t insert end "[::cloud::scoreDraws $white $draws $n]\n" $tags
    $t window create end-14c -create [list ::cloud::bar %W.bar$line $white $draws $black cloud$line 1]
    ::cloud::bindLine $t cloud$line $uci [list addSanMove $san($uci) -animate]
    incr line
  }
  $t insert end "[string repeat _ 43]\n[format "%-10s%7s:100.0%%" [tr TreeTotal:] [::cloud::games $sum]]" heading
  $t insert end "[::cloud::scoreDraws $sumWhite $sumDraws $sum]\n" heading
  $t window create end-14c -create [list ::cloud::bar %W.sum 0 0 0 {}]
  if {$games == {}} {return}

  # Top games, one line each: average rating, players, result, year
  $t insert end \n
  set i 0
  foreach g $games {
    lassign $g id uci result white whiteElo black blackElo date
    if {$result == "½-½"} {set result {=-=}}
    set elo [expr {[string is integer -strict $whiteElo] && [string is integer -strict $blackElo] ?
                   ($whiteElo + $blackElo) / 2 : "$whiteElo$blackElo"}]
    $t insert end [format "%4s %-15s %-15s %3s %4s\n" $elo [::cloud::shortName $white] [::cloud::shortName $black] \
        $result [string range $date 0 3]] game$i
    ::cloud::bindLine $t game$i [::cloud::uciMove $uci] {}
    $t tag bind game$i <ButtonPress-3> [list ::cloud::gameMenu [winfo toplevel $t] $id]
    incr i
  }
}

# Score for White and draws, as in the tree window
proc ::cloud::scoreDraws {white draws n} {
  return [format "  %5.1f%% %3.0f%%" [expr {100.0 * ($white + $draws / 2.0) / $n}] [expr {100.0 * $draws / $n}]]
}

# "Short, Nigel D" -> "Short N". Lichess user names stay as they are
proc ::cloud::shortName {name} {
  if {[regexp {^([^,]+), *(\S)} $name -> last first]} {set name "$last $first"}
  return [string range $name 0 14]
}

# Number of games in at most 6 characters: 99,999 402K 51.2M 207M 1.48G
proc ::cloud::games {n} {
  if {$n < 100000} {
    return [::utils::thousands $n]
  } elseif {$n < 1000000} {
    return "[expr {$n / 1000}]K"
  } elseif {$n < 999500000} {
    return "[format %.3g [expr {$n / 1e6}]]M"
  }
  return "[format %.3g [expr {$n / 1e9}]]G"
}

# Right click on a top game: Load or Merge, as in the best games window
proc ::cloud::gameMenu {w id} {
  set m $w.gameMenu
  catch {destroy $m}
  menu $m
  $m add command -label $::tr(Browse)    -command "::cloud::loadGame $w $id browse"
  $m add command -label $::tr(LoadGame)  -command "::cloud::loadGame $w $id load"
  $m add command -label $::tr(MergeGame) -command "::cloud::loadGame $w $id merge"
  tk_popup $m [winfo pointerx .] [winfo pointery .]
}

# Load a top game from Lichess as a new game at the current position, or merge it into the game
proc ::cloud::loadGame {w id action} {
  if {$action == "load"} {
    set confirm [::game::ConfirmDiscard]
    if {$confirm == 2} {return}
    if {$confirm == 0} {::game::Save}
  }
  if {[string match M:* [::cloud::key $w]]} {
    set url https://explorer.lichess.org/masters/pgn/$id
  } else {
    set url https://lichess.org/game/export/$id
  }
  set fen [::cloud::fen]
  set ::cloud::status($w) [tr CloudWait]
  ::cloud::https
  if {[catch {::http::geturl $url -timeout 8000 -binary 1 -headers [list Authorization "Bearer $::cloud::lichessToken"] \
               -command [list ::cloud::gameDone $w $fen $action]}]} {
    ::cloud::failed $w
  }
}

proc ::cloud::gameDone {w fen action token} {
  set ok [expr {[::http::status $token] == "ok" && [::http::ncode $token] == 200}]
  set pgn [encoding convertfrom utf-8 [::http::data $token]]
  ::http::cleanup $token
  if {!$ok} {
    if {[winfo exists $w]} {::cloud::failed $w}
    return
  }
  if {$action != "load"} {
    ::cloud::mergePgn $pgn $action
  } else {
    ::cloud::importGame $pgn $fen
  }
}

# mergeGame needs the game in a database, so it is saved in the clipbase first
proc ::cloud::mergePgn {pgn action} {
  set base [sc_base current]
  set clip [sc_info clipbase]
  sc_base switch $clip
  set err [catch {sc_base import data $pgn}]
  set gnum [sc_base numGames]
  sc_base switch $base
  if {$err} {
    bell
    return
  }
  ::windows::gamelist::Refresh
  if {$action == "merge"} {
    ::mergeGame $clip $gnum
  } else {
    ::gbrowser::new $clip $gnum [sc_pos location]
  }
}

# A new game from PGN, at the position fen (or the start)
proc ::cloud::importGame {pgn {fen {}}} {
  setTrialMode 0
  sc_game new
  catch {sc_game import $pgn}
  sc_move start
  while {$fen != {} && [::cloud::fen] != $fen && ![sc_pos isAt end]} {
    sc_move forward
  }
  updateBoard -pgn
  updateTitle
  updateMenuStates
  ::tools::graphs::score::Refresh
}

# One game of a broadcast. A round is a Lichess study, its games are the chapters
proc ::cloud::broadcastGame {round game} {
  set confirm [::game::ConfirmDiscard]
  if {$confirm == 2} {return}
  if {$confirm == 0} {::game::Save}
  # A finished game is known from the games of the player
  if {[info exists ::cloud::pgns($game)] && $::cloud::pgns($game) != {} && [string first {[Result "*"]} $::cloud::pgns($game)] < 0} {
    ::cloud::importGame $::cloud::pgns($game)
    return
  }
  ::cloud::get https://lichess.org/api/study/$round/$game.pgn [list ::cloud::broadcastGotGame $game]
}

proc ::cloud::broadcastGotGame {game status pgn} {
  if {$status != "ok"} {
    set ::cloud::broadcast(status) [tr CloudNoConnection]
    return
  }
  set ::cloud::pgns($game) $pgn
  ::cloud::importGame $pgn
  # A game still played has more moves now
  if {$::cloud::broadcast(shown) != {}} {::cloud::broadcastShowGames {*}$::cloud::broadcast(shown)}
}

# Length and short form of a game: 38 and "1.e4 e5 2.Nf3 Nc6 3.Bb5 a6 ... 38.Qe5+ Kh8"
proc ::cloud::gameMoves {pgn} {
  # The moves follow the empty line after the tags. Leave out comments, variations, NAGs, move numbers and the result
  set i [string first "\n\n" $pgn]
  if {$i < 0} {return {}}
  set text [string range $pgn $i end]
  regsub -all {\{[^\}]*\}} $text {} text
  while {[regsub -all {\([^()]*\)} $text {} text]} {}
  set sans {}
  foreach word [regexp -all -inline {\S+} $text] {
    regsub {^\d+\.+} $word {} word
    if {$word != {} && ![string match {$*} $word] && $word ni {1-0 0-1 1/2-1/2 *}} {lappend sans $word}
  }
  set n [llength $sans]
  set line {}
  set gap 0
  for {set i 0} {$i < $n} {incr i} {
    # The first 6 and the last 2 half moves
    if {$i == 6 && $n > 8} {
      append line "\u2026 "
      set i [expr {$n - 2}]
      set gap 1
    }
    set number [expr {$i / 2 + 1}]
    if {$i % 2 == 0} {
      append line "$number.[lindex $sans $i] "
    } elseif {$gap} {
      append line "$number...[lindex $sans $i] "
    } else {
      append line "[lindex $sans $i] "
    }
    set gap 0
  }
  return [list [expr {($n + 1) / 2}] [string trimright $line]]
}

# Bar like in the tree window: white wins, draws (grey) and black wins. Without games an empty space.
# It gets the bindings of the line
proc ::cloud::bar {c white draws black tag {grey 0}} {
  set height $::tree::barHeight
  canvas $c -width 60 -height $height -cursor top_left_arrow
  if {$grey} {
    $c configure -bg $::tree::canvasGrey
  } else {
    $c configure -bg $::tree::canvasBlank -highlightthickness 0
  }
  set n [expr {double($white + $draws + $black)}]
  if {$n == 0} {return $c}
  $c create rectangle 0 0 [expr {60 * $white / $n}] $height -fill white -width 0
  $c create rectangle [expr {60 * ($white + $draws) / $n}] 0 61 $height -fill grey10 -width 0
  foreach event {<ButtonPress-1> <Any-Enter> <Any-Leave>} {
    bind $c $event [[winfo parent $c] tag bind $tag $event]
  }
  return $c
}

# Lichess scores are already for White
proc ::cloud::showLichess {t pvs} {
  set line 1
  foreach m $pvs {
    lassign $m pv score depth
    if {[string index $score 0] != "#"} {
      set score [format %+.2f [expr {$score / 100.0}]]
    }
    set uci [lindex $pv 0]
    set pv [::cloud::sanPv $pv]
    if {$pv == {}} {continue}
    lassign $::cloud::widths w1 w2 w3
    set text [format "%*s %*s " $w2 $score $w3 $depth]
    foreach move [lrange $pv 1 end] {
      append text " [::trans $move]"
    }
    ::cloud::addLine $t $line [lindex $pv 0] $text $uci
    incr line
  }
}

# A clickable line
proc ::cloud::addLine {t line move text uci} {
  set tags [::cloud::lineTags $line $move]
  $t insert end "[format %-*s [lindex $::cloud::widths 0] [::trans $move]] $text\n" $tags
  ::cloud::bindLine $t cloud$line $uci [list addSanMove $move -animate]
}

# The next move of the game is highlighted
proc ::cloud::lineTags {line move} {
  set tags [list cloud$line]
  if {[string trimright $move +#] == [string trimright [sc_game info nextMoveNT] +#]} {lappend tags nextmove}
  return $tags
}

# Hovering highlights the text and shows the optional arrow
proc ::cloud::bindLine {t tag uci click} {
  $t tag bind $tag <ButtonPress-1> $click
  if {!$::cloud::arrow} {return}
  $t tag bind $tag <Any-Enter> "$t tag configure $tag -background $::highlightcolor ; ::cloud::drawArrow $uci"
  $t tag bind $tag <Any-Leave> "$t tag configure $tag -background {} ; .main.board.bd delete cloudArrow"
}

# Optional arrow on the main board for the move under the mouse.
# It is thicker than the engine arrows and lies below them, so it can still be seen for the same move
proc ::cloud::drawArrow {uci} {
  set c .main.board.bd
  $c delete cloudArrow
  set from [::board::sq [string range $uci 0 1]]
  set to [::board::sq [string range $uci 2 3]]
  set w [expr {1.5 * $::board::arrowWidth}]
  $c create line [::board::mark::GetArrowCoords $c $from $to $::board::arrowLength] -fill $::cloud::arrowColor \
      -arrow last -width $w -arrowshape [list [expr {$w * 2}] [expr {$w * 2}] [expr {$w * 0.8}]] -tag cloudArrow
  if {[$c find withtag engine] != {}} {
    $c lower cloudArrow engine
  }
}

# Lichess writes castling as king takes rook (e1h1). Returns the move as Scid writes it
proc ::cloud::uciMove {m} {
  set castle {e1h1 e1g1 e1a1 e1c1 e8h8 e8g8 e8a8 e8c8}
  if {[dict exists $castle $m] && $m ni [sc_pos movesUci]} {
    return [dict get $castle $m]
  }
  return $m
}

# Returns a list of SAN moves
proc ::cloud::sanPv {pv} {
  set san {}
  sc_game push copyfast
  foreach m $pv {
    if {[catch {sc_move addUCI [::cloud::uciMove $m]} s]} {break}
    lappend san [string trim $s]
  }
  sc_game pop
  return $san
}

### Training. Each window with the training button on plays for the side to move.
### Two such windows play against each other, like two engines

proc ::cloud::toggleTraining {w} {
  if {!$::cloud::train($w)} {
    if {[lindex $::cloud::trainingWait 0] == $w} {set ::cloud::trainingWait {}}
    return
  }
  # Play for the side to move now, like the engine training
  ::cloud::trainingPlay $w
}

# Called by ::tree::doTraining after each move. from is the engine, window ... that just moved.
# Returns 1 if another Cloud Database window trains
proc ::cloud::trainingMove {from} {
  foreach w [::cloud::windows] {
    if {$w != $from && $::cloud::train($w)} {
      ::cloud::trainingPlay $w
      return 1
    }
  }
  return 0
}

proc ::cloud::trainingPlay {w} {
  if {![winfo exists $w] || !$::cloud::train($w)} {return}
  set key [::cloud::key $w]
  if {[info exists ::cloud::cache($key)]} {
    ::cloud::playMove $w [lindex $::cloud::cache($key) 1]
  } else {
    # The move is played when the answer comes (or ::cloud::trainingFailed stops the training)
    set ::cloud::trainingWait [list $w $key]
    ::cloud::refresh $w
  }
}

# No answer for the position the training waits for
proc ::cloud::trainingFailed {w key} {
  if {[list $w $key] == $::cloud::trainingWait} {
    set ::cloud::trainingWait {}
    ::cloud::outOfBook $w
  }
}

proc ::cloud::outOfBook {w} {
  if {![winfo exists $w]} {return}
  set ::cloud::train($w) 0
  set msg CloudOutOfBook
  if {[::cloud::isBlocked $w]} {set msg CloudBlocked}
  set ::cloud::status($w) [tr $msg]
  bell
}

# The most frequent (or a random, as often as played) move of the explorer, the best move of chessdb.cn and Lichess
proc ::cloud::playMove {w moves} {
  array set san [::cloud::sanMoves]
  set choice {}
  if {[::cloud::isExplorer $w]} {
    set sum 0
    set list {}
    foreach m $moves {
      lassign $m uci white draws black
      set uci [::cloud::uciMove $uci]
      if {![info exists san($uci)]} {continue}
      set n [expr {$white + $draws + $black}]
      lappend list $uci $n
      incr sum $n
    }
    # The moves come sorted by the number of games
    set choice [lindex $list 0]
    if {$::cloud::trainingRandom && $sum > 0} {
      set r [expr {rand() * $sum}]
      foreach {uci n} $list {
        set choice $uci
        if {[set r [expr {$r - $n}]] < 0} {break}
      }
    }
  } else {
    # chessdb.cn and Lichess give the best move first
    foreach m $moves {
      set uci [::cloud::uciMove [lindex [lindex $m 0] 0]]
      if {[info exists san($uci)]} {
        set choice $uci
        break
      }
    }
  }
  if {$choice == {}} {
    ::cloud::outOfBook $w
    return
  }
  addSanMove $san($choice) -animate -notraining
  ::tree::doTraining $w
}

### Time controls and ratings for Lichess games.
### Changes are used after OK
### The slider widget is a custom canvas with variable traces triggering sliderDraw
### - totally ridiculous AI widget - S.A.

proc ::cloud::filterDialog {parent} {
  set w .cloudFilter
  if {[winfo exists $w]} {
    destroy $w
  }
  toplevel $w
  wm withdraw $w
  wm title $w [string trimright [tr CloudFilter] .]
  lassign $::cloud::filterOf($parent) speeds ratings
  label $w.lspeeds -text [tr CloudSpeeds]
  pack $w.lspeeds -side top -anchor w -padx 10 -pady {8 2}
  pack [frame $w.speeds] -side top -anchor w -padx 10
  set i 0
  foreach v $::cloud::allSpeeds text [list UltraBullet Bullet Blitz [tr CloudRapid] [tr CloudClassical] [tr CloudCorrespondence]] {
    set ::cloud::filter($v) [expr {$v in $speeds}]
    # Toggle buttons like on Lichess
    checkbutton $w.speeds.b$i -text $text -variable ::cloud::filter($v) -indicatoron 0 -padx 6 -pady 3 -selectcolor $::cloud::sliderColor
    pack $w.speeds.b$i -side left
    incr i
  }
  pack [frame $w.ratings] -side top -anchor w -padx 10 -pady {8 2}
  label $w.ratings.label -text [tr CloudRatings]
  label $w.ratings.range -textvariable ::cloud::ratingRange
  pack $w.ratings.label $w.ratings.range -side left -padx {0 5}
  # Slider with two handles for the lowest and highest rating. It snaps to the limits of the rating groups,
  # as Lichess has no other ratings
  # It is as wide as the dialog, and its size follows the font
  set line [font metrics font_Small -linespace]
  canvas $w.slider -width [expr {13 * [font measure font_Small 2500]}] -height [expr {2 * $line + 4}] -highlightthickness 0
  pack $w.slider -side top -fill x -padx 10 -pady {5 0}
  bind $w.slider <Configure> ::cloud::sliderDraw
  bind $w.slider <ButtonPress-1> {::cloud::sliderMove %x 1}
  bind $w.slider <B1-Motion> {::cloud::sliderMove %x 0}
  # Handle positions: limit 0 is rating 0 ... limit 8 is 2500, limit 9 is the open end
  set ::cloud::filter(lo) [::cloud::group [lindex $ratings 0]]
  set ::cloud::filter(hi) [expr {[::cloud::group [lindex $ratings end]] + 1}]
  trace add variable ::cloud::filter write ::cloud::sliderDraw
  bind $w.slider <Destroy> {trace remove variable ::cloud::filter write ::cloud::sliderDraw}
  ::cloud::sliderDraw
  frame $w.b
  dialogbutton $w.b.ok -text OK -command "if {\[::cloud::setFilter $parent\]} {destroy $w} else bell"
  dialogbutton $w.b.cancel -textvar ::tr(Cancel) -command "destroy $w"
  pack $w.b -side bottom -fill x -pady 5
  packbuttons right $w.b.cancel $w.b.ok
  bind $w <Escape> "destroy $w"
  bind $w <Return> "$w.b.ok invoke"
  update
  placeWinOverParent $w $parent
  wm state $w normal
  focus $w.b.ok
}

# Position of limit i on the slider
proc ::cloud::sliderX {i} {
  return [expr {$::cloud::slider(margin) + $::cloud::slider(step) * $i}]
}

# Index of the rating group
proc ::cloud::group {rating} {
  return [lsearch -exact $::cloud::allRatings $rating]
}

# Rating groups as text, with the limits: {1800} is 1800-2000, {2000 2200 2500} is 2000+
proc ::cloud::ratingText {ratings} {
  set hi [lindex $::cloud::allRatings [::cloud::group [lindex $ratings end]]+1]
  if {$hi == {}} {return "[lindex $ratings 0]+"}
  return "[lindex $ratings 0]-$hi"
}

proc ::cloud::sliderDraw {args} {
  set c .cloudFilter.slider
  if {![winfo exists $c]} {return}
  $c delete all
  # Handle radius, track height and spaces follow the font
  set r [expr {[font metrics font_Small -linespace] / 3}]
  set width [winfo width $c]
  if {$width < 2} {set width [winfo reqwidth $c]}
  set ::cloud::slider(margin) [expr {[font measure font_Small 2500] / 2 + $r}]
  set ::cloud::slider(step) [expr {($width - 2 * $::cloud::slider(margin)) / 9.0}]
  set y [expr {$r + 2}]
  $c create line [::cloud::sliderX 0] $y [::cloud::sliderX 9] $y -width [expr {$r / 2 + 2}] -fill grey60
  set i 0
  foreach rating [concat $::cloud::allRatings \u221e] {
    $c create text [::cloud::sliderX $i] [expr {2 * $r + 5}] -text $rating -font font_Small -anchor n
    incr i
  }
  set lo $::cloud::filter(lo)
  set hi $::cloud::filter(hi)
  set ::cloud::ratingRange [::cloud::ratingText [lrange $::cloud::allRatings $lo $hi-1]]
  $c create line [::cloud::sliderX $lo] $y [::cloud::sliderX $hi] $y -width [expr {$r / 2 + 2}] -fill $::cloud::sliderColor
  foreach i [list $lo $hi] {
    set x [::cloud::sliderX $i]
    $c create oval [expr {$x - $r}] 2 [expr {$x + $r}] [expr {2 * $r + 2}] -fill grey85
  }
}

# Mouse on the slider: a click takes the nearer handle, which then follows the mouse
proc ::cloud::sliderMove {x press} {
  set i [expr {round(($x - $::cloud::slider(margin)) / $::cloud::slider(step))}]
  if {$i < 0} {set i 0}
  if {$i > 9} {set i 9}
  set lo $::cloud::filter(lo)
  set hi $::cloud::filter(hi)
  if {$press} {
    set ::cloud::filter(handle) [expr {abs($i - $lo) < abs($i - $hi) || $i < $lo ? "lo" : "hi"}]
  }
  # At least one rating group between the handles
  if {$::cloud::filter(handle) == "lo"} {
    set ::cloud::filter(lo) [expr {min($i, $hi - 1)}]
  } else {
    set ::cloud::filter(hi) [expr {max($i, $lo + 1)}]
  }
}

# Returns 0 if no time control is chosen
proc ::cloud::setFilter {w} {
  set speeds {}
  foreach v $::cloud::allSpeeds {
    if {$::cloud::filter($v)} {lappend speeds $v}
  }
  if {$speeds == {}} {return 0}
  # The rating groups between the handles
  set ratings [lrange $::cloud::allRatings $::cloud::filter(lo) $::cloud::filter(hi)-1]
  set ::cloud::filterOf($w) [list $speeds $ratings]
  lset ::cloud::filters [::cloud::number $w]-1 $::cloud::filterOf($w)
  ::cloud::setLabels $w
  ::cloud::refresh $w
  return 1
}

### Download the newest games of a Lichess player and import them into the current database

proc ::cloud::downloadDialog {} {
  set w .cloudDownload
  if {[winfo exists $w]} {
    raiseWin $w
    return
  }
  toplevel $w
  wm withdraw $w
  wm title $w [tr CloudDownload]
  label $w.luser -text [tr CloudDownloadUser]
  entry $w.user -width 25 -textvariable ::cloud::lichessUser
  label $w.lmax -text [tr CloudDownloadMax]
  entry $w.max -width 8 -textvariable ::cloud::downloadMax
  label $w.status -textvariable ::cloud::downloadStatus -anchor w
  grid $w.luser $w.user -sticky w -padx 10 -pady 5
  grid $w.lmax $w.max -sticky w -padx 10 -pady 5
  grid $w.status -columnspan 2 -sticky w -padx 10 -pady 5
  frame $w.b
  dialogbutton $w.b.ok -textvar ::tr(Import) -command ::cloud::download
  dialogbutton $w.b.cancel -textvar ::tr(Cancel) -command ::cloud::downloadCancel
  grid $w.b -columnspan 2 -sticky ew
  packbuttons right $w.b.cancel $w.b.ok
  bind $w <Escape> ::cloud::downloadCancel
  bind $w <Return> "$w.b.ok invoke"
  bind $w <F1> {helpWindow Cloud Download}
  update
  placeWinOverParent $w .
  wm state $w normal
  focus $w.user
}

proc ::cloud::download {} {
  set user [string trim $::cloud::lichessUser]
  set max [string trim $::cloud::downloadMax]
  if {![regexp {^[A-Za-z0-9_-]+$} $user] || ($max != {} && ![string is integer -strict $max]) || $::cloud::downloadToken != {}} {
    bell
    return
  }
  if {[sc_base isReadOnly] || ![sc_base inUse]} {
    set ::cloud::downloadStatus [tr CloudDownloadReadOnly]
    bell
    return
  }
  set query {}
  if {$max != {}} {set query "?[::http::formatQuery max $max]"}
  set headers {}
  if {$::cloud::lichessToken != {}} {set headers [list Authorization "Bearer $::cloud::lichessToken"]}
  file mkdir $::scidDataDir
  set file [file join $::scidDataDir lichess-$user.pgn]
  set f [open $file w]
  fconfigure $f -translation binary
  ::cloud::https
  set ::cloud::downloadStatus [format [tr CloudDownloading] 0]
  if {[catch {::http::geturl https://lichess.org/api/games/user/$user$query -channel $f -binary 1 -headers $headers \
               -protocol [::cloud::protocol] -progress ::cloud::downloadProgress -command [list ::cloud::downloadDone $f $file]} ::cloud::downloadToken]} {
    close $f
    set ::cloud::downloadToken {}
    set ::cloud::downloadStatus [tr CloudNoConnection]
  }
}

proc ::cloud::downloadProgress {token total current} {
  set ::cloud::downloadStatus [format [tr CloudDownloading] [expr {$current / 1024}]]
}

proc ::cloud::downloadCancel {} {
  if {$::cloud::downloadToken != {}} {
    ::http::reset $::cloud::downloadToken
  } else {
    destroy .cloudDownload
  }
}

# Import the downloaded file like File -> Import PGN file
proc ::cloud::downloadDone {f file token} {
  close $f
  set status [::http::status $token]
  set code [::http::ncode $token]
  ::http::cleanup $token
  set ::cloud::downloadToken {}
  if {$status != "ok" || $code != 200} {
    if {$code == 404} {
      set ::cloud::downloadStatus [tr CloudDownloadNoUser]
    } elseif {$status == "reset"} {
      set ::cloud::downloadStatus {}
    } else {
      set ::cloud::downloadStatus [tr CloudNoConnection]
    }
    return
  }
  destroy .cloudDownload
  doPgnFileImport $file "" 0 0
  file delete $file
  refreshWindows all
}

### Lichess broadcasts: the monthly database files (all official broadcasts since 2020), and the recent
### tournaments of the Lichess broadcast page. The games are imported into the current database

proc ::cloud::broadcastDialog {} {
  set w .cloudBroadcast
  if {[winfo exists $w]} {
    raiseWin $w
    return
  }
  toplevel $w
  wm withdraw $w
  wm title $w [tr CloudBroadcast]

  label $w.lmonths -text [tr CloudBroadcastMonths] -font font_Bold
  pack $w.lmonths -side top -anchor w -padx 10 -pady 5
  pack [frame $w.months] -side top -anchor w -padx 10 -pady 5
  label $w.months.lfrom -text [tr CloudBroadcastFrom]
  ttk::combobox $w.months.from -width 8 -state readonly -textvariable ::cloud::broadcast(from)
  label $w.months.lto -text [tr CloudBroadcastTo]
  ttk::combobox $w.months.to -width 8 -state readonly -textvariable ::cloud::broadcast(to)
  button $w.months.get -textvar ::tr(Import) -command ::cloud::broadcastMonths
  pack $w.months.lfrom $w.months.from $w.months.lto $w.months.to -side left -padx {0 5}
  # Size and games of the months chosen
  label $w.months.total -textvariable ::cloud::broadcast(total)
  pack $w.months.get $w.months.total -side left -padx {10 0}
  # Clear the selected text, which looks like a blue field
  foreach c {from to} {
    bind $w.months.$c <<ComboboxSelected>> {%W selection clear ; ::cloud::broadcastTotal}
  }

  addHorizontalRule $w

  label $w.ltours -text [tr CloudBroadcastTours] -font font_Bold
  pack $w.ltours -side top -anchor w -padx 10 -pady 3
  pack [frame $w.search] -side top -fill x -padx 10
  label $w.search.l -text [tr Search]:
  entry $w.search.e -textvariable ::cloud::broadcast(search)
  button $w.search.lichess -text [tr Search] -command ::cloud::broadcastSearch
  pack $w.search.l -side left
  pack $w.search.lichess -side right -padx {5 0}
  pack $w.search.e -side left -fill x -expand 1 -padx 5
  # Tournaments above, players below. The border between them can be moved
  ttk::panedwindow $w.pane -orient vertical
  pack $w.pane -side top -fill both -expand 1 -padx 10 -pady 5
  frame $w.list
  frame $w.bottom
  $w.pane add $w.list -weight 1
  $w.pane add $w.bottom -weight 1
  ttk::treeview $w.list.t -columns {name date players} -show headings -height 10 -yscrollcommand "$w.list.y set"
  scrollbar $w.list.y -command "$w.list.t yview"
  foreach c {name date players} key {CloudBroadcastName Date CloudBroadcastPlayers} width {300 80 300} {
    $w.list.t heading $c -text [tr $key]
    $w.list.t column $c -width $width
  }
  pack $w.list.y -side right -fill y -pady 3
  pack $w.list.t -side left -fill both -expand 1 -pady 3

  # Preview: the players of the selected tournament, and its official standings in the web browser
  frame $w.preview
  pack $w.preview -in $w.bottom -side top -fill x -pady {5 0}
  # The name of the tournament can be copied
  entry $w.preview.name -textvariable ::cloud::broadcast(tour) -state readonly -relief flat -font font_Regular \
      -readonlybackground [$w cget -background] -width 0
  label $w.preview.l -text [tr CloudBroadcastPreview] -font font_Bold
  pack $w.preview.l $w.preview.name -side left
  # Search in the players, like in the tournaments
  frame $w.psearch
  pack $w.psearch -in $w.bottom -side top -fill x -pady 4
  label $w.psearch.l -text [tr Search]:
  entry $w.psearch.e -textvariable ::cloud::broadcast(player)
  button $w.psearch.standings -text [tr CloudBroadcastStandings] -state disabled
  ::utils::tooltip::Set $w.psearch.standings [tr CloudBroadcastStandingsTip]
  pack $w.psearch.l -side left
  pack $w.psearch.standings -side right
  pack $w.psearch.e -side left -fill x -expand 1 -padx 5
  autoscrollframe $w.players text $w.players.t -height 8 -width 60 -wrap none -state disabled -font font_Fixed
  pack $w.players -in $w.bottom -side top -fill both -expand 1 -pady {2 0}

  label $w.status -textvariable ::cloud::broadcast(status) -anchor w
  pack $w.status -side top -fill x -padx 10
  frame $w.b
  dialogbutton $w.b.get -text [tr CloudBroadcastGet] -command ::cloud::broadcastTours
  # Tournaments selected, and their games
  label $w.b.selected -textvariable ::cloud::broadcast(selected)
  pack $w.b.selected -side left -padx 10
  dialogbutton $w.b.close -textvar ::tr(Close) -command "destroy $w"
  pack $w.b -side bottom -fill x -pady 5
  packbuttons right $w.b.close $w.b.get
  bind $w <Escape> "destroy $w"
  # bind $w.list.t <Double-Button-1> ::cloud::broadcastTours
  bind $w.list.t <<TreeviewSelect>> ::cloud::broadcastSelect
  bind $w.search.e <Return> ::cloud::broadcastSearch
  trace add variable ::cloud::broadcast(search) write ::cloud::broadcastShow
  trace add variable ::cloud::broadcast(player) write ::cloud::broadcastPlayers
  bind $w <Destroy> {if {"%W" == ".cloudBroadcast"} {
    trace remove variable ::cloud::broadcast(search) write ::cloud::broadcastShow
    trace remove variable ::cloud::broadcast(player) write ::cloud::broadcastPlayers
  }}
  bind $w <F1> {helpWindow Cloud Broadcasts}

  ::cloud::broadcastList
  ::cloud::broadcastShow
  update
  placeWinOverParent $w .
  wm state $w normal
  focus $w.search.e
  # The months of the database files
  if {$::cloud::months == {}} {
    ::cloud::get https://database.lichess.org/ ::cloud::broadcastMonthList
  } else {
    ::cloud::broadcastMonthList ok {}
  }
}

# Lichess needs https (package tls) with the server name (SNI), which tls 1.7 only sends when asked.
# Lichess also wants the name of the program (User-Agent), as in the correspondence chess requests
proc ::cloud::https {} {
  ::http::register https 443 ::cloud::tlsSocket
  ::http::config -useragent "Scid vs PC/$::scidVersion (https://scidvspc.sourceforge.net)"
}

# tls 1.7 makes the https handshake in blocking mode, so Scid stops until the server answers
# (and the time out of http does not help). With a non-blocking socket Scid does not wait
proc ::cloud::tlsSocket {args} {
  set sock [::tls::socket -autoservername 1 {*}$args]
  fconfigure $sock -blocking 0
  return $sock
}

# http before 2.9 (Tcl 8.6.8 and older) reads "chunked" answers in blocking mode and without time out,
# so a slow network stops Scid. For HTTP/1.0 the servers do not send them
proc ::cloud::protocol {} {
  if {[package vcompare [package provide http] 2.9] < 0} {return 1.0}
  return 1.1
}

# Simple https request. The command gets the status (ok, or an error) and the answer
proc ::cloud::get {url command} {
  ::cloud::https
  # (keepalive: the next request uses the same connection, which is much faster)
  if {[catch {::http::geturl $url -timeout 60000 -binary 1 -keepalive 1 -protocol [::cloud::protocol] \
                 -command [list ::cloud::got $command]}]} {
    {*}$command error {}
  }
}

proc ::cloud::got {command token} {
  set status [::http::status $token]
  if {$status == "ok" && [::http::ncode $token] != 200} {set status [::http::ncode $token]}
  set data [encoding convertfrom utf-8 [::http::data $token]]
  ::http::cleanup $token
  {*}$command $status $data
}

# "https://database.lichess.org/broadcast/lichess_db_broadcast_2026-10.pgn.zst" lines, newest first
proc ::cloud::broadcastMonthList {status data} {
  if {$status != "ok"} {
    set ::cloud::broadcast(status) [tr CloudNoConnection]
    return
  }
  # The page of database.lichess.org has a row for each month:
  # <td class="right">22.6 MB</td> <td class="right">35,430</td> ... lichess_db_broadcast_2026-10.pgn.zst
  foreach row [split [string map {<tr> \x01} $data] \x01] {
    if {[regexp {>([\d.]+) (kB|MB|GB)</td>\s*<td class="right">([\d,]+)</td>.*lichess_db_broadcast_(\d{4}-\d\d)} $row -> size unit games month]} {
      set size [expr {$size * [dict get {kB 0.001 MB 1 GB 1000} $unit]}]
      set ::cloud::monthInfo($month) [list $size [string map {, {}} $games]]
      lappend ::cloud::months $month
    }
  }
  set ::cloud::months [lsort -unique $::cloud::months]
  if {![winfo exists .cloudBroadcast]} {return}
  # "To" is a limit, like a date: 2026-01 to 2026-02 is January only
  set limits {}
  foreach month $::cloud::months {
    lappend limits [::cloud::nextMonth $month]
  }
  .cloudBroadcast.months.from configure -values $::cloud::months
  .cloudBroadcast.months.to configure -values $limits
  if {$::cloud::broadcast(from) ni $::cloud::months} {set ::cloud::broadcast(from) [lindex $::cloud::months end]}
  if {$::cloud::broadcast(to) ni $limits} {set ::cloud::broadcast(to) [lindex $limits end]}
  ::cloud::broadcastTotal
}

proc ::cloud::nextMonth {month} {
  scan $month %d-%d year m
  if {[incr m] > 12} {
    set m 1
    incr year
  }
  return [format %d-%02d $year $m]
}

# The months from "from" up to (not including) "to"
proc ::cloud::chosenMonths {} {
  set chosen {}
  foreach month $::cloud::months {
    if {$month >= $::cloud::broadcast(from) && $month < $::cloud::broadcast(to)} {lappend chosen $month}
  }
  return $chosen
}

# Size and games of the chosen months
proc ::cloud::broadcastTotal {} {
  set size 0
  set games 0
  foreach month [::cloud::chosenMonths] {
    lassign $::cloud::monthInfo($month) s g
    set size [expr {$size + $s}]
    incr games $g
  }
  set ::cloud::broadcast(total) [format [tr CloudBroadcastTotal] [format %.0f $size] [::utils::thousands $games]]
  if {$games == 0} {set ::cloud::broadcast(total) {}}
}

# Ask Lichess for tournaments: the broadcast page (about 3 pages, the last weeks),
# or the search (back to 2021, here up to 5 pages). New tournaments are added to the list
proc ::cloud::broadcastList {} {
  ::cloud::broadcastAsk https://lichess.org/api/broadcast/top 3 1 {} {}
}

proc ::cloud::broadcastSearch {} {
  if {[string trim $::cloud::broadcast(search)] == {}} {
    bell
    return
  }
  ::cloud::broadcastAsk https://lichess.org/api/broadcast/search 5 1 [list q $::cloud::broadcast(search)] {}
}

proc ::cloud::broadcastAsk {url pages page query found} {
  set ::cloud::broadcast(status) "[tr CloudWait] ($page)"
  ::cloud::get $url?[::http::formatQuery {*}$query page $page] [list ::cloud::broadcastPage $url $pages $page $query $found]
}

proc ::cloud::broadcastPage {url pages page query found status data} {
  # Each tournament starts with "tour", then "id":"pC3rzzmb","name":"...", and has "players":"Carlsen, Caruana" and "dates":[1790960400000
  foreach t [lrange [split [string map [list "\{\"tour\":\{" \x01] $data] \x01] 1 end] {
    if {![regexp {^"id":"(\w+)","name":"((?:[^"\\]|\\.)*)"} $t -> id name]} {continue}
    set players {}
    regexp {"players":"((?:[^"\\]|\\.)*)"} $t -> players
    # First and last day
    set date {}
    set end {}
    if {[regexp {"dates":\[(\d+)(?:,(\d+))?} $t -> ms ms2]} {
      set date [clock format [expr {$ms / 1000}] -format %Y.%m.%d]
      set end [expr {$ms2 == {} ? $date : [clock format [expr {$ms2 / 1000}] -format %Y.%m.%d]}]
    }
    set standings {}
    regexp {"standings":"([^"]*)"} $t -> standings
    # JSON escapes like \u00e9 are the same in Tcl
    lappend found [list $id [subst -nocommands -novariables $name] $date [subst -nocommands -novariables $players] $standings $end]
  }
  # Older pages of the broadcast page are "too old", or there is no next page
  if {$status == "ok" && $page < $pages && [string match {*"nextPage":[0-9]*} $data]} {
    ::cloud::broadcastAsk $url $pages [incr page] $query $found
    return
  }
  if {$status != "ok" && $found == {}} {
    set ::cloud::broadcast(status) [tr CloudNoConnection]
    return
  }
  # New tournaments are added, known ones get the new data (dates, standings)
  foreach tour $found {
    set i [lsearch -exact -index 0 $::cloud::tours [lindex $tour 0]]
    if {$i < 0} {
      lappend ::cloud::tours $tour
    } else {
      lset ::cloud::tours $i $tour
    }
  }
  set ::cloud::tours [lsort -decreasing -index 2 $::cloud::tours]
  set ::cloud::broadcast(status) [format [tr CloudBroadcastFound] [llength $found]]
  ::cloud::broadcastShow
}

# Show the tournaments with all words of the search text in the name, the players or the date
proc ::cloud::broadcastShow {args} {
  set t .cloudBroadcast.list.t
  if {![winfo exists $t]} {return}
  $t delete [$t children {}]
  # The font of the list, in bold
  if {"cloudBold" ni [font names]} {
    set font [ttk::style lookup Treeview -font]
    font create cloudBold {*}[font actual [expr {$font == {} ? "TkDefaultFont" : $font}]] -weight bold
  }
  $t tag configure section -foreground grey20 -background grey70 -font cloudBold
  # Ongoing and finished tournaments, each part with a heading
  set today [clock format [clock seconds] -format %Y.%m.%d]
  foreach part {ongoing past} {set list($part) {}}
  foreach tour $::cloud::tours {
    lassign $tour id name date players standings end
    set ok 1
    foreach word $::cloud::broadcast(search) {
      if {[string first [string tolower $word] [string tolower "$name $players $date"]] < 0} {set ok 0}
    }
    if {!$ok} {continue}
    if {$date > $today} continue
    if {$end == {}} {set end $date}
    set part [expr {$end >= $today ? "ongoing" : "past"}]
    lappend list($part) [list $id $name $date $players]
  }
  foreach part {ongoing past} key {CloudBroadcastOngoing CloudBroadcastPast} {
    if {$list($part) == {}} {continue}
    $t insert {} end -id section:$part -values [list "\u2500\u2500 [tr $key] \u2500\u2500"] -tags section
    foreach tour $list($part) {
      $t insert {} end -id [lindex $tour 0] -values [lrange $tour 1 end]
    }
  }
}

# A tournament was selected: show its players a moment later (the user may be moving through the list)
proc ::cloud::broadcastSelect {} {
  set t .cloudBroadcast.list.t
  set id [$t focus]
  # The headings of the parts are no tournaments
  ::cloud::broadcastSelected
  if {[string match section:* $id]} {return}
  set standings [lindex [lsearch -exact -index 0 -inline $::cloud::tours $id] 4]
  set ::cloud::broadcast(tour) "[lindex [lsearch -exact -index 0 -inline $::cloud::tours $id] 1]"
  .cloudBroadcast.psearch.standings configure -state [expr {$standings == {} ? "disabled" : "normal"}] -command [list openURL $standings]
  after cancel $::cloud::broadcast(after)
  set ::cloud::broadcast(player) {}
  if {[info exists ::cloud::players($id)]} {
    ::cloud::broadcastPlayers
  } elseif {$id != {}} {
    set ::cloud::broadcast(after) [after 500 [list ::cloud::broadcastAskPlayers $id]]
  }
}

# [{"name":"Seo, Jung Min","title":"IM","rating":2505,"fideId":1734687,"fed":"SWE","played":11,...,"score":8.5,"rank":1},...]
proc ::cloud::broadcastAskPlayers {id} {
  if {[info exists ::cloud::asked($id)]} {return}
  set ::cloud::asked($id) 1
  ::cloud::get https://lichess.org/broadcast/$id/players [list ::cloud::broadcastGotPlayers $id]
}

# The selected tournaments and their games played (from the players). Missing players are asked, one after the other
proc ::cloud::broadcastSelected {} {
  set n 0
  set games 0
  set missing {}
  foreach id [.cloudBroadcast.list.t selection] {
    if {[string match section:* $id]} {continue}
    incr n
    if {![info exists ::cloud::players($id)]} {
      lappend missing $id
      continue
    }
    set played 0
    foreach p $::cloud::players($id) {
      if {[string is integer -strict [lindex $p 4]]} {incr played [lindex $p 4]}
    }
    incr games [expr {$played / 2}]
  }
  set ::cloud::broadcast(selected) [format [tr CloudBroadcastSelected] $n [::utils::thousands $games]]
  if {$missing != {}} {
    append ::cloud::broadcast(selected) " ..."
    # The tournament with the focus is asked a moment later
    set id [lindex $missing 0]
    if {$id == [.cloudBroadcast.list.t focus]} {set id [lindex $missing 1]}
    if {$id != {}} {::cloud::broadcastAskPlayers $id}
  }
  if {$n == 0} {set ::cloud::broadcast(selected) {}}
}

proc ::cloud::broadcastGotPlayers {id status data} {
  unset -nocomplain ::cloud::asked($id)
  if {$status != "ok"} {return}
  set list {}
  foreach p [lrange [split [string map [list "\{\"name\":" \x01] $data] \x01] 1 end] {
    lappend list [::cloud::broadcastPlayer $p]
  }
  set ::cloud::players($id) $list
  # No players: maybe a later part of a tournament group (like the final of a knockout), which has no games yet
  if {$list == {}} {
    ::cloud::get https://lichess.org/api/broadcast/$id [list ::cloud::broadcastGotGroup $id]
  }
  ::cloud::broadcastPlayers
  if {[winfo exists .cloudBroadcast]} {::cloud::broadcastSelected}
}

# "group":{"id":"nw8Vi8ve","slug":"tcec-cup-17","name":"TCEC Cup 17","tours":[{"id":"m5SyyCpL","name":"Round 32","active":true,"live":true},...]}
proc ::cloud::broadcastGotGroup {id status data} {
  set i [string first {"group":} $data]
  if {$status != "ok" || $i < 0} {return}
  set data [string range $data $i end]
  regexp {"name":"((?:[^"\\]|\\.)*)"} $data -> name
  set tours {}
  foreach {all tour tourName more} [regexp -all -inline {\{"id":"(\w+)","name":"((?:[^"\\]|\\.)*)"([^\}]*)\}} $data] {
    lappend tours [list $tour [subst -nocommands -novariables $tourName] [string match {*"live":true*} $more]]
  }
  set ::cloud::groups($id) [list [subst -nocommands -novariables $name] $tours]
  ::cloud::broadcastPlayers
}

# A player of Lichess: "Carlsen, Magnus","title":"GM","rating":2823,"fideId":1503014,"fed":"NOR",...
# Returns {name title rating fed played score rank fideId performance ratingChange birthYear}
proc ::cloud::broadcastPlayer {text} {
  regexp {^"((?:[^"\\]|\\.)*)"} $text -> name
  set player [list [subst -nocommands -novariables $name]]
  foreach field {title rating fed played score rank fideId} {
    set value {}
    regexp "\"$field\":\"?(\[^,\"\}\]*)" $text -> value
    lappend player $value
  }
  # "performances" and "ratingDiffs" hold one number for the time control ("standard":2695), "year" is the birth year
  foreach field {performances ratingDiffs year} {
    set value {}
    regexp [format {"%s":\{?(?:"\w+":)?(-?\d+)} $field] $text -> value
    if {$field == "ratingDiffs" && $value > 0} {set value +$value}
    lappend player $value
  }
  return $player
}

# Text in columns. Values longer than a wide column are cut
proc ::cloud::columns {values widths rights} {
  set line {}
  foreach v $values width $widths right $rights {
    if {[string length $v] > $width && $width > 5} {set v [string range $v 0 $width-1]}
    append line [format [expr {$right ? "%*s " : "%-*s "}] $width $v]
  }
  return $line
}

# Player list: rank, title, name, rating, federation, points, performance, rating change
proc ::cloud::playerLine {values} {
  return "[string trimright [::cloud::columns $values {3 3 26 4 3 5 5 4} {1 0 0 1 0 1 1 1}]]\n"
}

# The text box for the players, empty
proc ::cloud::playersText {} {
  set t .cloudBroadcast.players.t
  $t configure -state normal
  $t delete 1.0 end
  foreach tag [$t tag names] {
    if {$tag != "sel"} {$t tag delete $tag}
  }
  $t tag configure heading -foreground grey40
  $t tag configure name -font font_Bold
  $t tag configure win -foreground darkgreen
  $t tag configure loss -foreground red3
  $t tag configure moves -foreground grey35
  set ::cloud::broadcast(shown) {}
  return $t
}

# The players of the selected tournament with the search text in the name, title or federation.
# A click shows the games of a player
proc ::cloud::broadcastPlayers {args} {
  set id [.cloudBroadcast.list.t focus]
  if {![winfo exists .cloudBroadcast] || ![info exists ::cloud::players($id)]} {return}
  set t [::cloud::playersText]
  .cloudBroadcast.preview.l configure -text "[tr CloudBroadcastPreview] ([llength $::cloud::players($id)]):"
  if {$::cloud::players($id) == {}} {
    if {[info exists ::cloud::groups($id)]} {
      # The other parts of the group, a click shows them
      lassign $::cloud::groups($id) group tours
      $t insert end "[format [tr CloudBroadcastGroup] $group]\n"
      foreach tour $tours {
        lassign $tour tourId tourName live
        if {$live} {append tourName " ([tr CloudBroadcastLive])"}
        $t insert end "  $tourName\n" t$tourId
        if {[.cloudBroadcast.list.t exists $tourId]} {
          ::cloud::bindLink $t t$tourId ".cloudBroadcast.list.t selection set $tourId ; .cloudBroadcast.list.t focus $tourId ; .cloudBroadcast.list.t see $tourId"
        }
      }
    } else {
      $t insert end [tr CloudBroadcastNoPlayers]
    }
  } else {
    $t insert end [::cloud::playerLine [tr CloudBroadcastHead]] heading
  }
  set i 0
  foreach p $::cloud::players($id) {
    lassign $p name title rating fed played score rank fideId perf diff
    set search [string tolower $::cloud::broadcast(player)]
    if {$search != {} && [string first $search [string tolower "$name $title $fed"]] < 0} {continue}
    set pid [::cloud::playerId $fideId $name]
    if {$score != {}} {
      set score "$score/$played"
    } elseif {[info exists ::cloud::games($id,$pid)]} {
      # Lichess sometimes has no points in the list, but the games of the player have them
      set score [::cloud::points [lindex $::cloud::games($id,$pid) 1]]
    }
    $t insert end [::cloud::playerLine [list $rank $title $name $rating $fed $score $perf $diff]] p$i
    ::cloud::bindLink $t p$i [list ::cloud::broadcastGames $id $pid]
    incr i
  }
  $t configure -state disabled
}

# Points of the games played: 7.5/11
proc ::cloud::points {games} {
  set points 0
  set n 0
  foreach g $games {
    switch -- [lindex $g 5] {
      1 {set points [expr {$points + 1}] ; incr n}
      1/2 {set points [expr {$points + 0.5}] ; incr n}
      0 {incr n}
    }
  }
  return "[expr {$points == int($points) ? int($points) : $points}]/$n"
}

# The player ID of Lichess is the FIDE ID, or else the name
proc ::cloud::playerId {fideId name} {
  return [expr {$fideId != {} ? $fideId : $name}]
}

# Clickable text: highlighted under the mouse
proc ::cloud::bindLink {t tag command} {
  $t tag bind $tag <ButtonPress-1> $command
  $t tag bind $tag <Any-Enter> "$t tag configure $tag -background $::highlightcolor ; $t configure -cursor hand2"
  $t tag bind $tag <Any-Leave> "$t tag configure $tag -background {} ; $t configure -cursor {}"
}

# The games of a player in this tournament, asked once
proc ::cloud::broadcastGames {id player} {
  if {[info exists ::cloud::games($id,$player)]} {
    ::cloud::broadcastShowGames $id $player
  } else {
    ::cloud::get https://lichess.org/broadcast/$id/players/[::http::mapReply $player] [list ::cloud::broadcastGotGames $id $player]
  }
}

# The player, then "games":[ with "opponent" (a player), "color":"black","points":"1/2","ratingDiff":-1 for each game
proc ::cloud::broadcastGotGames {id player status data} {
  if {$status != "ok"} {return}
  set i [string first {"games":} $data]
  set games {}
  # Each game starts with "round":"VnCnEx5v","id":"WYA2NBBu", the opponent is a player
  foreach g [lrange [split [string map [list "\{\"round\":" \x01] [string range $data $i end]] \x01] 1 end] {
    set round {}
    set game {}
    regexp {^"(\w+)","id":"(\w+)"} $g -> round game
    lassign [::cloud::broadcastPlayer [string range $g [string first {"opponent":} $g]+19 end]] name title rating fed played score rank fideId
    # "*": not played yet
    set color {}
    set points *
    set change {}
    regexp {"color":"(\w)} $g -> color
    regexp {"points":"([^"]*)"} $g -> points
    regexp {"ratingDiff":(-?\d+)} $g -> change
    if {$change > 0} {set change +$change}
    lappend games [list $name $title $rating $fed $color $points $change [::cloud::playerId $fideId $name] $round $game]
  }
  set ::cloud::games($id,$player) [list [::cloud::broadcastPlayer [string range $data 8 $i]] $games]
  ::cloud::broadcastShowGames $id $player
}

# The player with age, rank, performance and rating change, then the games. A click on an opponent shows his games
proc ::cloud::broadcastShowGames {id player} {
  if {![winfo exists .cloudBroadcast] || $id != [.cloudBroadcast.list.t focus]} {return}
  lassign $::cloud::games($id,$player) p games
  lassign $p name title rating fed played score rank fideId perf diff year
  set t [::cloud::playersText]
  $t insert end "\u25c0 [tr CloudBroadcastAllPlayers]\n" back
  ::cloud::bindLink $t back ::cloud::broadcastPlayers
  $t insert end "$title $name" name
  set info {}
  foreach value [list $rating $fed] {
    if {$value != {}} {append info "  $value"}
  }
  if {$year != {}} {append info "  [format [tr CloudBroadcastAge] [expr {[clock format [clock seconds] -format %Y] - $year}]]"}
  # (if instead of expr, which would make +12 a 12)
  foreach key {CloudBroadcastRank CloudBroadcastPoints CloudBroadcastPerf Elo} value [list $rank [::cloud::points $games] $perf $diff] {
    if {$value == {}} {set value \u2013}
    append info "   [tr $key]: $value"
  }
  $t insert end "$info\n\n"
  $t insert end [::cloud::columns [tr CloudBroadcastGamesHead] {3 3 4 5 3 26 4 3 4} {1 0 1 1 0 0 1 0 1}]\n heading
  set ::cloud::broadcast(shown) [list $id $player]
  set ask {}
  set i 0
  foreach g $games {
    lassign $g oName oTitle oRating oFed color points change oId round game
    set color [expr {$color == "w" ? "\u25cb" : ($color == "b" ? "\u25cf" : "")}]
    set result [expr {$points == "1" ? "win" : ($points == "0" ? "loss" : "")}]
    set moves {}
    set line {}
    if {![info exists ::cloud::pgns($game)]} {
      if {$ask == {} && $game != {}} {set ask [list $round $game]}
    } elseif {$::cloud::pgns($game) != {}} {
      lassign [::cloud::gameMoves $::cloud::pgns($game)] moves line
    }
    # A click on the opponent shows his games, a click on the other columns loads the game
    set tag g[incr i]
    $t insert end [::cloud::columns [list $i $color] {3 3} {1 0}] r$i [::cloud::columns [list $points] 4 1] [list r$i $result] \
        [::cloud::columns [list $moves] 5 1] r$i [::cloud::columns [list $oTitle $oName $oRating $oFed $change] {3 26 4 3 4} {0 0 1 0 1}] $tag \
        "$line\n" [list r$i moves]
    ::cloud::bindLink $t $tag [list ::cloud::broadcastGames $id $oId]
    if {$game != {}} {::cloud::bindLink $t r$i [list ::cloud::broadcastGame $round $game]}
  }
  $t configure -state disabled
  # The games, one after the other, for the length and the moves
  if {$ask != {} && $::cloud::broadcast(asking) == {}} {
    set ::cloud::broadcast(asking) $ask
    ::cloud::get https://lichess.org/api/study/[join $ask /].pgn [list ::cloud::broadcastGotPgn [lindex $ask 1]]
  }
}

proc ::cloud::broadcastGotPgn {game status pgn} {
  set ::cloud::broadcast(asking) {}
  set ::cloud::pgns($game) [expr {$status == "ok" ? $pgn : {}}]
  if {$::cloud::broadcast(shown) != {}} {::cloud::broadcastShowGames {*}$::cloud::broadcast(shown)}
}

# Downloads, one after the other, as Lichess wants: months {month ...} or tournaments {id name}
proc ::cloud::broadcastMonths {} {
  set chosen [::cloud::chosenMonths]
  if {$chosen == {}} {
    bell
    return
  }
  if {[auto_execok zstd] == {}} {
    tk_messageBox -parent .cloudBroadcast -type ok -icon error -title [tr CloudBroadcast] -message [tr CloudBroadcastZstd]
    return
  }
  foreach month $chosen {
    lappend ::cloud::queue [list month $month]
  }
  set ::cloud::broadcast(skipped) 0
  ::cloud::broadcastNext
}

proc ::cloud::broadcastTours {} {
  foreach id [.cloudBroadcast.list.t selection] {
    if {[string match section:* $id]} {continue}
    lappend ::cloud::queue [list tour $id [lindex [lsearch -exact -index 0 -inline $::cloud::tours $id] 1]]
  }
  if {$::cloud::queue == {}} {
    bell
    return
  }
  set ::cloud::broadcast(skipped) 0
  ::cloud::broadcastNext
}

proc ::cloud::broadcastNext {} {
  if {$::cloud::downloadToken != {} || $::cloud::queue == {}} {return}
  if {[sc_base isReadOnly] || ![sc_base inUse]} {
    set ::cloud::queue {}
    set ::cloud::broadcast(status) [tr CloudDownloadReadOnly]
    bell
    return
  }
  lassign [lindex $::cloud::queue 0] type name title
  set ::cloud::queue [lrange $::cloud::queue 1 end]
  file mkdir $::scidDataDir
  if {$type == "month"} {
    set url https://database.lichess.org/broadcast/lichess_db_broadcast_$name.pgn.zst
    set file [file join $::scidDataDir lichess_db_broadcast_$name.pgn.zst]
  } else {
    set url https://lichess.org/api/broadcast/$name.pgn
    set file [file join $::scidDataDir lichess-broadcast-$name.pgn]
    set name $title
  }
  set ::cloud::broadcast(name) $name
  set f [open $file w]
  fconfigure $f -translation binary
  ::cloud::https
  set ::cloud::broadcast(status) "$name: [format [tr CloudDownloading] 0]"
  if {[catch {::http::geturl $url -channel $f -binary 1 -progress ::cloud::broadcastProgress \
               -command [list ::cloud::broadcastDone $f $file $type]} ::cloud::downloadToken]} {
    close $f
    set ::cloud::downloadToken {}
    set ::cloud::broadcast(status) [tr CloudNoConnection]
  }
}

proc ::cloud::broadcastProgress {token total current} {
  set ::cloud::broadcast(status) "$::cloud::broadcast(name): [format [tr CloudDownloading] [expr {$current / 1024}]]"
}

# The Event tag often holds the chapter name ("Round 4: White - Black"), and the Site tag the address of the game.
# Use the tournament name of the BroadcastName tag, and the address of the tournament, so that the
# crosstable, the searches and the tournament finder see all games of a tournament.
# Scid can not read Chess960 (and other variants), so these games are left out.
# Some games have the result "0.5-0.5", which is changed to "1/2-1/2"
proc ::cloud::broadcastEvents {file} {
  set in [open $file r]
  set out [open $file.tmp w]
  fconfigure $in -translation binary
  fconfigure $out -translation binary
  set head {}
  set skip 0
  while {[gets $in line] >= 0} {
    if {[string index $line 0] == "\["} {
      lappend head $line
      continue
    }
    if {$head != {}} {
      set skip [expr {[lsearch -regexp $head {^\[Variant "(?!Standard"|From Position")}] >= 0}]
      if {$skip} {
        incr ::cloud::broadcast(skipped)
        set head {}
        continue
      }
      set i [lsearch -exact $head {[Result "0.5-0.5"]}]
      if {$i >= 0} {lset head $i {[Result "1/2-1/2"]}}
      set name [lsearch -inline -glob $head {\[BroadcastName *}]
      set i [lsearch -glob $head {\[Event *}]
      if {$name != {} && $i >= 0} {lset head $i "\[Event [string range $name 15 end]"}
      set i [lsearch -glob $head {\[Site "https://lichess.org/broadcast/*}]
      if {$i >= 0 && [regexp {^\[Site "(https://lichess.org/broadcast/[^/"]+)} [lindex $head $i] -> site]} {
        lset head $i "\[Site \"$site\"\]"
      }
      puts $out [join $head \n]
      set head {}
    }
    if {$skip} {continue}
    regsub {(^| )0\.5-0\.5$} $line {\11/2-1/2} line
    puts $out $line
  }
  close $in
  close $out
  file rename -force $file.tmp $file
}

# Unpack a month, import, and delete the files again: the database keeps the games
proc ::cloud::broadcastDone {f file type token} {
  close $f
  set status [::http::status $token]
  set code [::http::ncode $token]
  ::http::cleanup $token
  set ::cloud::downloadToken {}
  if {$status != "ok" || $code != 200} {
    file delete $file
    set ::cloud::queue {}
    set ::cloud::broadcast(status) "$::cloud::broadcast(name): [tr CloudNoConnection]"
    return
  }
  set pgn $file
  if {$type == "month"} {
    set pgn [file rootname $file]
    if {[catch {exec zstd -d -f -q -o $pgn $file} err]} {
      set ::cloud::broadcast(status) $err
      return
    }
    file delete $file
  }
  ::cloud::broadcastEvents $pgn
  set ::cloud::broadcast(status) "$::cloud::broadcast(name): [tr CloudBroadcastImport]"
  doPgnFileImport $pgn "" 1 0
  file delete $pgn
  refreshWindows all
  if {$::cloud::queue == {}} {
    set ::cloud::broadcast(status) [tr CloudBroadcastDone]
    if {$::cloud::broadcast(skipped) > 0} {
      append ::cloud::broadcast(status) " - [format [tr CloudBroadcastSkipped] $::cloud::broadcast(skipped)]"
    }
  }
  ::cloud::broadcastNext
}

### Personal Lichess token, needed for the opening explorer

proc ::cloud::tokenDialog {parent} {
  set w .cloudToken
  if {[winfo exists $w]} {
    raiseWin $w
    return
  }
  toplevel $w
  wm withdraw $w
  wm title $w [tr CloudToken]
  set ::cloud::tokenEntry $::cloud::lichessToken
  label $w.help -text [tr CloudTokenHelp] -justify left -wraplength 400
  entry $w.e -width 40 -textvariable ::cloud::tokenEntry
  frame $w.b
  dialogbutton $w.b.create -text [tr CloudTokenCreate] \
      -command {openURL https://lichess.org/account/oauth/token/create?description=Scid+vs+PC}
  dialogbutton $w.b.ok -text OK -command ::cloud::tokenSave
  dialogbutton $w.b.cancel -textvar ::tr(Cancel) -command "destroy $w"
  pack $w.help -side top -anchor w -padx 10 -pady 5
  pack $w.e -side top -fill x -padx 10 -pady 5
  pack $w.b -side bottom -fill x
  pack $w.b.create -side left -padx 10 -pady 5
  packbuttons right $w.b.cancel $w.b.ok
  bind $w <Escape> "destroy $w"
  bind $w.e <Return> ::cloud::tokenSave
  update
  placeWinOverParent $w $parent
  wm state $w normal
  focus $w.e
}

proc ::cloud::tokenSave {} {
  set ::cloud::lichessToken [string trim $::cloud::tokenEntry]
  destroy .cloudToken
  ::cloud::refresh
}

###
### End of file: cloud.tcl
###
