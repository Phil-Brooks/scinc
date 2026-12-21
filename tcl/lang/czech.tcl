# czech.tcl: Czech menus and help for Scid.
# Contributed by Pavel Hanak and Vlastimil Babula
# Untranslated messages are marked with a "***" comment.

addLanguage C Czech 0 iso8859-2

proc setLanguage_C {} {

# File menu:
menuText C File "Soubor" 0
menuText C FileNew "Nový..." 0 {Vytvoøit novou Scid databázi}
menuText C FileOpen "Otevøít..." 0 {Otevøít existující Scid databázi}
menuText C FileClose "Zavøít" 0 {Zavøít aktivní Scid databázi}
menuText C FileFinder "Vyhledávaè" 2 {Otevøít okno vyhledávaèe souborù}
menuText C FileSavePgn "Save Pgn..." 0 {}
# ====== AI translated ======
menuText C FileOpenBaseAsTree "Otevøít databázi jako strom" 22 {Otevøít databázi a pou¾ít ji v oknì stromu}
# ====== AI translated ======
menuText C FileOpenRecentBaseAsTree "Otevøít nedávnou jako strom" 23 {Otevøít nedávnou databázi a pou¾ít ji v oknì stromu}
menuText C FileBookmarks "Zálo¾ky" 2 {Menu zálo¾ek (klávesa: Ctrl+B)}
menuText C FileBookmarksAdd "Pøidat zálo¾ku" 0 \
  {Zálo¾ka aktuální pozice a partie z databáze}
menuText C FileBookmarksFile "Zaøadit zálo¾ku" 0 \
  {Zaøadit zálo¾ku pro aktuální partii a pozici}
menuText C FileBookmarksEdit "Editovat zálo¾ky..." 0 \
  {Editovat menu zálo¾ek}
menuText C FileBookmarksList "Zobrazit slo¾ky jako jediný seznam" 0 \
  {Zobrazit slo¾ky se zálo¾kami jako jediný seznam, bez podnabídek}
menuText C FileBookmarksSub "Zobrazit slo¾ky jako podnabídky" 9 \
  {Zobrazit zálo¾kové slo¾ky jako podnabídky, ne jako jediný seznam}
menuText C FileReadOnly "Pouze pro ètení..." 0 \
  {Nastavit aktuální databázi jako jen ke ètení, a zabránit tak zmìnám}
menuText C FileSwitch "Pøepnout se do databáze" 15 \
  {Pøepnout se do jiné otevøené databáze}
menuText C FileExit "Ukonèit" 0 {Ukonèit Scid}

# Edit menu:
menuText C Edit "Editace" 0
menuText C EditAdd "Pøidat variantu" 0 {Pøidat variantu k tomuto tahu v partii}
menuText C EditPasteVar "Vlozit variace" 0
menuText C EditDelete "Vymazat variantu" 0 {Vymazat variantu k tomuto tahu}
# ====== AI translated ======
menuText C EditDeleteComment "Smazat komentáø" 7
menuText C EditFirst "Zaøadit jako první variantu" 0 \
  {Zaøadit variantu na první místo v seznamu variant}
menuText C EditMain "Pový¹it stávající variantu na hlavní" 30 \
  {Pový¹it stávající variantu na hlavní variantu}
menuText C EditTrial "Zkusit variantu" 1 \
    {Spustit/Ukonèit zku¹ební mód pro testování my¹lenky na ¹achovnici}
menuText C EditStrip "Odstranit" 0 {Odstranit komentáøe nebo varianty z této partie}
menuText C EditUndo "Vzít zpìt" 0 {Vzít zpìt poslední zmìnu v partii}
# todo
menuText C EditRedo "Redo" 0
menuText C EditStripComments "Komentáøe" 0 \
  {Odstranit v¹echny poznámky a anotace z této partie}
menuText C EditStripVars "Varianty" 0 {Odstranit v¹echny varianty z této partie}
menuText C EditStripBegin "Tahy ze zaèátku" 5 \
  {Odstranit tahy ze zaèátku partie}
menuText C EditStripEnd "Tahy do konce" 5 \
  {Odstranit tahy do konce partie}
menuText C EditReset "Vyprázdnit schránku" 11 \
  {Kompletní vyprázdnìní databáze schránka}
menuText C EditCopy "Zkopírovat tuto partii do schránky" 23 \
  {Zkopírovat tuto partií do databáze schránka}
menuText C EditPaste "Vlo¾it poslední partii ze schránky" 24 \
  {Vlo¾it aktivní partii z databáze schránka}
menuText C EditPastePGN "Paste Clipboard text as PGN game..." 10 \
  {Interpret the clipboard text as a game in PGN notation and paste it here} ;# ***
menuText C EditSetup "Nastavit výchozí pozici..." 0 \
  {Nastavit výchozí pozici pro tuto partii}
menuText C EditCopyBoard "Kopírovat pozici" 4 \
  {Kopírovat aktuální pozici ve FEN notaci do textového výbìru (do clipboardu)}
menuText C EditCopyPGN "Kopírovat PGN" 0 {} 
menuText C EditPasteBoard "Vlo¾it poèáteèní pozici" 1 \
  {Nastavit poèáteèní pozici z aktuálního textového výbìru (z clipboardu)}

# Game menu:
menuText C Game "Partie" 0
menuText C GameNew "Nová partie" 0 \
  {Nastavit novou partii, v¹echny provedené zmìny budou ztraceny}
menuText C GameFirst "Natáhnout první partii" 10 {Natáhnout první partii z filtrovaných partií}
menuText C GamePrev "Natáhnout pøedchozí partii" 13 {Natáhnout pøedchozí partii z filtrovaných partií}
menuText C GameReload "Znovunatáhnout aktuální partii" 0 \
  {Znovunata¾ení aktuální partie, v¹echny doposud provedené zmìny budou ztraceny}
menuText C GameNext "Natáhnout následující partii" 14 {Natáhnout následující partii z filtrovaných partií}
menuText C GameLast "Natáhnout poslední partii" 11 {Natáhnout poslední partii z filtrovaných partií}
menuText C GameRandom "Natáhnout partii náhodnì" 1 {Natáhnout náhodnì vybranou partii z filtru}
menuText C GameNumber "Natáhnout partii èíslo..." 19 \
  {Natáhnout partii èíslo...}
menuText C GameReplace "Ulo¾it: pøepsání partie..." 0 \
  {Ulo¾it tuto partii - pøepí¹e pùvodní verzi}
menuText C GameAdd "Ulo¾it: pøidání nové partie..." 1 \
  {Ulo¾it tuto partii jako novou partii v databázi}
menuText C GameInfo "Set Informace o hre" 0
menuText C GameBrowse "Procházet hry" 0
menuText C GameList "Seznam vsech her" 0
# ====== AI translated ======
menuText C GameDelete "Smazat partii" 0
menuText C GameDeepest "Identifikace zahájení" 0 \
  {Pøejít na koncovou pozici z ECO knihovny, která odpovídá zvolenému zahájení}
menuText C GameGotoMove "Pøejít na tah èíslo..." 10 \
  {Pøejít v aktuální partii do pozice udané èíslem tahu}
menuText C GameNovelty "Hledat novinku..." 0 \
  {Hledat první tah této partie, který doposud nebyl hrán}

# Search Menu:
menuText C Search "Hledat" 0
menuText C SearchReset "Vyèistit filtr" 0 {Vyèistit filtr - vybrány budou v¹echny partie}
menuText C SearchNegate "Negace filtru" 0 {Negace filtru -  vybrány budou pouze partie vyòaté pøedcházejícím filtrem}
menuText C SearchEnd "Presun na poslední filtr" 0
menuText C SearchCurrent "Aktuální pozice..." 0 {Hledat aktuální pozici}
menuText C SearchHeader "Hlavièka..." 0 {Hledat podle hlavièky partie (hráè, turnaj apod.)}
menuText C SearchMaterial "Materiál/Vzor..." 0 {Hledat podle materiálu nebo podle vzoru}
menuText C SearchMoves {Tahy} 0 {}
menuText C SearchUsing "Hledat pomocí souboru voleb..." 14 {Hledat s pou¾itím voleb zapsaných v souboru}
# ====== TODO To be translated ======
menuText C Cloud "Cloud" 0
# ====== TODO To be translated ======
menuText C CloudMenuDownload "Download Lichess Games..." 0 {Download the newest games of a Lichess player into the current database}
# ====== TODO To be translated ======
menuText C CloudMenuBroadcast "Lichess Broadcasts..." 8 {Download the games of tournaments that Lichess broadcasts, into the current database}
# ====== TODO To be translated ======
menuText C CloudMenuToken "Lichess Token..." 8 {Enter the personal Lichess token for the opening explorer and faster game downloads}
# ====== TODO To be translated ======
menuText C CloudMenuCacheInfo "Cache Info" 6 {How many positions are in the Cloud Database cache}
# ====== TODO To be translated ======
menuText C CloudMenuClear "Clear Cache" 0 {Delete all positions received from the servers}
# ====== TODO To be translated ======
menuText C CloudMenuHelp "Help" 0 {Help for the Cloud Database window}

# Windows menu:
menuText C Windows "Okna" 0
menuText C WindowsGameinfo "Game Info" 0 {Show/hide the game info panel}
menuText C WindowsComment "Editor komentáøù" 0 {Otevøít/zavøít editor komentáøù}
menuText C WindowsGList "Seznam partií" 2 {Otevøít/zavøít okno se seznamem partií}
menuText C WindowsPGN "Okno PGN" 5 {Otevøít/zavøít okno PGN}
menuText C WindowsCross "Turnajová tabulka" 0 {Ukázat turnajovou tabulku pro tuto partii}
menuText C WindowsPList "Vyhledávaè hráèù" 11 {Otevøít/zavøít okno vyhledávaèe hráèù}
menuText C WindowsTmt "Vyhledávaè turnajù" 11 {Otevøít/zavøít okno vyhledávaèe turnajù}
menuText C WindowsSwitcher "Výbìr databáze" 0 {Otevøít/zavøít okno pro výbìr databází}
menuText C WindowsMaint "Okno údr¾by" 6 {Otevøít/zavøít okno údr¾by}
menuText C WindowsECO "ECO prohlí¾eè" 1 {Otevøít/zavøít okno ECO prohlí¾eèe}
menuText C WindowsStats "Statistické okno" 0 {Otevøít/zavøít statistické okno filtru}
menuText C WindowsTree "Stromové okno" 4 {Otevøít/zavøít stromové okno}
menuText C WindowsTB "Okno tabulky koncovek" 13 {Otevøít/zavøít okno tabulek koncovek}
# ====== AI translated ======
menuText C WindowsBook "Okno knihy" 5 {Otevøít/zavøít okno knihy}
# ====== AI translated ======
menuText C WindowsCloud "Databáze v cloudu" 11 {Otevøít/zavøít okno databáze v cloudu (chessdb.cn)}
# ====== AI translated ======
menuText C WindowsCorrChess "Okno korespondence" 5 {Otevøít/zavøít okno korespondenèního ¹achu}

# Tools menu:
menuText C Tools "Nástroje" 3
menuText C ToolsAnalysis "Program pro analýzu..." 0 \
  {Spustit/zastavit ¹achový program pro analýzu pozice}
menuText C ToolsEmail "Email mana¾er" 1 \
  {Otevøít/zavøít okno emailového mana¾era}
menuText C ToolsFilterGraph "Graf filtru" 0 \
  {Otevøít/zavøít okno grafu filtru}
# ====== AI translated ======
menuText C ToolsAbsFilterGraph "Absolutní graf filtru" 0 {Otevøít/zavøít graf filtru s absolutními hodnotami}
menuText C ToolsOpReport "Profil zahájení" 7 \
  {Generovat profil zahájení pro aktuální pozicí}
menuText C ToolsTracker "Stopaø figur"  0 {Otevøít okno stopaøe figur}
# ====== AI translated ======
menuText C ToolsTraining "Trénink" 0 {Tréninkové nástroje (taktika, zahájení,...)}
menuText C ToolsComp "Tournament" 2 {Chess engine tournament}
# ====== AI translated ======
menuText C ToolsTacticalGame "Poèítaè - Phalanx" 10 {Hrát taktickou partii}
# ====== AI translated ======
menuText C ToolsSeriousGame "Poèítaè - motor UCI" 16 {Hrát proti motoru UCI}
# ====== AI translated ======
menuText C ToolsTrainTactics {Úloha "mat v N"} 7 {Øe¹it úlohy "mat v N tazích"}
# ====== AI translated ======
menuText C ToolsTrainOpening "Trénink zahájení" 8 {Trénink repertoáru}
# ====== AI translated ======
menuText C ToolsTrainCalvar "Propoèet variant" 0 {Cvièení podle Stojka}
# ====== AI translated ======
menuText C ToolsTrainFindBestMove "Najít nejlep¹í tah" 6 {Najít nejlep¹í tah}
# ====== AI translated ======
menuText C ToolsTrainFics "Internet (FICS)" 0 {Hrát na freechess.org}
# ====== AI translated ======
menuText C ToolsBookTuning "Ladìní knihy" 7 {Ladìní knihy zahájení}
menuText C ToolsMaint "Údr¾ba" 2 {Nástroje pro údr¾bu databáze Scidu}
menuText C ToolsMaintWin "Okno údr¾by" 0 \
  {Otevøít/zavøít okno pro údr¾bu Scid databáze}
# ====== AI translated ======
menuText C ToolsMaintExtra "Dal¹í znaèky" 0 {Dal¹í znaèky}
menuText C ToolsMaintCompact "Kompaktování databáze..." 13 \
  {Kompaktování databázových souborù, odstranìní vymazaných partií a nepou¾ívaných jmen}
menuText C ToolsMaintClass "ECO klasifikace partií..." 0 \
  {Pøepoèítání ECO kódù v¹ech partií}
menuText C ToolsMaintSort "Setøídit databázi..." 0 \
  {Setøídit v¹echny partie v databázi}
menuText C ToolsMaintDelete "Vymazání zdvojených partií..." 0 \
  {Hledat zdvojené partie a oznaèit je pro vymazání}
menuText C ToolsMaintTwin "Kontrola zdvojených partií" 0 \
  {Otevøít/aktualizovat okno pro kontrolu zdvojených partií}
menuText C ToolsMaintNameEditor "Editor jmen" 0 \
  {Otevøít/zavøít editor jmen}
menuText C ToolsMaintNamePlayer "Kontrola pravopisu hráèù..." 19 \
  {Kontrola pravopisu jmen hráèù s vyu¾itím souboru pro kontrolu pravopisu}
menuText C ToolsMaintNameEvent "Kontrola pravopisu turnajù..." 19 \
  {Kontrola pravopisu názvù turnajù s vyu¾itím souboru pro kontrolu pravopisu}
menuText C ToolsMaintNameSite "Kontrola pravopisu míst..." 19 \
  {Kontrola pravopisu míst turnajù s vyu¾itím souboru pro kontrolu pravopisu}
menuText C ToolsMaintNameRound "Kontrola pravopisu kol..." 19 \
  {Kontrola pravopisu kol s vyu¾itím souboru pro kontrolu pravopisu}
# ====== AI translated ======
menuText C ToolsMaintFixBase "Opravit databázi" 0 {Pokusit se opravit po¹kozenou databázi}
# ====== AI translated ======
menuText C ToolsConnectHardware "Elektronické ¹achovnice/hardware" 24 {Pøipojit externí hardware}
# ====== AI translated ======
menuText C ToolsConnectHardwareConfigure "Nastavit" 0 {Nastavit externí hardware a pøipojení}
# ====== AI translated ======
menuText C ToolsConnectHardwareNovagCitrineConnect "Pøipojit Novag Citrine" 9 {Pøipojit Novag Citrine ke Scid}
# ====== AI translated ======
menuText C ToolsConnectHardwareInputEngineConnect "Pøipojit Input Engine" 9 {Pøipojit Input Engine (napø. ¹achovnici DGT) ke Scid}
# ====== AI translated ======
menuText C ToolsPInfo "Informace o hráèi" 0 {Otevøít/aktualizovat okno informací o hráèi}
menuText C ToolsPlayerReport "Profil hráèe" 7 \
  {Generovat profil hráèe}
menuText C ToolsRating "Graf ratingu" 5 \
  {Zobrazit graf vývoje ratingu hráèù aktuální partie}
menuText C ToolsScore "Graf skóre" 6  {Zobrazit okno grafu skóre}
menuText C ToolsExpCurrent "Export aktuální partie" 7 \
  {Zapsat aktuální partii do textového souboru}
menuText C ToolsExpCurrentPGN "Export partie do PGN souboru..." 17 \
  {Zapsat aktuální partii do PGN souboru}
menuText C ToolsExpCurrentHTML "Export partie do HTML souboru..." 17 \
  {Zapsat aktuální partii do HTML souboru}
# ====== AI translated ======
menuText C ToolsExpCurrentHTMLJS "Exportovat partii do HTML a JavaScriptu" 28 {Zapsat aktuální partii do souboru HTML a JavaScript}
menuText C ToolsExpCurrentLaTeX "Export partie do LaTeX souboru..." 17 \
  {Zapsat aktuální partii do LaTeX souboru}
# ====== AI translated ======
menuText C ToolsExpFilter "Exportovat v¹echny partie filtru" 11 {Zapsat v¹echny partie filtru do textového souboru}
menuText C ToolsExpFilterPGN "Export filtrovaných partií do PGN souboru..." 30 \
  {Zapsat v¹echny filtrované partie do PGN souboru}
menuText C ToolsExpFilterHTML "Export filtrovaných partií do HTML souboru..." 30 \
  {Zapsat v¹echny filtrované partie do HTML souboru}
# ====== AI translated ======
menuText C ToolsExpFilterHTMLJS "Exportovat filtr do HTML a JavaScriptu" 27 {Zapsat v¹echny partie filtru do souboru HTML a JavaScript}
menuText C ToolsExpFilterLaTeX "Export filtrovaných partií do LaTeX souboru..." 30 \
  {Zapsat v¹echny filtrované partie do LaTeX souboru}
# ====== AI translated ======
menuText C ToolsExpFilterEPD "Exportovat filtr do EPD/FEN" 20 {Zapsat v¹echny partie filtru do souboru EPD}
# ====== AI translated ======
menuText C ToolsExpFilterGames "Exportovat seznam partií jako text" 30 {Vytisknout formátovaný seznam partií.}
menuText C ToolsImportOne "Import jedné PGN partie..." 7 \
  {Importovat partii z PGN zápisu}
menuText C ToolsImportFile "Import souboru PGN partií..." 10 \
  {Importovat partie z PGN souboru}
# ====== AI translated ======
menuText C ToolsStartEngine1 "Spustit motor 1" 14 {Spustit motor 1}
# ====== AI translated ======
menuText C ToolsStartEngine2 "Spustit motor 2" 14 {Spustit motor 2}
# ====== AI translated ======
menuText C ToolsScreenshot "Snímek ¹achovnice" 0 {Poøídit snímek obrazovky}
menuText C Play "Hra" 0
menuText C CorrespondenceChess "Korespondenèní ¹ach" 0 {Funkce pro korespondenèní ¹ach zalo¾ený na e-mailu a Xfcc}
menuText C CCConfigure "Konfigurovat..." 0 {Konfigurovat externí nástroje a obecná nastavení}
menuText C CCConfigRelay "Konfigurovat sledování..." 10 {Konfigurovat partie ke sledování}
menuText C CCOpenDB "Otevøít databázi..." 0 {Otevøít výchozí korespondenèní databázi}
menuText C CCRetrieve "Stáhnout partie" 0 {Stáhnout partie s pomocí externího (Xfcc-)nástroje}
menuText C CCInbox "Zpracovat pøíchozí schránku" 0 {Zpracovat v¹echny soubory v pøíchozí schránce scidu}
menuText C CCSend "Poslat tah" 0 {Poslat tah prostøednictvím e-mailu nebo externího (Xfcc-)nástroje}
menuText C CCResign "Vzdát" 0 {Vzdát (nikoliv prostøednictvím e-mailu)}
menuText C CCClaimDraw "Reklamovat remízu" 0 {Poslat tah a reklamovat remízu (nikoliv prostøednictvím e-mailu)}
menuText C CCOfferDraw "Nabídnout remízu" 0 {Odeslat tah a nabídnout remízu (nikoliv prostøednictvím e-mailu)}
menuText C CCAcceptDraw "Pøijmout remízu" 0 {Pøijmout nabídku remízy (nikoliv prostøednictvím e-mailu)}
menuText C CCNewMailGame "Nová e-mailová partie..." 0 {Zaèít novou e-mailovou partii}
menuText C CCMailMove "Mailovat tah..." 0 {Odeslat tah soupeøi prostøednictvím e-mailu}
menuText C CCGamePage "Stránka partie..." 0 {Vyvolat partii pomocí webového prohlí¾eèe}
menuText C CCEditCopy "Zkopírovat seznam partií do schránky" 0 {Zkopírovat partie jako CVS seznam do schránky}


# Options menu:
menuText C Options "Volby" 0
menuText C OptionsBoard "©achovnice" 1 {Volby zobrazení ¹achovnice}
# ====== AI translated ======
menuText C OptionsColour "Barvy" 0 {Výchozí barva textových polí}
# ====== AI translated ======
menuText C OptionsBackColour "Pozadí" 0 {Výchozí barva pozadí textových polí}
# ====== AI translated ======
menuText C OptionsBackColourGlobal "Globální" 0 {Globální barva pozadí}
# ====== AI translated ======
menuText C OptionsMainLineColour "Barva hlavní varianty" 6 {©ipky hlavní varianty}
# ====== AI translated ======
menuText C OptionsVarLineColour "Barva varianty" 6 {©ipky variant}
# ====== AI translated ======
menuText C OptionsEngineLineColour "Barva motoru" 6 {©ipky motoru}
# ====== AI translated ======
menuText C OptionsArrows "©ipky" 1 {Mo¾nosti ¹ipek}
# ====== AI translated ======
menuText C OptionsArrowsWidth "©íøka" 3 {Tlou¹»ka ¹ipek na ¹achovnici}
# ====== AI translated ======
menuText C OptionsArrowsLength "Délka" 0 {Délka ¹ipek na ¹achovnici}
# ====== AI translated ======
menuText C OptionsArrowsEngineColour "©ipky motoru" 6 {Mo¾nosti ¹ipek motoru}
# ====== AI translated ======
menuText C OptionsArrowsEngineFixed "Normální barva" 0 {Nejlep¹í ¹ipka v barvì motoru, ostatní ¹edé}
# ====== AI translated ======
menuText C OptionsArrowsEngineRelative "Semafor (relativní)" 9 {Barvit ¹ipky podle ztráty hodnocení proti nejlep¹í variantì: zelená, ¾lutá, oran¾ová, èervená}
# ====== AI translated ======
menuText C OptionsArrowsEngineAbsolute "Semafor (absolutní)" 9 {Barvit ¹ipky podle absolutního hodnocení, jako barevný pruh MultiPV}
# ====== AI translated ======
menuText C OptionsArrowsEngineChange "Zmìnit barvu..." 7 {Vybrat barvu ¹ipek motoru}
# ====== AI translated ======
menuText C OptionsArrowsEngineLabelsOff "Popisky: ¾ádné" 10 {Bez èísel na ¹ipkách motoru}
# ====== AI translated ======
menuText C OptionsArrowsEngineLabelsPV "Popisky: poøadí" 9 {Zobrazit poøadí MultiPV na ka¾dé ¹ipce}
# ====== AI translated ======
menuText C OptionsArrowsEngineLabelsDiff "Popisky: rozdíl" 9 {Zobrazit rozdíl hodnocení proti nejlep¹í variantì na ka¾dé ¹ipce}
# ====== AI translated ======
menuText C OptionsArrowsEngineLabelsScore "Popisky: hodnocení" 9 {Zobrazit hodnocení motoru v desetinách pì¹ce na ka¾dé ¹ipce}
# ====== AI translated ======
menuText C OptionsArrowsEngineThick "Silnìj¹í ¹ipky pro lep¹í varianty" 0 {Kreslit lep¹í varianty silnìj¹ími ¹ipkami}
# ====== TODO To be translated ======
# ====== AI translated ======
menuText C OptionsRowColour "Øádky" 2 {Výchozí barva øádkù stromu/knihy}
# ====== AI translated ======
menuText C OptionsHighlightColour "Zvýraznìní" 0 {Výchozí barva zvýraznìní textu}
# ====== AI translated ======
menuText C OptionsSwitcherColour "Pøepínaè databází" 0 {Výchozí barva pøepínaèe databází}
# ====== AI translated ======
menuText C OptionsProgressColour "Ukazatel prùbìhu" 9 {Výchozí barva ukazatele prùbìhu}
# ====== AI translated ======
menuText C OptionsScoreColour "Barva grafu hodnocení" 12
# ====== AI translated ======
menuText C OptionsScoreBarColour "Aktuální tah v grafu" 0
menuText C OptionsNames "Jména mých hráèù..." 0 {Editovat jména mých hráèù}
menuText C OptionsExport "Volby exportu" 7 {Zmìnit volby pro textový export}
menuText C OptionsFonts "Fonty" 2 {Zmìnit fonty}
menuText C OptionsFontsRegular "Základní" 0 {Zmìnit základní font}
menuText C OptionsFontsMenu "Menu" 1 {Zmìnit font pro menu}
menuText C OptionsFontsSmall "Malé" 0 {Zmìnit malý font}
menuText C OptionsFontsFixed "Fixní" 0 {Zmìnit font fixní ¹íøky}
# ====== AI translated ======
menuText C OptionsEvalbar "Pruh hodnocení" 5 {Mo¾nosti pruhu hodnocení}
menuText C OptionsGInfo "Informace o partii" 0 {Volby pro informace o partii}
menuText C OptionsFics "FICS" 0
menuText C OptionsFicsAuto "Autopromote královna" 0
# ====== AI translated ======
menuText C OptionsFicsClk "Ukládat èasy hodin" 9
# ====== AI translated ======
menuText C OptionsFicsColour "Barva textu" 6
# ====== AI translated ======
menuText C OptionsFicsSize "Velikost ¹achovnice" 0
# ====== AI translated ======
menuText C OptionsFicsButtons "U¾ivatelská tlaèítka" 0
# ====== AI translated ======
menuText C OptionsFicsCommands "Úvodní pøíkazy" 7
# ====== AI translated ======
menuText C OptionsFicsNoRes "Bez výsledkù" 0
# ====== AI translated ======
menuText C OptionsFicsNoReq "Bez ¾ádostí" 4
# ====== AI translated ======
menuText C OptionsFicsPremove "Povolit pøedtah" 8
# ====== AI translated ======
menuText C OptionsEvalMain "Hlavní ¹achovnice" 0
# ====== AI translated ======
menuText C OptionsEvalBrowser "Prohlí¾eèe partií" 0
# ====== AI translated ======
menuText C OptionsEvalFics "©achovnice FICS" 11
# ====== AI translated ======
menuText C OptionsEvalTime "Èas hodnocení" 0 {Èas rychlé analýzy}
# ====== AI translated ======
menuText C OptionsEvalScale "Mìøítko" 5 {Mìøítko pruhu hodnocení}
# ====== AI translated ======
menuText C OptionsEvalTicks "Zobrazit dílky" 9
# ====== AI translated ======
menuText C OptionsEvalLog "Logaritmické hodnocení" 0
menuText C OptionsLanguage "Jazyk" 0 {Vybrat jazyk menu}
# ====== AI translated ======
menuText C OptionsMovesTranslatePieces "Pøekládat kameny" 0 {Pøekládat první písmeno kamenù}
# ====== AI translated ======
menuText C OptionsMovesHighlightLastMove "Zvýraznit poslední tah" 10 {Zvýraznit poslední tah}
# ====== AI translated ======
menuText C OptionsMovesHighlightLastMoveDisplay "Zobrazit" 0 {Zobrazit zvýraznìní posledního tahu}
# ====== AI translated ======
menuText C OptionsMovesHighlightLastMoveWidth "Tlou¹»ka" 0 {Tlou¹»ka èáry}
# ====== AI translated ======
menuText C OptionsMovesHighlightLastMoveColor "Vybrat barvu" 7 {Barva èáry}
# ====== AI translated ======
menuText C OptionsMovesColorSelected "Barva vybraného pole" 16 {Barva tahu}
menuText C OptionsMoves "Tahy" 0 {Volby pro zadávání tahù}
menuText C OptionsMovesAsk "Ptát se pøed nahrazením tahù" 0 \
  {Ptát se v¾dy pøed pøepsáním existujícího tahu}
menuText C OptionsMovesAnimate "Èas animace" 4 \
  {Nastavit èas pou¾itý na animaci tahù}
menuText C OptionsMovesDelay "Prodleva pøi automatickém pøehrávání..." 1 \
  {Nastavit èasovou prodlevu pøi automatickém pøehrávání}
menuText C OptionsMovesCoord "Souøadnicové zadávání tahù" 0 \
  {Povolit zadávání tahù pomocí souøadnic (napø. "g1f3")}
# ====== AI translated ======
menuText C OptionsMovesSuggest "Zobrazit navrhované tahy" 9 {Zapnout/vypnout návrh tahu}
# ====== AI translated ======
menuText C OptionsShowVarPopup "Zobrazit okno variant" 14 {Zapnout/vypnout okno výbìru variant}
# ====== AI translated ======
menuText C OptionsMovesSpace "Mezery za èíslem tahu" 0 {Pøidávat mezery za èíslo tahu}
menuText C OptionsMovesKey "Klávesnicové doplòování" 13 \
  {Zapnout/vypnout automatické doplòování tahù zadávaných klávesnicí}
menuText C OptionsMovesShowVarArrows "Zobrazit ¹ipky pro varianty" 0 {Zapnout/vypnout zobrazování ¹ipek ukazujících tahy variant}
menuText C OptionsNumbers "Formát èísel" 0 {Zvolit formát èísel}
menuText C OptionsStartup "Pøi spu¹tìní" 4 {Zvolit okna, která se otevøou pøi spu¹tìní}
menuText C OptionsTheme "Téma" 0 {Zmìnit vzhled u¾ivatelského rozhraní}
menuText C OptionsWindows "Okna" 0 {Volby oken}
menuText C OptionsWindowsIconify "Automatická minimalizace" 12 \
   {Minimalizovat v¹echna okna pøi minimalizování hlavního okna}
menuText C OptionsWindowsRaise "Automaticky do popøedí" 15 \
  {Dát do popøedí jistá okna, jsou-li zakrytá}
menuText C OptionsSounds "Sounds..." 2 {Configure move announcement sounds} ;# ***
menuText C OptionsWindowsDock "Zaparkovat okna" 0 {Zaparkovat okna}
menuText C OptionsWindowsSaveLayout "Ulo¾it rozlo¾ení" 0 {Ulo¾it rozlo¾ení}
menuText C OptionsWindowsRestoreLayout "Obnovit rozlo¾ení" 0 {Obnovit rozlo¾ení}
menuText C OptionsWindowsShowGameInfo "Ukázat informace o partii" 0 {Ukázat informace o partii}
menuText C OptionsWindowsAutoLoadLayout "Automaticky natáhnout první rozlo¾ení" 0 {Automaticky na zaèátku natáhnout první rozlo¾ení}
# todo
menuText C OptionsWindowsAutoResize "Auto resize board" 0 {}
# ====== AI translated ======
menuText C OptionsWindowsFullScreen "Na celou obrazovku" 3 {Pøepnout re¾im celé obrazovky}
menuText C OptionsToolbar "Nástrojová li¹ta..." 11 \
  {Konfigurovat nástrojovou li¹tu hlavního okna}
menuText C OptionsECO "Natáhnout ECO soubor..." 10 {Natáhnout soubor s klasifikací ECO}
menuText C OptionsSpell "Natáhnout soubor pro kontrolu pravopisu..." 21 \
  {Natáhnout soubor Scidu pro kontrolu pravopisu}
menuText C OptionsTable "Adresáø pro tabulky koncovek..." 14 \
  {Vybrat soubor s tabulkami koncovek; v¹echny tabulky koncovek v jeho adresáøi budou pou¾ity}
menuText C OptionsRecent "Nedávné soubory..." 0 \
  {Zmìnit poèet nedávných souborù zobrazovaných v menu Soubor}
# ====== AI translated ======
menuText C OptionsBooksDir "Slo¾ka knih" 7 {Nastavit slo¾ku knih zahájení}
# ====== AI translated ======
menuText C OptionsTacticsBasesDir "Slo¾ka databází" 7 {Nastavit slo¾ku taktických (tréninkových) databází}
# ====== AI translated ======
menuText C OptionsInformant "Nastavit hodnoty Informátoru" 17
menuText C OptionsSave "Ulo¾it volby" 0 \
  "Ulo¾it v¹echny nastavitelné volby do souboru $::optionsFile"
# ====== AI translated ======
menuText C OptionsSaveBases "Ulo¾it databáze jako výchozí" 21
menuText C OptionsAutoSave "Automaticky ukládat volby pøi ukonèení" 20 \
  {Automaticky ukládat v¹echny volby pøi ukonèení Scidu}

# Help menu:
menuText C Help "Nápovìda" 0
menuText C HelpContents "Obsah" 0 {Zobrazit stránku nápovìdy s obsahem}
menuText C HelpIndex "Index" 0 {Zobrazit stránku nápovìdy s indexem}
menuText C HelpGuide "Rychlý prùvodce" 7 {Zobrazit stránku nápovìdy s rychlým prùvodcem}
menuText C HelpHints "Rady" 0 {Zobrazit stránku nápovìdy s radami}
menuText C HelpContact "Kontakt" 0 {Zobrazit stránku nápovìdy s kontaktními informacemi}
menuText C HelpTip "Tip dne" 4 {Zobrazit u¾iteèný tip Scidu}
menuText C HelpStartup "Startovací okno" 0 {Zobrazit startovací okno}
menuText C HelpAbout "O aplikaci Scid" 2 {Informace o aplikaci Scid}

# Game info box popup menu:
menuText C GInfoHideNext "Skrýt následující tah" 0
# ====== AI translated ======
menuText C GInfoShow "Na tahu" 0
# ====== AI translated ======
menuText C GInfoCoords "Souøadnice zap/vyp" 0
menuText C GInfoMaterial "Ukázat hodnoty materiálu" 15
menuText C GInfoFEN "Ukázat FEN" 7
menuText C GInfoMarks "Zobrazovat barevná pole a ¹ipky" 11
menuText C GInfoWrap "Zalamovat dlouhé øádky" 0
menuText C GInfoFullComment "Zobrazit úplný komentáø" 15
menuText C GInfoPhotos "Zobrazit fotky" 10
menuText C GInfoTBNothing "Tabulky koncovek: nic" 19
menuText C GInfoTBResult "Tabulky koncovek: jen výsledek" 23
menuText C GInfoTBAll "Tabulky koncovek: výsledek a nejlep¹í tahy" 39
menuText C GInfoDelete "Vymazat/Nemazat tuto partii" 0
menuText C GInfoMark "Oznaèit/Odznaèit tuto partii" 0
# ====== AI translated ======
menuText C GInfoMenuBar "Li¹ta nabídek" 6
# ====== AI translated ======
menuText C GInfoToolBar "Li¹ta nástrojù" 6
# ====== AI translated ======
menuText C GInfoButtonBar "Li¹ta tlaèítek" 6
# ====== AI translated ======
menuText C GInfoStatusBar "Stavový øádek" 8
# ====== AI translated ======
menuText C GInfoEvalBar "Pruh hodnocení" 5
# ====== AI translated ======
translate C FlipBoard {Otoèit ¹achovnici}
# ====== AI translated ======
translate C RaiseWindows {Pøenést okna do popøedí}
# ====== AI translated ======
translate C AutoPlay {Automatické pøehrávání}
# ====== AI translated ======
translate C TrialMode {Zku¹ební re¾im}
# ====== AI translated ======
translate C KeepOpen {Ponechat otevøené po spu¹tìní}
# ====== AI translated ======
translate C BigIcons {Velké ikony}

# General buttons:
# ====== AI translated ======
translate C Apply {Pou¾ít}
translate C Back {Zpìt}
translate C Browse {Prohlí¾et}
translate C Cancel {Zru¹it}
# ====== AI translated ======
translate C Continue {Pokraèovat}
translate C Clear {Vyèistit}
translate C Close {Zavøít}
translate C Contents {Obsah}
translate C Defaults {Pøedvolené}
translate C Delete {Vymazat}
translate C Graph {Graf}
translate C Help {Nápovìda}
translate C Import {Import}
translate C Index {Index}
translate C LoadGame {Natáhnout partii}
translate C BrowseGame {Prohlédnout partii}
translate C MergeGame {Pøipojit partii}
# ====== AI translated ======
translate C MergeGames {Slouèit partie}
translate C Preview {Náhled}
translate C Revert {Vrátit se}
translate C Save {Ulo¾it}
# ====== AI translated ======
translate C DontSave {Neukládat}
translate C Search {Hledat}
translate C Stop {Stop}
translate C Store {Uschovat}
translate C Update {Aktualizovat}
translate C ChangeOrient {Zmìnit orientaci okna}
translate C ShowIcons {Show Icons} ;# ***
# ====== AI translated ======
translate C ConfirmCopy {Potvrdit kopírování}
translate C None {Nic}
translate C First {První}
translate C Current {Aktuální}
translate C Last {Poslední}
# ====== AI translated ======
translate C Font {Písmo}
# ====== AI translated ======
translate C Change {Zmìnit}
# ====== AI translated ======
translate C Random {Náhodnì}

# General messages:
translate C game {partie}
translate C games {partie}
translate C move {tah}
translate C moves {tahy}
translate C all {v¹e}
translate C Yes {Ano}
translate C No {Ne}
translate C Both {Oba}
translate C King {Král}
translate C Queen {Dáma}
translate C Rook {Vì¾}
translate C Bishop {Støelec}
translate C Knight {Jezdec}
translate C Pawn {Pì¹ec}
translate C White {Bílý}
translate C Black {Èerný}
translate C Player {Hráè}
translate C Rating {Rating}
translate C RatingDiff {Rozdíl v ratingu (Bílý - Èerný)}
translate C AverageRating {Prùmìrný rating}
translate C Event {Turnaj}
translate C Site {Místo}
translate C Country {Zemì}
translate C IgnoreColors {Ignorovat barvy}
# ====== AI translated ======
translate C MatchEnd {Jen koncová pozice}
translate C Date {Datum}
translate C EventDate {Datum turnaje}
translate C Decade {Dekáda}
translate C Year {Rok}
translate C Month {Mìsíc}
translate C Months {Leden Únor Bøezen Duben Kvìten Èerven Èervenec Srpen Záøí Øíjen Listopad Prosinec}
translate C Days {Ned Pon Úte Stø Ètv Pát Sob}
translate C YearToToday {Rok zpìt}
translate C Result {Výsledek}
translate C Round {Kolo}
translate C Length {Délka}
translate C ECOCode {ECO kód}
translate C ECO {ECO}
translate C Deleted {Vymazán(a)}
translate C SearchResults {Hledat výsledky}
translate C OpeningTheDatabase {Databáze zahájení}
translate C Database {Databáze}
translate C Filter {Filtr}
# ====== AI translated ======
translate C Reset {Obnovit}
translate C IgnoreCase {Ignorovat Pouzdro}
translate C noGames {¾ádné partie}
translate C allGames {v¹echny partie}
translate C empty {prázdná}
translate C clipbase {schránka}
translate C score {skóre}
translate C Start {Poèáteèní}
translate C StartPos {Poèáteèní pozice}
translate C Total {Celkem}
translate C readonly {read-only} ;# ***
# ====== AI translated ======
translate C altered {zmìnìno}
# ====== AI translated ======
translate C tagsDescript {Dal¹í znaèky (napø.: Annotator "Anand")}
# ====== AI translated ======
translate C prevTags {Pou¾ít pøedchozí}
# ====== AI translated ======
translate C value {Hodnota}

# Standard error messages:
translate C ErrNotOpen {To není otevøená databáze.}
translate C ErrReadOnly {Tato databáze je jen ke ètení; nemù¾e být zmìnìna.}
translate C ErrSearchInterrupted {Hledání bylo pøeru¹eno; výsledky nejsou kompletní.}

# Game information:
translate C twin {zdvojená}
translate C deleted {vymazaná}
translate C comment {komentáø}
translate C hidden {skrytá}
translate C LastMove {Poslední tah}
translate C NextMove {Následující tah}
translate C GameStart {Zaèátek partie}
translate C LineStart {Zaèátek série tahù}
translate C GameEnd {Konec partie}
translate C LineEnd {Konec série tahù}

# Player information:
translate C PInfoAll {v¹ech partií}
translate C PInfoFilter {filtrovaných partií}
translate C PInfoAgainst {Výsledky proti}
translate C PInfoMostWhite {Nejèastìj¹í zahájení za bílé}
translate C PInfoMostBlack {Nejèastìj¹í zahájení za èerné}
translate C PInfoRating {Historie ratingu}
translate C PInfoBio {Biografie}
translate C PInfoEditRatings {Editovat ratingy}
# ====== AI translated ======
translate C PinfoEditName {Upravit jméno}
# ====== AI translated ======
translate C PinfoLookupName {Vyhledat jméno}

# Tablebase information:
translate C Draw {Remíza}
translate C stalemate {pat}
# ====== AI translated ======
translate C checkmate {mat}
translate C withAllMoves {se v¹emi tahy}
translate C withAllButOneMove {se v¹emi tahy kromì posledního}
translate C with {s}
translate C only {jen}
translate C lose {prohrát}
translate C loses {prohrává}
translate C allOthersLose {v¹echny ostatní prohrávají}
translate C matesIn {matuje bìhem}
translate C longest {nejdel¹í}
translate C WinningMoves {vyhrávající tahy}
translate C DrawingMoves {remizující tahy}
translate C LosingMoves {prohrávající tahy}
translate C UnknownMoves {tahy s neznámým výsledkem}

# Tip of the day:
translate C Tip {Tip}
translate C TipAtStartup {Tip pøi spu¹tìní}

# Tree window menus:
menuText C TreeFile "Soubor" 0
menuText C TreeFileFillWithBase "Naplnit cache z databáze" 0 {Naplnit cachovací soubor v¹emi partiemi z aktuální databáze}
menuText C TreeFileFillWithGame "Naplnit cache partií" 0 {Naplnit cachovací soubor aktuální partií z aktuální databáze}
menuText C TreeFileCacheInfo "Informace o cache" 0 {Získat informaci o vyu¾ití cache}
menuText C TreeFileSave "Ulo¾it cache soubor" 0 \
  {Ulo¾it stromový cache (.stc) soubor}
menuText C TreeFileFill "Naplnit cache soubor" 0 \
  {Naplnit cache soubor nejbì¾nìj¹ími pozicemi zahájení}
menuText C TreeFileBest "Seznam nejlep¹ích partií" 0 {Zobrazit seznam nejlep¹ích partií  stromu}
menuText C TreeFileGraph "Okno grafu" 0 {Zobrazit graf pro tuto vìtev stromu}
menuText C TreeFileCopy "Kopírovat text stromu do clipboardu" 0 \
  {Kopírovat stromové statistiky do textového výbìru}
menuText C TreeFileClose "Zavøít stromové okno" 0 {Zavøít stromové okno}
menuText C TreeMask "Maska" 0
menuText C TreeMaskNew "New" 0 {Nová maska}
menuText C TreeMaskOpen "Open" 0 {Otevøít masku}
menuText C TreeMaskOpenRecent "Open recent" 0 {Otevøít nedávnou masku}
menuText C TreeMaskSave "Save" 0 {Ulo¾it masku}
menuText C TreeMaskClose "Close" 0 {Uzavøit masku}
# ====== AI translated ======
menuText C TreeMaskFillWithLine "Vyplnit linií" 0 {Vyplnit masku v¹emi pøedchozími tahy}
menuText C TreeMaskFillWithGame "Naplnit partií" 0 {Naplnit masku partií}
menuText C TreeMaskFillWithBase "Naplnit databází" 0 {Naplnit masku v¹emi partiemi z databáze}
menuText C TreeMaskInfo "Info" 0 {Ukázat statistiku aktuální masky}
menuText C TreeMaskDisplay "Display mask map" 0 {Ukázat data masky ve formì stromu}
menuText C TreeMaskSearch "Search" 0 {Hledat v aktuální masce}
menuText C TreeSort "Øadit" 2
menuText C TreeSortAlpha "Abecednì" 0
menuText C TreeSortECO "ECO kód" 0
menuText C TreeSortFreq "Frekvence" 0
menuText C TreeSortScore "Skóre" 0
menuText C TreeOpt "Volby" 0
menuText C TreeOptSlowmode "pomalý re¾im" 0 {Pomalý re¾im aktualizace (vysoká pøesnost)}
menuText C TreeOptFastmode "Rychlý re¾im" 0 {Rychlý re¾im aktualizace (beze zmìny poøadí tahù)}
menuText C TreeOptFastAndSlowmode "Rychlý a pomalý re¾im" 0 {Rychlý re¾im a potom pomalý re¾im aktualizace}
# ====== AI translated ======
menuText C TreeOptMultiCore "Pou¾ít více jader" 12 {Poèítat strom na více jádrech procesoru}
menuText C TreeOptStartStop "Automatické aktualizace" 0 {Pøepnout automatické aktualizace stromového okna}
menuText C TreeOptLock "Zamknout" 0 {Zamknout/Odemknout strom k aktuální databázi}
menuText C TreeOptTraining "Trénink" 0 {Zapnout/Vypnout stromový tréninkový mód}
# ====== AI translated ======
menuText C TreeOptShort "Krátké zobrazení" 0 {Nezobrazovat Elo}
menuText C TreeOptAutosave "Automatické ukládání cache souboru" 0 \
  {Automatické ukládání cache souboru pøi uzavøení stromového okna}
# ====== AI translated ======
menuText C TreeOptAutomask "Automaticky naèíst masku" 0 {Naèíst poslední masku pøi otevøeném stromu.}
menuText C TreeOptCacheSize "Velikost cache" 0 {Nastavit velikost cache}
# ====== AI translated ======
menuText C TreeOptShowBar "Zobrazit ukazatel prùbìhu" 18 {Zobrazit ukazatel prùbìhu stromu.}
# ====== AI translated ======
menuText C TreeOptShowFrame "Zobrazit li¹tu tlaèítek" 15 {Zobrazit li¹tu tlaèítek stromu.}
# ====== AI translated ======
menuText C TreeOptSmallFont "Vlastní písmo" 8 {Pou¾ít font_Small pro seznam partií.}
# ====== AI translated ======
menuText C TreeOptSortBest "Seøadit nejlep¹í partie" 0 {Seøadit nejlep¹í partie podle Elo.}
menuText C TreeHelp "Nápovìda" 0
menuText C TreeHelpTree "Nápovìda - Strom" 11
menuText C TreeHelpIndex "Index nápovìdy" 0

translate C Training {Trénink}
translate C LockTree {Zamknout}
translate C TreeLocked {Zamknuto}
translate C TreeBest {Nejlep¹í}
translate C TreeBestGames {Nejlep¹í partie stromu}
# ====== AI translated ======
translate C TreeAdjust {Upravit filtr}
# Note: the next message is the tree window title row. After editing it,
# check the tree window to make sure it lines up with the actual columns.
translate C TreeTitleRow {    Tah       Frekvence    Skóre Remíz PrElo Perf PrRok ECO}
translate C TreeTitleRowShort {    Tah       Frekvence    Skóre Remíz}
translate C TreeTotal: {CELKEM:}
translate C DoYouWantToSaveFirst {Chcete nejprve ulo¾it}
translate C AddToMask {Pøidat do masky}
translate C RemoveFromMask {Odstranit z masky}
translate C AddThisMoveToMask {Pøidat tento tah do masky}
translate C SearchMask {Hledat v masce}
translate C DisplayMask {Zobrazit masku}
# ====== AI translated ======
translate C MaskShowMarkers {Zobrazit znaèky}
# ====== AI translated ======
translate C MaskShowToolTips {Zobrazit tipy}
translate C Nag {Nag kód}
translate C Marker {Znaèka}
translate C Include {Zahrnout}
translate C Exclude {Vylouèit}
translate C MainLine {Hlavní varianta}
translate C Bookmark {Zálo¾ka}
translate C NewLine {Nová varianta}
translate C ToBeVerified {K provìøení}
translate C ToTrain {Trénovat}
translate C Dubious {Pochybné}
translate C ToRemove {Odstranit}
translate C NoMarker {®ádná znaèka}
translate C ColorMarker {Barva}
translate C WhiteMark {Bílá}
translate C GreenMark {Zelená}
translate C YellowMark {®lutá}
translate C BlueMark {Modrá}
translate C RedMark {Èervená}
translate C CommentMove {Okomentovat tah}
translate C CommentPosition {Okomentovat pozici}
translate C AddMoveToMaskFirst {Nejprve pøidejte tah do masky}
translate C OpenAMaskFileFirst {Nejprve otevøete soubor masky}
# ====== AI translated ======
translate C positions {pozic}
translate C Moves {Tahy}

# Finder window:
menuText C FinderFile "Soubor" 0
menuText C FinderFileSubdirs "Hledat v podadresáøích" 0
menuText C FinderFileClose "Zavøít vyhledávaè souborù" 0
menuText C FinderSort "Øadit" 2
menuText C FinderSortType "Typ" 0
menuText C FinderSortSize "Velikost" 0
menuText C FinderSortMod "Zmìnìno" 0
menuText C FinderSortName "Jméno" 0
menuText C FinderSortPath "Cesta" 0
menuText C FinderTypes "Typy" 0
menuText C FinderTypesScid "Databáze Scidu" 0
menuText C FinderTypesOld "Databáze Scidu starého formátu" 15
menuText C FinderTypesPGN "PGN soubory" 0
menuText C FinderTypesEPD "EPD soubory" 0
menuText C FinderHelp "Nápovìda" 0
menuText C FinderHelpFinder "Nápovìda - Vyhledávaè souborù" 11
menuText C FinderHelpIndex "Index nápovìdy" 0
translate C FileFinder {Vyhledávaè souborù}
translate C FinderDir {Adresáø}
translate C FinderDirs {Adresáøe}
translate C FinderFiles {Soubory}
translate C FinderUpDir {nahoru}
# ====== AI translated ======
translate C FinderCtxOpen {Otevøít}
# ====== AI translated ======
translate C FinderCtxBackup {Záloha}
# ====== AI translated ======
translate C FinderCtxCopy {Kopírovat}
# ====== AI translated ======
translate C FinderCtxMove {Pøesunout}
# ====== AI translated ======
translate C FinderCtxDelete {Smazat}
# ====== AI translated ======
translate C FinderCtxRename {Pøejmenovat}
# ====== AI translated ======
translate C FinderDirOpen {Otevøít slo¾ku}

# Player finder:
menuText C PListFile "Soubor" 0
menuText C PListFileUpdate "Aktualizovat" 0
menuText C PListFileClose "Zavøít vyhledávaè hráèù" 0
menuText C PListSort "Øadit" 2
menuText C PListSortName "Jméno" 0
menuText C PListSortElo "ELO" 0
menuText C PListSortGames "Partie" 0
menuText C PListSortOldest "Nejstar¹í" 3
menuText C PListSortNewest "Nejnovìj¹í" 3
# ====== AI translated ======
menuText C PListSortCountry "Zemì" 0

# Tournament finder:
menuText C TmtFile "Soubor" 0
menuText C TmtFileUpdate "Aktualizovat" 0
menuText C TmtFileClose "Zavøít vyhledávaè souborù" 0
menuText C TmtSort "Øadit" 2
menuText C TmtSortDate "Datum" 0
menuText C TmtSortPlayers "Hráèi" 0
menuText C TmtSortGames "Partie" 0
menuText C TmtSortElo "ELO" 0
menuText C TmtSortSite "Místo" 0
menuText C TmtSortEvent "Turnaj" 0
menuText C TmtSortWinner "Vítìz" 0
translate C TmtLimit "Limit seznamu"
translate C TmtMeanElo "Prùmìrné ELO"
translate C TmtNone "®ádné odpovídající turnaje nebyly nalezeny."

# Graph windows:
menuText C GraphFile "Soubor" 0
menuText C GraphFileColor "Ulo¾it jako barevný Postscript..." 12
menuText C GraphFileGrey "Ulo¾it jako èernobílý Postscript..." 13
# ====== AI translated ======
menuText C GraphFilePreview "Pøidat hodnocení z náhledu do partie" 0
menuText C GraphFileClose "Zavøít okno" 0
menuText C GraphOptions "Volby" 0
menuText C GraphOptionsWhite "Bílý" 0
menuText C GraphOptionsBlack "Èerný" 1
# ====== AI translated ======
menuText C GraphOptionsDots "Zobrazit body" 9
# ====== AI translated ======
menuText C GraphOptionsSpelling "Rating ze souboru pravopisu" 0
# ====== AI translated ======
menuText C GraphOptionsBar "Zvýraznit aktuální tah" 0
# ====== AI translated ======
menuText C GraphOptionsLine "Ohodnotit aktuální tah" 0
menuText C GraphOptionsBoth "Oba" 0
menuText C GraphOptionsPInfo "Informace o hráèi" 0
translate C GraphFilterTitle "Graf filtru: èetnost na 1000 partií"
# ====== AI translated ======
translate C GraphAbsFilterTitle "Èetnost partií"
# ====== AI translated ======
translate C ConfigureFilter "Nastavit osu X"
# ====== AI translated ======
translate C FilterEstimate "Odhad"
# ====== AI translated ======
translate C TitleFilterGraph "Scid: graf filtru"

# Analysis window:
translate C AddVariation {Pøidat variantu}
# ====== AI translated ======
translate C AddAllVariations {Pøidat v¹echny varianty}
translate C AddMove {Pøidat tah}
translate C Annotate {Anotace}
# ====== AI translated ======
translate C ShowAnalysisBoard {Zobrazit analytickou ¹achovnici}
# ====== AI translated ======
translate C ShowInfo {Zobrazit informace motoru}
# ====== AI translated ======
translate C FinishGame {Dohrát partii}
# ====== AI translated ======
translate C StopEngine {Zastavit motor}
# ====== AI translated ======
translate C StartEngine {Spustit motor}
# ====== AI translated ======
translate C ExcludeMove {Vylouèit tah}
# ====== AI translated ======
translate C LockEngine {Uzamknout motor na aktuální pozici}
translate C AnalysisCommand {Program pro analýzu}
translate C PreviousChoices {Pøedchozí vybrané programy}
translate C AnnotateTime {Nastavit èas mezi tahy v sekundách}
translate C AnnotateWhich {Pøidat varianty}
translate C AnnotateAll {Pro tahy obou stran}
# ====== AI translated ======
translate C AnnotateAllMoves {V¹echny tahy}
translate C AnnotateWhite {Pouze pro tahy bílého}
translate C AnnotateBlack {Pouze pro tahy èerného}
translate C AnnotateNotBest {Pokud tah v partii není nejlep¹ím tahem}
# ====== AI translated ======
translate C AnnotateBlundersOnly {Kdy¾ je tah hrubou chybou}
# ====== AI translated ======
translate C BlundersNotBest {Hrubé chyby/ne nejlep¹í}
# ====== AI translated ======
translate C AnnotateTitle {Nastavit komentování}
# ====== AI translated ======
translate C AnnotateMissedMates {Pøehlédnuté/krat¹í maty}
# ====== AI translated ======
translate C AnnotateEnd {Na konci partie}
# ====== AI translated ======
translate C BlundersThreshold {Práh}
# ====== AI translated ======
translate C ScoreFormat {Formát hodnocení}
# ====== AI translated ======
translate C CutOff {Oøíznout}
translate C LowPriority {Nízká CPU priorita}
# ====== AI translated ======
translate C LogEngines {Velikost protokolu}
# ====== AI translated ======
translate C LogName {Pøidat jméno}
# ====== AI translated ======
translate C MaxPly {Max. pùltahù}
# ====== AI translated ======
translate C ClickHereToSeeMoves {Kliknìte sem pro zobrazení tahù}
# ====== AI translated ======
translate C ConfigureInformant {Nastavit Informátor}
# ====== AI translated ======
translate C Informant!? {Zajímavý tah}
# ====== AI translated ======
translate C Informant? {Slabý tah}
# ====== AI translated ======
translate C Informant?? {Hrubá chyba}
# ====== AI translated ======
translate C Informant?! {Pochybný tah}
# ====== AI translated ======
translate C Informant+= {Bílý má mírnou výhodu}
# ====== AI translated ======
translate C Informant+/- {Bílý má støední výhodu}
# ====== AI translated ======
translate C Informant+- {Bílý má rozhodující výhodu}
# ====== AI translated ======
translate C Informant++- {Partie je pova¾ována za vyhranou}
# ====== AI translated ======
translate C Book {Kniha}
# ====== AI translated ======
translate C OtherBook {Jiné tahy}
# ====== AI translated ======
translate C Alphabetical {Abecednì}
# ====== AI translated ======
translate C TwoBooks {Dvì knihy}

# Analysis Engine open dialog:
translate C EngineList {Seznam programù pro analýzu}
# ====== AI translated ======
translate C EngineKey {Klávesa}
# ====== AI translated ======
translate C EngineType {Typ}
translate C EngineName {Jméno}
translate C EngineCmd {Pøíkaz}
translate C EngineArgs {Parametry}
translate C EngineDir {Adresáø}
translate C EngineElo {ELO}
translate C EngineTime {Datum}
translate C EngineNew {Nový}
translate C EngineEdit {Editace}
translate C EngineRequired {Tuènì vyznaèené polo¾ky jsou povinné; ostatní jsou volitelné}

# Stats window menus:
menuText C StatsFile "Soubor" 0
menuText C StatsFilePrint "Vytisknout do souboru..." 0
menuText C StatsFileClose "Zavøít okno" 0
menuText C StatsOpt "Volby" 0

# PGN window menus:
menuText C PgnFile "Soubor" 0
menuText C PgnFileCopy "Kopírovat partii do clipboardu" 0
menuText C PgnFilePrint "Vytisknout do souboru..." 0
menuText C PgnFileClose "Zavøít okno PGN" 0
menuText C PgnOpt "Zobrazit" 0
menuText C PgnOptColor "Barevné zobrazení" 0
menuText C PgnOptShort "Krátká (tøíøádková) hlavièka" 20
menuText C PgnOptSymbols "Symbolické anotace" 0
menuText C PgnOptIndentC "Odsazovat komentáøe" 10
menuText C PgnOptIndentV "Odsazovat varianty" 10
menuText C PgnOptColumn "Sloupcový styl (jeden tah na øádek)" 1
menuText C PgnOptSpace "Mezera za èíslem tahu" 0
menuText C PgnOptStripMarks "Odstranit kódy barevných polí a ¹ipek" 0
menuText C PgnOptCenter "Aktuální tah uprostøed" 0
menuText C PgnOptChess "Sachové figurky" 0
menuText C PgnOptScrollbar "Posuvník" 0
menuText C PgnOptBoldMainLine "Use Bold Text for Main Line Moves" 4 ;# ***
menuText C PgnColor "Barvy" 0
menuText C PgnColorHeader "Hlavièka..." 0
menuText C PgnColorAnno "Anotace..." 0
menuText C PgnColorComments "Komentáøe..." 0
menuText C PgnColorVars "Varianty..." 0
menuText C PgnColorBackground "Pozadí..." 0
# ====== AI translated ======
menuText C PgnColorMain "Hlavní varianta" 0
# ====== AI translated ======
menuText C PgnColorCurrent "Aktuální tah" 0
# ====== AI translated ======
menuText C PgnColorNextMove "Dal¹í tah" 0
menuText C PgnHelp "Nápovìda" 0
menuText C PgnHelpPgn "Nápovìda - Okno PGN " 16
menuText C PgnHelpIndex "Index nápovìdy" 0
translate C PgnWindowTitle {Game Notation - game %u} ;# ***

# Crosstable window menus:
menuText C CrosstabFile "Soubor" 0
menuText C CrosstabFileText "Vytisknout do textového souboru..." 14
menuText C CrosstabFileHtml "Vytisknout do HTML souboru..." 14
menuText C CrosstabFileLaTeX "Vytisknout do LaTeX souboru..." 14
menuText C CrosstabFileClose "Zavøít okno turnajové tabulky" 0
menuText C CrosstabEdit "Editovat" 0
menuText C CrosstabEditEvent "Turnaj" 0
menuText C CrosstabEditSite "Místo" 0
menuText C CrosstabEditDate "Datum" 0
menuText C CrosstabOpt "Zobrazit" 0
menuText C CrosstabOptColorPlain "Prostý text" 0
menuText C CrosstabOptColorHyper "Hypertext" 0
# ====== AI translated ======
menuText C CrosstabOptTieWin "Pomocné hodnocení podle výher" 24
# ====== AI translated ======
menuText C CrosstabOptTieHead "Pomocné hodnocení podle vzájemné partie" 24
# todo
menuText C CrosstabOptThreeWin "3 Points for Win" 1
menuText C CrosstabOptAges "Vìk" 0
menuText C CrosstabOptNats "Národnost" 0
# todo
menuText C CrosstabOptTallies "Win/Loss/Draw" 0
menuText C CrosstabOptRatings "Rating" 0
menuText C CrosstabOptTitles "Titul" 0
menuText C CrosstabOptBreaks "Výsledky tie-breaku" 10
menuText C CrosstabOptDeleted "Vèetnì vymazaných partií" 9
menuText C CrosstabOptColors "Barvy (jen pro ¹výcarský systém)" 0
# ====== AI translated ======
menuText C CrosstabOptColorRows "Barevné øádky" 0
menuText C CrosstabOptRowsColor "Row Color" 0 {Default crosstable row color}
menuText C CrosstabOptColumnNumbers "Èíslované sloupce (jen v tabulkách 'ka¾dý s ka¾dým')" 3
menuText C CrosstabOptGroup "Skupiny podle skóre" 0
menuText C CrosstabSort "Øadit" 2
menuText C CrosstabSortName "Jméno" 0
menuText C CrosstabSortRating "Rating" 0
menuText C CrosstabSortScore "Skóre" 0
menuText C CrosstabSortCountry "Zemì" 0
# todo
menuText C CrosstabType "Format" 0
menuText C CrosstabTypeAll "Ka¾dý s ka¾dým" 0
menuText C CrosstabTypeSwiss "©výcarský systém" 3
menuText C CrosstabTypeKnockout "Vyøazovací" 4
menuText C CrosstabTypeAuto "Auto" 0
menuText C CrosstabHelp "Nápovìda" 0
menuText C CrosstabHelpCross "Nápovìda - Turnajovou tabulku" 11
menuText C CrosstabHelpIndex "Index nápovìdy" 0
translate C SetFilter {Nastavit filtr}
translate C AddToFilter {Pøidat do filtru}
translate C Swiss {©výcarský systém}
translate C Category {Kategorie}

# Opening report window menus:
menuText C OprepFile "Soubor" 0
menuText C OprepFileText "Vytisknout do textového souboru..." 14
menuText C OprepFileHtml "Vytisknout do HTML souboru..." 14
menuText C OprepFileLaTeX "Vytisknout do LaTeX souboru..." 14
menuText C OprepFileOptions "Volby" 0
menuText C OprepFileClose "Zavøít okno s profilem" 0
menuText C OprepFavorites "Oblíbené" 0
menuText C OprepFavoritesAdd "Pøidat profil..." 0
menuText C OprepFavoritesEdit "Editovat oblíbené profily..." 0
menuText C OprepFavoritesGenerate "Generovat profil..." 0
menuText C OprepHelp "Nápovìda" 0
menuText C OprepHelpReport "Nápovìda - Profil zahájení" 11
menuText C OprepHelpIndex "Index nápovìdy" 11
menuText C EnableWheelmouse {Zapnout koleèko my¹i } 0

# Header search:
translate C HeaderSearch {Hledat podle hlavièky}
translate C EndSideToMove {Side to move at end of game} ;# ***
translate C GamesWithNoECO {Partie bez ECO?}
translate C GameLength {Délka Partie}
translate C FindGamesWith {Najít partie s pøíznaky}
translate C StdStart {Nestandardní start}
translate C Promotions {Promìny}
# ====== AI translated ======
translate C UnderPromo {Podpromìna}
translate C Comments {Komentáøe}
translate C Variations {Varianty}
translate C Annotations {Anotace}
translate C DeleteFlag {Mazací pøíznak}
translate C WhiteOpFlag {Zahájení bílého}
translate C BlackOpFlag {Zahájení èerného}
translate C MiddlegameFlag {Støední hra}
translate C EndgameFlag {Koncovka}
translate C NoveltyFlag {Novinka}
translate C PawnFlag {Pì¹cová struktura}
translate C TacticsFlag {Taktika}
translate C QsideFlag {Hra na dámském køídle}
translate C KsideFlag {Hra na královském køídle}
translate C BrilliancyFlag {Brilantní}
translate C BlunderFlag {Hrubka}
translate C UserFlag {U¾ivatel}
translate C PgnContains {PGN obsahuje text}
# ====== AI translated ======
translate C PreComment {Komentáø pøed partií}
# ====== AI translated ======
translate C PostComment {Závìreèný komentáø}

# Game list window:
translate C GlistNumber {Èíslo}
translate C GlistWhite {Bílý}
translate C GlistBlack {Èerný}
translate C GlistWElo {B-ELO}
translate C GlistBElo {È-ELO}
translate C GlistEvent {Turnaj}
translate C GlistSite {Místo}
translate C GlistRound {Kolo}
translate C GlistDate {Datum}
translate C GlistYear {Rok}
translate C GlistEventDate {Datum turnaje}
translate C GlistResult {Výsledek}
translate C GlistLength {Délka}
translate C GlistCountry {Zemì}
translate C GlistECO {ECO}
translate C GlistOpening {Tahy}
translate C GlistEndMaterial {Materiál na konci}
translate C GlistDeleted {Vymazán(a)}
translate C GlistFlags {Pøíznak}
translate C GlistVariations {Varianty}
translate C GlistComments {Komentáøe}
translate C GlistAnnos {Anotace}
translate C GlistStart {Poèáteèní pozice}
translate C GlistGameNumber {Èíslo partie}
translate C GlistFindText {Hledat text}
translate C GlistMoveField {Pøesunout}
translate C GlistEditField {Konfigurovat}
translate C GlistAddField {Pøidat}
translate C GlistDeleteField {Odebrat}
translate C GlistColor {Barva}
# ====== AI translated ======
translate C GlistSort {Seøadit databázi}
# ====== AI translated ======
translate C GlistRemoveThisGameFromFilter {Odebrat}
# ====== AI translated ======
translate C GlistRemoveGameAndAboveFromFilter {Odebrat v¹e nad}
# ====== AI translated ======
translate C GlistRemoveGameAndBelowFromFilter {Odebrat v¹e pod}
# ====== AI translated ======
translate C GlistDeleteGame {Smazat tuto partii}
# ====== AI translated ======
translate C GlistDeleteAllGames {Smazat v¹echny partie ve filtru}
# ====== AI translated ======
translate C GlistUndeleteAllGames {Obnovit v¹echny partie ve filtru}
# ====== AI translated ======
translate C GlistAlignL {Zarovnat vlevo}
# ====== AI translated ======
translate C GlistAlignR {Zarovnat vpravo}
# ====== AI translated ======
translate C GlistAlignC {Na støed}
# ====== AI translated ======
translate C GlistMoveFieldUp {Posunout nahoru}
# ====== AI translated ======
translate C GlistMoveFieldDown {Posunout dolù}
# ====== AI translated ======
translate C GlistMoveFieldFirst {Posunout na zaèátek}
# ====== AI translated ======
translate C GlistMoveFieldLast {Posunout na konec}
# ====== AI translated ======
translate C GlistMoveFieldN {Posunout na pozici N}

# Maintenance window:
translate C DatabaseName {Jméno databáze:}
translate C TypeIcon {Symbol}
translate C NumOfGames {Partie:}
translate C NumDeletedGames {Vymazané partie:}
translate C NumFilterGames {Partie ve filtru:}
translate C YearRange {Rozsah rokù:}
translate C RatingRange {Rozsah ratingu:}
translate C Description {Popis}
translate C Flag {Pøíznak}
translate C CustomFlags {U¾ivatelské pøíznaky}
translate C DeleteCurrent {Vymazat aktuální partii}
translate C DeleteFilter {Vymazat filtrované partie}
translate C DeleteAll {Vymazat v¹echny partie}
translate C UndeleteCurrent {Obnovit aktuální partie po vymazání}
translate C UndeleteFilter {Obnovit filtrované partie po vymazání}
translate C UndeleteAll {Obnovit v¹echny partie po vymazání}
translate C DeleteTwins {Vymazat zdvojené partie}
translate C MarkCurrent {Oznaèit aktivní partii}
translate C MarkFilter {Oznaèit filtrované partie}
translate C MarkAll {Oznaèit v¹echny partie}
translate C UnmarkCurrent {Odznaèit aktuální partii}
translate C UnmarkFilter {Odznaèit filtrované partie}
translate C UnmarkAll {Odznaèit v¹echny partie}
translate C Spellchecking {Kontrola pravopisu}
# ====== AI translated ======
translate C MakeCorrections {Provést opravy}
# ====== AI translated ======
translate C Ambiguous {Nejednoznaèné}
# ====== AI translated ======
translate C Surnames {Pøíjmení}
translate C Players {Hráèi}
translate C Events {Turnaje}
translate C Sites {Místa}
translate C Rounds {Kola}
translate C DatabaseOps {Databázové operace}
translate C ReclassifyGames {ECO klasifikace partií}
translate C CompactDatabase {Kompaktovat databázi}
translate C SortDatabase {Øadit databázi}
translate C AddEloRatings {Pøidat ELO rating}
translate C AutoloadGame {Automaticky otevírat partii è.}
# ====== AI translated ======
translate C StripTags {Dal¹í znaèky}
translate C StripTag {Odstranit znaèku}
# ====== AI translated ======
translate C AddTag {Pøidat znaèku}
# ====== AI translated ======
translate C CheckGames {Zkontrolovat partie}
translate C Cleaner {Èi¹tìní databáze}
translate C CleanerHelp {
    Èi¹tìním databáze Scid provede u aktuální databáze v¹echny údr¾báøské akce, které zvolíte v seznamu.

    Pokud zvolíte ECO klasifikaci a mazání zdvojených partií pou¾ijí se aktuální nastavení z pøíslu¹ných dialogù.
}
translate C CleanerConfirm {
Jakmile je èi¹tìní jednou spu¹tìno, nemù¾e ji¾ být pøeru¹eno!

Tato akce mù¾e pro velké databáze trvat dlouhou dobu v závislosti na funkcích, které jste zvolili, a v závislosti na jejich stávajícím nastavení.

Jste si jisti, ¾e chcete zaèít s údr¾báøskými funkcemi, které jste zvolili?
}
# ====== AI translated ======
translate C TwinCheckUndelete {pøepnete)}
# ====== AI translated ======
translate C TwinCheckprevPair {Pøedchozí dvojice}
# ====== AI translated ======
translate C TwinChecknextPair {Dal¹í dvojice}
# ====== AI translated ======
translate C TwinChecker {Kontrola duplikátù}
# ====== AI translated ======
translate C TwinCheckTournament {Partie v turnaji:}
# ====== AI translated ======
translate C TwinCheckNoTwin {®ádný duplikát  }
# ====== AI translated ======
translate C TwinCheckNoTwinfound {Pro tuto partii nebyl nalezen duplikát.\nAby se zde duplikáty zobrazily, pou¾ijte nejprve funkci "Smazat duplikáty".}
# ====== AI translated ======
translate C TwinCheckTag {Sdílet znaèky...}
# ====== AI translated ======
translate C TwinCheckFound1 {Scid na¹el $result duplikátù}
# ====== AI translated ======
translate C TwinCheckFound2 { a nastavil jim pøíznak smazání}
# ====== AI translated ======
translate C TwinCheckNoDelete {V této databázi nejsou ¾ádné partie ke smazání.}
# ====== AI translated ======
translate C TwinCriteria1 {Varování: slabá kritéria\n}
# ====== AI translated ======
translate C TwinCriteria2 {Zvolili jste "Ne" u "Stejné tahy", co¾ je velmi ¹patné.\n\nPøesto pokraèovat?}
# ====== AI translated ======
translate C TwinCriteria3 {Mìli byste zvolit "Ano" alespoò u dvou z nastavení "Stejné místo", "Stejné kolo" a "Stejný rok".\n\nPøesto pokraèovat?}
# ====== AI translated ======
translate C TwinCriteriaConfirm {Scid: potvrzení nastavení duplikátù}
# ====== AI translated ======
translate C TwinChangeTag "Zmìnit tyto znaèky partie:\n\n"
# ====== AI translated ======
translate C AllocRatingDescription "Pøidat k pøíslu¹ným partiím rating Elo hráèù podle souboru pravopisu (ratingù)."
# ====== AI translated ======
translate C RatingOverride "Pøepsat stávající ratingy?"
# ====== AI translated ======
translate C AddRatings "Pøidat ratingy do"
# ====== AI translated ======
translate C AddedRatings {Scid pøidal $r ratingù Elo do $g partií.}
# ====== AI translated ======
translate C NewSubmenu "Pøidat nabídku"

# Comment editor:
translate C AnnotationSymbols  {Anotaèní symboly:}
translate C Comment {Komentáø:}
translate C InsertMark {Vlo¾it znaèku}
translate C InsertMarkHelp {
Insert/remove mark: Select color, type, square.
Insert/remove arrow: Right-click two squares.
} ;# ***

# Nag buttons in comment editor:
translate C GoodMove {Good move} ;# ***
translate C PoorMove {Poor move} ;# ***
translate C ExcellentMove {Excellent move} ;# ***
translate C Blunder {Hrubka}
translate C InterestingMove {Interesting move} ;# ***
translate C DubiousMove {Dubious move} ;# ***
translate C WhiteDecisiveAdvantage {White has a decisive advantage} ;# ***
translate C BlackDecisiveAdvantage {Black has a decisive advantage} ;# ***
translate C WhiteClearAdvantage {White has a clear advantage} ;# ***
translate C BlackClearAdvantage {Black has a clear advantage} ;# ***
translate C WhiteSlightAdvantage {White has a slight advantage} ;# ***
translate C BlackSlightAdvantage {Black has a slight advantage} ;# ***
translate C Equality {Equality} ;# ***
translate C Unclear {Unclear} ;# ***
translate C Diagram {Diagram} ;# ***

# Board search:
translate C BoardSearch {Hledat pozici}
translate C FilterOperation {Operace s aktuálním filtrem:}
translate C FilterAnd {A (Omezit filtr)}
translate C FilterOr {NEBO (Pøidat k filtru)}
translate C FilterIgnore {IGNOROVAT (Ignoruj filtr)}
translate C SearchType {Typ hledání:}
translate C SearchBoardExact {Pøesná pozice (v¹echny figury na stejných polích)}
translate C SearchBoardPawns {Pì¹ci (tentý¾ materiál, v¹ichni pì¹ci na stejných polích)}
translate C SearchBoardFiles {Sloupce (tentý¾ materiál, v¹ichni pì¹ci na stejných sloupcích)}
translate C SearchBoardAny {Jakákoliv (tentý¾ materiál, pì¹ci a figury kdekoliv)}
translate C SearchInRefDatabase { Hledat v databázi }
translate C LookInVars {Dívat se do variant}
# ====== AI translated ======
translate C CQLLabel {Skript CQL}
# ====== AI translated ======
translate C CQLComments {Povolit komentáøe}
# ====== AI translated ======
translate C CQLStrip {Odstranit komentáøe shod}
# ====== AI translated ======
translate C CQLTabMates {Maty a taktika}
# ====== AI translated ======
translate C CQLTabEndings {Koncovky a materiál}
# ====== AI translated ======
translate C CQLChecks {©achy a promìna}
# ====== AI translated ======
translate C CQLPassed {Volní pì¹ci}
# ====== AI translated ======
translate C CQLWeakPawns {Pì¹cové slabiny}
# ====== AI translated ======
translate C CQLHeavy {Vì¾e a dámy}
# ====== AI translated ======
translate C CQLMinor {Lehké figury}
# ====== AI translated ======
translate C CQLKing {Král a ro¹áda}
# ====== AI translated ======
translate C CQLEndType {Stejné kameny}
# ====== AI translated ======
translate C CQLMaterial {Materiál}
# ====== AI translated ======
translate C CQLSpecial {Teoretické koncovky}
# ====== AI translated ======
translate C CQLClear {Zru¹it v¹e}
# ====== AI translated ======
translate C CQLSearching {Hledá se:}
# ====== AI translated ======
translate C CQLAnd {A}
# ====== AI translated ======
translate C CQLEmpty {Nejprve za¹krtnìte stavební blok nebo zadejte dotaz CQL}
# ====== AI translated ======
translate C CQLFound {Dosud nalezeno:}
# ====== AI translated ======
translate C CQLWhiteOnly {Jen bílý}
# ====== AI translated ======
translate C CQLOwnQuery {Vlastní dotaz CQL}
# ====== AI translated ======
translate C CQLMates {Maty}
# ====== AI translated ======
translate C CQLTactics {Taktika}
# ====== AI translated ======
translate C CQLPawns {Pì¹ci}
# ====== AI translated ======
translate C CQLPieces {Figury}
# ====== AI translated ======
translate C CQLBothColours {Obì barvy}
# ====== AI translated ======
translate C CQLMoves {Tahy}
# ====== AI translated ======
translate C CQLTabGame {Partie}
# ====== AI translated ======
translate C CQLResult {Výsledek}
# ====== AI translated ======
translate C CQLToMove {Pozice}
# ====== AI translated ======
translate C CQLPlayers {Hráèi a rok}
# ====== AI translated ======
translate C CQLMateBy {Mat kamenem}
# ====== AI translated ======
translate C CQLPawnFork {Vidlièka pì¹cem}
# ====== AI translated ======
translate C CQLPinOnQueen {Vazba na dámu}
# ====== AI translated ======
translate C CQLPromotion {Promìna}
# ====== AI translated ======
translate C CQLProtectedPassed {Krytý volný pì¹ec na øadì}
# ====== AI translated ======
translate C CQLDoubledPawns {Zdvojení pì¹ci na sloupci}
# ====== AI translated ======
translate C CQLBlockedIQP {Izolovaný pì¹ec blokovaný (Jd5)}
# ====== AI translated ======
translate C CQLRooksOnRank {Dvì vì¾e na øadì}
# ====== AI translated ======
translate C CQLDoubledRooks {Zdvojené vì¾e}
# ====== AI translated ======
translate C CQLRookOpenFile {Vì¾ na otevøeném sloupci}
# ====== AI translated ======
translate C CQLBishopPair {Dvojice støelcù proti S+J}
# ====== AI translated ======
translate C CQLKingInCentre {Král ve støedu od tahu}
# ====== AI translated ======
translate C CQLKnightEnding {Jezdcová koncovka (J proti J)}
# ====== AI translated ======
translate C CQLBishopEnding {Støelcová koncovka (S proti S)}
# ====== AI translated ======
translate C CQLMaterialPlus {Materiál navíc o}
# ====== AI translated ======
translate C CQLExchangeUp {Kvalita navíc}
# ====== AI translated ======
translate C CQLQueenVsRook {Dáma proti vì¾i}
# ====== AI translated ======
translate C CQLRookPawnVsRook {Vì¾ + pì¹ec proti vì¾i}
# ====== AI translated ======
translate C CQLResultWin {Výhra}
# ====== AI translated ======
translate C CQLResultDraw {Remíza}
# ====== AI translated ======
translate C CQLResultLoss {Prohra}
# ====== AI translated ======
translate C CQLWhiteToMove {Na tahu}
# ====== AI translated ======
translate C CQLCheck {Soupeø v ¹achu}
# ====== AI translated ======
translate C CQLEloBoth {Oba hráèi s Elo od}
# ====== AI translated ======
translate C CQLBlockadedPassed {Blokovaný volný pì¹ec na øadì}
# ====== AI translated ======
translate C CQLRookBehindPassed {Vì¾ za volným pì¹cem na øadì}
# ====== AI translated ======
translate C CQLDoubledIsolated {Izolovaní zdvojení pì¹ci na sloupci}
# ====== AI translated ======
translate C CQLCarlsbad {Karlovarská struktura}
# ====== AI translated ======
translate C CQLHedgehog {Je¾ek}
# ====== AI translated ======
translate C CQLMaroczy {Maróczyho sevøení}
# ====== AI translated ======
translate C CQLStonewall {Stonewall}
# ====== AI translated ======
translate C CQLFrenchChain {Francouzská, postupová (d4 e5)}
# ====== AI translated ======
translate C CQLRookHalfOpen {Vì¾ na polootevøeném sloupci}
# ====== AI translated ======
translate C CQLRookOn7King {Vì¾ na 7. øadì, král na 8.}
# ====== AI translated ======
translate C CQLBishopVsKnight {1 støelec proti 1 jezdci}
# ====== AI translated ======
translate C CQLFianchetto {Fianchetto (Sg2, po ro¹ádì)}
# ====== AI translated ======
translate C CQLKingExposed {Král po ro¹ádì bez pì¹ce g/h}
# ====== AI translated ======
translate C CQLLongCastling {Velká ro¹áda}
# ====== AI translated ======
translate C CQLTwoRooksVsQueen {Dvì vì¾e proti dámì}
# ====== AI translated ======
translate C CQLRookBishopVsRook {Vì¾ + støelec proti vì¾i}
# ====== AI translated ======
translate C CQLBishopVsKnightEnd {1 støelec proti 1 jezdci}
# ====== AI translated ======
translate C CQLRookVsPawns {Vì¾ proti pì¹cùm}
# ====== AI translated ======
translate C CQLQueenVsPawn7 {Dáma proti pì¹ci na 7. øadì}
# ====== AI translated ======
translate C CQLOpposition {Králové v opozici}
# ====== AI translated ======
translate C CQLEloSide {Elo od}
# ====== AI translated ======
translate C CQLEloSideBelow {Elo do}
# ====== AI translated ======
translate C CQLEloOpponent {Soupeø s Elo od}
# ====== AI translated ======
translate C CQLYearFrom {Rok od}
# ====== AI translated ======
translate C CQLYearTo {Rok do}
# ====== AI translated ======
translate C CQLTabStructures {Pì¹cové struktury}
# ====== AI translated ======
translate C CQLQueenPawn {Hry dámským pì¹cem}
# ====== AI translated ======
translate C CQLFrenchCaro {Francouzská, Caro, ©panìlská}
# ====== AI translated ======
translate C CQLSicilian {Sicilská}
# ====== AI translated ======
translate C CQLIndianCentre {Indické a støed}
# ====== AI translated ======
translate C CQLSlav {Slovanská (c4 d4/c6 d5)}
# ====== AI translated ======
translate C CQLExchangeSlav {Slovanská, výmìnná varianta}
# ====== AI translated ======
translate C CQLNimzoDoubled {Zdvojení pì¹ci c (c3 c4 d4)}
# ====== AI translated ======
translate C CQLBigCentre {Velký støed (d4 e4)}
# ====== AI translated ======
translate C CQLFrenchExchange {Francouzská, výmìnná varianta}
# ====== AI translated ======
translate C CQLCaroAdvance {Caro-Kann, postupová varianta}
# ====== AI translated ======
translate C CQLCaroClassical {Caro-Kann (d4/c6 e6)}
# ====== AI translated ======
translate C CQLClosedRuy {©panìlská (d4 e4/d6 e5)}
# ====== AI translated ======
translate C CQLRuyExchange {©panìlská, výmìnná varianta}
# ====== AI translated ======
translate C CQLOpenSicilian {Otevøená sicilská}
# ====== AI translated ======
translate C CQLScheveningen {Scheveningen (d6 e6)}
# ====== AI translated ======
translate C CQLSicilianE5 {Sicilská (d6 e5)}
# ====== AI translated ======
translate C CQLDragon {Drak (d6 g6)}
# ====== AI translated ======
translate C CQLKIDClosed {Královská indická, uzavøená}
# ====== AI translated ======
translate C CQLModernBenoni {Moderní Benoni}
# ====== AI translated ======
translate C CQLCzechBenoni {Èeská Benoni}
# ====== AI translated ======
translate C CQLOpenCentre {Otevøený støed}
# ====== AI translated ======
translate C CQLClosedCentre {Uzavøený støed}
# ====== AI translated ======
translate C CQLPawnPlay {Pì¹cová hra}
# ====== AI translated ======
translate C CQLPassedOnFile {Volný pì¹ec na sloupci}
# ====== AI translated ======
translate C CQLPawnRoller {Tøi pì¹ci vedle sebe na øadì}
# ====== AI translated ======
translate C CQLPawnStorm {Pì¹cový útok g/h}
# ====== AI translated ======
translate C CQLQueensideMajority {Pøevaha na dámském køídle 3 proti 2}
# ====== AI translated ======
translate C CQLPawnsVsPiece {Pì¹ci proti lehké figuøe}
# ====== AI translated ======
translate C CQLArabianMate {Arabský mat (V+J)}
# ====== AI translated ======
translate C CQLEpauletteMate {Epoletový mat}
# ====== AI translated ======
translate C CQLBishopsVsKnights {2 støelci proti 2 jezdcùm}
# ====== AI translated ======
translate C CQLPawnsVsQueen {Pì¹ci proti dámì}
# ====== AI translated ======
translate C CQLRookMinorVsQueen {Vì¾ + lehká figura proti dámì}
# ====== AI translated ======
translate C CQLThreeMinorsVsQueen {3 lehké figury proti dámì}
# ====== AI translated ======
translate C CQLTwoMinorsVsRook {2 lehké figury proti vì¾i}
# ====== AI translated ======
translate C CQLBishopsVsKnightsEnd {2 støelci proti 2 jezdcùm}
# ====== AI translated ======
translate C CQLKBNvK {Støelec + jezdec proti králi}
# ====== AI translated ======
translate C CQLUnequal {Rùzné kameny}
# ====== AI translated ======
translate C CQLCheckmate {Mat}
# ====== AI translated ======
translate C CQLBackRankMate {Mat na základní øadì}
# ====== AI translated ======
translate C CQLSmotheredMate {Du¹ený mat}
# ====== AI translated ======
translate C CQLStalemate {Pat}
# ====== AI translated ======
translate C CQLKnightFork {Vidlièka jezdcem}
# ====== AI translated ======
translate C CQLPinDiagonal {Vazba na diagonále}
# ====== AI translated ======
translate C CQLPinLine {Vazba na sloupci/øadì}
# ====== AI translated ======
translate C CQLSkewer {Rentgen (se ¹achem)}
# ====== AI translated ======
translate C CQLDoubleCheck {Dvoj¹ach}
# ====== AI translated ======
translate C CQLUnderpromotion {Podpromìna}
# ====== AI translated ======
translate C CQLPassedPawn {Volný pì¹ec na øadì}
# ====== AI translated ======
translate C CQLConnectedPassed {Spojení volní pì¹ci od øady}
# ====== AI translated ======
translate C CQLIsolatedPawn {Izolovaný pì¹ec na sloupci}
# ====== AI translated ======
translate C CQLHangingPawns {Visící pì¹ci na}
# ====== AI translated ======
translate C CQLTripledPawns {Ztrojení pì¹ci}
# ====== AI translated ======
translate C CQLKnightOutpost {Jezdec na pøedsunuté základnì}
# ====== AI translated ======
translate C CQLOppCastling {Opaèné ro¹ády}
# ====== AI translated ======
translate C CQLKingWalk {Pochod krále na øadu}
# ====== AI translated ======
translate C CQLPawnEnding {Pì¹cová koncovka}
# ====== AI translated ======
translate C CQLRookEnding {Vì¾ová koncovka (V proti V)}
# ====== AI translated ======
translate C CQLQueenEnding {Dámská koncovka (D proti D)}
# ====== AI translated ======
translate C CQLMinorEnding {Koncovka lehkých figur}
# ====== AI translated ======
translate C CQLOppBishops {Nestejnobarevní støelci}
# ====== AI translated ======
translate C CQLRookVsMinor {Vì¾ proti lehké figuøe}

# Material search:
translate C MaterialSearch {Hledat materiál}
translate C Material {Materiál}
translate C Patterns {Vzory}
translate C Zero {Nic}
translate C Any {Cokoliv}
translate C CurrentBoard {Aktuální pozice}
translate C CommonEndings {Typické koncovky}
translate C CommonPatterns {Typické vzory}
translate C MaterialDiff {Rozdíl v materiálu}
translate C squares {pole}
translate C SameColor {Stejnobarevné}
translate C OppColor {Nestejnobarevné}
translate C Either {Obojí}
translate C MoveNumberRange {Rozsah tahù}
translate C MatchForAtLeast {Shoda pro minimálnì}
translate C HalfMoves {pùltahù}

# Common endings in material search:
translate C EndingPawns {Pawn endings} ;# ***
translate C EndingRookVsPawns {Rook vs. Pawn(s)} ;# ***
translate C EndingRookPawnVsRook {Rook and 1 Pawn vs. Rook} ;# ***
translate C EndingRookPawnsVsRook {Rook and Pawn(s) vs. Rook} ;# ***
translate C EndingRooks {Rook vs. Rook endings} ;# ***
translate C EndingRooksPassedA {Rook vs. Rook endings with a passed a-pawn} ;# ***
translate C EndingRooksDouble {Double Rook endings} ;# ***
translate C EndingBishops {Bishop vs. Bishop endings} ;# ***
translate C EndingBishopVsKnight {Bishop vs. Knight endings} ;# ***
translate C EndingKnights {Knight vs. Knight endings} ;# ***
translate C EndingQueens {Queen vs. Queen endings} ;# ***
translate C EndingQueenPawnVsQueen {Queen and 1 Pawn vs. Queen} ;# ***
translate C BishopPairVsKnightPair {Two Bishops vs. Two Knights middlegame} ;# ***

# Common patterns in material search:
translate C PatternWhiteIQP {White IQP} ;# ***
translate C PatternWhiteIQPBreakE6 {White IQP: d4-d5 break vs. e6} ;# ***
translate C PatternWhiteIQPBreakC6 {White IQP: d4-d5 break vs. c6} ;# ***
translate C PatternBlackIQP {Black IQP} ;# ***
translate C PatternWhiteBlackIQP {White IQP vs. Black IQP} ;# ***
translate C PatternCoupleC3D4 {White c3+d4 Isolated Pawn Couple} ;# ***
translate C PatternHangingC5D5 {Black Hanging Pawns on c5 and d5} ;# ***
translate C PatternMaroczy {Maroczy Center (with Pawns on c4 and e4)} ;# ***
translate C PatternRookSacC3 {Rook Sacrifice on c3} ;# ***
translate C PatternKc1Kg8 {O-O-O vs. O-O (Kc1 vs. Kg8)} ;# ***
translate C PatternKg1Kc8 {O-O vs. O-O-O (Kg1 vs. Kc8)} ;# ***
translate C PatternLightFian {Light-Square Fianchettos (Bishop-g2 vs. Bishop-b7)} ;# ***
translate C PatternDarkFian {Dark-Square Fianchettos (Bishop-b2 vs. Bishop-g7)} ;# ***
translate C PatternFourFian {Four Fianchettos (Bishops on b2,g2,b7,g7)} ;# ***

# Game saving:
translate C Today {Dnes}
translate C ClassifyGame {Klasifikovat partii}

# Setup position:
translate C EmptyBoard {Vyprázdnit ¹achovnici}
translate C InitialBoard {Výchozí pozice}
translate C SideToMove {Na tahu je}
translate C MoveNumber {Èíslo tahu}
translate C Castling {Ro¹áda}
translate C EnPassantFile {En Passant sloupec}
translate C ClearFen {Vyèistit FEN}
translate C PasteFen {Vlo¾it FEN}
# ====== AI translated ======
translate C TextCut {Vyjmout}
translate C TextCopy {Kopírovat}
translate C TextPaste {Vlo¾it}
# ====== AI translated ======
translate C SaveAndContinue {Ulo¾it a pokraèovat}
# ====== AI translated ======
translate C DiscardChangesAndContinue {Zahodit zmìny}
# ====== AI translated ======
translate C GoBack {Zpìt}

# Replace move dialog:
translate C ReplaceMove {Nahradit tah}
translate C AddNewVar {Pøidat novou variantu}
# ====== AI translated ======
translate C NewMainLine {Nová hlavní varianta}
translate C ReplaceMoveMessage {Zde ji¾ existuje tah.

Mù¾ete ho nahradit, a zru¹it tak i v¹echny následující tahy, nebo mù¾ete vá¹ tah pøidat jako novou variantu.

(Zobrazení této zprávy mù¾ete v budoucnu potlaèit pøepnutím volby "Ptát se pøed nahrazením tahù" v menu Volby:Tahy.)}

# Make database read-only dialog:
translate C ReadOnlyDialog {Pokud databázi nastavíte jako jen ke ètení, nebudou povoleny ¾ádné zmìny.
®ádné partie nebude mo¾no ulo¾it ani pøepsat a ¾ádný mazací pøíznak nebude mo¾no zmìnit.
V¹echny výsledky operace øazení èi ECO klasifikace budou pouze doèasné.

Databázi mù¾ete uèinit opìt zapisovatelnou pomocí jejího zavøení a opìtovného otevøení.

Pøejete si skuteènì nastavit tuto databázi jako jen ke ètení?}

# Exit dialog:
translate C ExitDialog {Opravdu si pøejete ukonèit Scid?}
# ====== AI translated ======
translate C ClearGameDialog {Tato partie byla zmìnìna.\nChcete ji ulo¾it?}
translate C ExitUnsaved {Následující databáze obsahují partie s neulo¾enými zmìnami. Pokud nyní skonèíte, budou tyto zmìny ztraceny.}
# ====== AI translated ======
translate C ChangeTextDialog {Globální zapnutí barvy textu vy¾aduje restart.}
# ====== AI translated ======
translate C ChangeDockDialog {Zmìna ukotvení vy¾aduje restart.}
# ====== AI translated ======
translate C FontSelectDialog "Toto je ukázkový text\nPísmo zmìníte dvojklikem nahoøe, potom zvolte 'ok'\nAaBbCcDdEeFfGgHhIiJjKkLlMm 0123456789. +=-"
# ====== AI translated ======
translate C ExitNow {Ukonèit nyní?}

# Import window:
translate C PasteCurrentGame {Vlo¾it aktuální partii}
translate C ImportHelp1 {Zapsat nebo vlo¾it partii ve formátu PGN do rámce nahoøe.}
translate C ImportHelp2 {Jakékoli chyby pøi importu partie budou zobrazeny zde.}
# ====== AI translated ======
translate C OverwriteExistingMoves {Pøepsat stávající tahy?}

# ECO Browser:
translate C ECOAllSections {v¹echny ECO sekce}
translate C ECOSection {ECO sekce}
translate C ECOSummary {Souhrn pro}
translate C ECOFrequency {Frekvence subkódù pro}

# Opening Report:
translate C OprepTitle {Profil zahájení}
translate C OprepReport {Profil}
translate C OprepGenerated {Generován}
translate C OprepStatsHist {Statistika a historie}
translate C OprepStats {Statistika}
translate C OprepStatAll {V¹echny partie profilu}
translate C OprepStatBoth {Oba ratingovaní}
translate C OprepStatSince {Od}
translate C OprepOldest {Nejstar¹í partie}
translate C OprepNewest {Nejnovìj¹í partie}
translate C OprepPopular {Stávající popularita}
translate C OprepFreqAll {Frekvence za v¹echny roky: }
translate C OprepFreq1   {Bìhem posledního roku:     }
translate C OprepFreq5   {Bìhem posledních 5 let:    }
translate C OprepFreq10  {Bìhem posledních 10 let:   }
translate C OprepEvery {jednou z %u partií}
translate C OprepUp {více o %u%s v porovnání se v¹emi roky}
translate C OprepDown {ménì o %u%s v porovnání se v¹emi roky}
translate C OprepSame {¾ádná zmìna pøi porovnání se v¹emi roky}
translate C OprepMostFrequent {Nejèastìj¹í hráèi}
translate C OprepMostFrequentOpponents {Nejèastìj¹í soupeøi}
translate C OprepRatingsPerf {Ratingy a performance}
translate C OprepAvgPerf {Prùmìrné ratingy a performance}
translate C OprepWRating {Rating bílý}
translate C OprepBRating {Rating èerný}
translate C OprepWPerf {Performance bílý}
translate C OprepBPerf {Performance èerný}
translate C OprepHighRating {Partie s nejvy¹¹ím prùmìrným ratingem}
translate C OprepTrends {Výsledkový trend}
translate C OprepResults {Délka partií a frekvence}
translate C OprepLength {Délka partií}
translate C OprepFrequency {Frekvence}
translate C OprepWWins {Výhry bílý: }
translate C OprepBWins {Výhry èerný: }
translate C OprepDraws {Remízy:      }
translate C OprepWholeDB {celá databáze}
translate C OprepShortest {Nejkrat¹í výhry}
translate C OprepMovesThemes {Tahy a témata}
translate C OprepMoveOrders {Posloupnosti tahù vedoucí k profilované pozici}
translate C OprepMoveOrdersOne \
  {Nalezena pouze jedna posloupnost tahù vedoucích k této pozici:}
translate C OprepMoveOrdersAll \
  {Nalezeno %u posloupností tahù vedoucích k této pozici:}
translate C OprepMoveOrdersMany \
  {Nalezeno %u posloupností tahù vedoucích k této pozici. Prvních %u jsou:}
translate C OprepMovesFrom {Tahy z profilované pozice}
translate C OprepMostFrequentEcoCodes {Nejèastìj¹í ECO kódy}
translate C OprepThemes {Pozièní témata}
translate C OprepThemeDescription {Frekvence témat v prvních %u tazích ka¾dé partie}
translate C OprepThemeSameCastling {Ro¹ády na stejnou stranu}
translate C OprepThemeOppCastling {Ro¹ády na rùzné strany}
translate C OprepThemeNoCastling {Obì strany bez ro¹ády}
translate C OprepThemeKPawnStorm {Pì¹cový útok na královském køídle}
translate C OprepThemeQueenswap {Vymìnìné dámy}
translate C OprepThemeWIQP {Bílý izolovaný dámský pì¹ec}
translate C OprepThemeBIQP {Èerný izolovaný dámský pì¹ec}
translate C OprepThemeWP567 {Bílý pì¹ec na 5., 6. nebo 7. øadì}
translate C OprepThemeBP234 {Èerný pì¹ec na 2., 3. nebo 4. øadì}
translate C OprepThemeOpenCDE {Otevøený sloupec C, D nebo E}
translate C OprepTheme1BishopPair {Jedna strana má dvojici støelcù}
translate C OprepEndgames {Koncovky}
translate C OprepReportGames {Profilované partie}
translate C OprepAllGames {V¹echny partie}
translate C OprepEndClass {Materiálu na konci ka¾dé partie}
translate C OprepTheoryTable {Tabulka teorie}
translate C OprepTableComment {Generováno z %u partií s nejvy¹¹ím prùmìrným ratingem.}
translate C OprepExtraMoves {Extra poznámkové tahy v tabulce teorie}
translate C OprepMaxTableGames {Maximum tahù v tabulce teorie}
# ====== AI translated ======
translate C OprepMaxGames {Maximální poèet partií pro statistiku}
translate C OprepViewHTML {Zobrazit HTML}
translate C OprepViewLaTeX {Zobrazit LaTeX}

# Player Report:
translate C PReportTitle {Profil hráèe}
translate C PReportColorWhite {bílými figurami}
translate C PReportColorBlack {èernými figurami}
# ====== AI translated ======
translate C PReportBeginning {Zaèínající}
translate C PReportMoves {po %s}
translate C PReportOpenings {Zahájení}
translate C PReportClipbase {Vyprázdnit schránku a zkopírovat do ní odpovídající partie}

# Piece Tracker window:
translate C TrackerSelectSingle {Levým tlaèítkem my¹i se tato figura vybere.}
translate C TrackerSelectPair {Levým tlaèítkem se tato figura vybere; pravým se vyberou obì stejné figury.}
translate C TrackerSelectPawn {Levým tlaèítkem se vybere tento pì¹ec; pravým se vybere v¹ech 8 pì¹cù.}
translate C TrackerStat {Statistika}
translate C TrackerGames {% partií s tahem na pole}
translate C TrackerTime {% èasu na ka¾dém poli}
translate C TrackerMoves {Tahy}
translate C TrackerMovesStart {Vlo¾te èíslo tahu, kterým má stopování zaèít.}
translate C TrackerMovesStop {Vlo¾te èíslo tahu, kterým má stopování skonèit.}

# Game selection dialogs:
translate C SelectAllGames {V¹echny partie v databázi}
translate C SelectFilterGames {Jen filtrované partie}
translate C SelectTournamentGames {Jen partie z aktuálního turnaje}
translate C SelectOlderGames {Jen star¹í partie}

# Delete Twins window:
translate C TwinsNote {Aby byly dvì partie vyhodnoceny jako zdvojené, musí být hrány tými¾ dvìma hráèi a dále musí splòovat kritéria, která nastavíte ní¾e. Pokud jsou nalezeny zdvojené partie, pak je krat¹í z nich vymazána. Rada: je vhodné provést pøed vymazáním zdvojených partií kontrolu pravopisu, nebo» to zdokonalí detekci zdvojených partií.}
translate C TwinsCriteria {Kritéria: Zdvojené partie musí mít...}
translate C TwinsWhich {Jaké partie prozkoumat}
translate C TwinsColors {Tyté¾ barvy u hráèù?}
translate C TwinsEvent {Tentý¾ turnaj?}
translate C TwinsSite {Toté¾ místo?}
translate C TwinsRound {Toté¾ kolo?}
translate C TwinsYear {Tentý¾ rok?}
translate C TwinsMonth {Tentý¾ mìsíc?}
translate C TwinsDay {Tentý¾ den?}
translate C TwinsResult {Tentý¾ výsledek?}
translate C TwinsECO {Tentý¾ ECO kód?}
translate C TwinsMoves {Tyté¾ tahy?}
translate C TwinsPlayers {Porovnání jmen:}
translate C TwinsPlayersExact {Pøesná shoda}
translate C TwinsPlayersPrefix {Jen první 4 znaky}
translate C TwinsWhen {Pokud se budou mazat zdvojené partie}
translate C TwinsSkipShort {Ignorovat v¹echny partie krat¹í ne¾ 5 tahù?}
translate C TwinsUndelete {Obnovit nejprve v¹echny partie?}
translate C TwinsSetFilter {Nastavit filtr na v¹echny vymazané zdvojené partie?}
translate C TwinsComments {V¾dy zachovat partie s komentáøi?}
translate C TwinsVars {V¾dy zachovat partie s variantami?}
translate C TwinsDeleteWhich {Kterou partii vymazat:}
translate C TwinsDeleteShorter {Krat¹í partii}
translate C TwinsDeleteOlder {Partii s ni¾¹ím èíslem}
translate C TwinsDeleteNewer {Partii s vy¹¹ím èíslem}
translate C TwinsDelete {Vymazat partie}

# Name editor window:
translate C NameEditType {Typ jména pro editaci}
translate C NameEditSelect {Partie k editaci}
translate C NameEditReplace {Nahradit}
translate C NameEditWith {}
translate C NameEditMatches {Shoduje se: Stiskni Ctrl+1 a¾ Ctrl+9 pro výbìr}
# ====== AI translated ======
translate C MatchPattern {Regulární výraz}
# ====== TODO To be translated ======

# Classify window:
translate C Classify {Klasifikace}
translate C ClassifyWhich {ECO klasifikace kterých partií}
translate C ClassifyAll {V¹echny partie (pøepsat staré ECO kódy)}
translate C ClassifyYear {V¹echny partie hrané za poslední rok}
translate C ClassifyMonth {V¹echny partie hrané za poslední mìsíc}
translate C ClassifyNew {Jen partie, které jsou zatím bez ECO kódu}
translate C ClassifyCodes {Pou¾ít tyto ECO kódy}
translate C ClassifyBasic {Jen základní kódy ("B12", ...)}
translate C ClassifyExtended {Roz¹íøení Scidu  ("B12j", ...)}

# Compaction:
translate C NameFile {Jmenný soubor}
translate C GameFile {Partiový soubor}
translate C Names {Jména}
translate C Unused {Nepou¾ito}
translate C SizeKb {Velikost (kb)}
translate C CurrentState {Aktuální stav}
translate C AfterCompaction {Po kompaktování}
translate C CompactNames {Kompaktovat jmenný soubor}
translate C CompactGames {Kompaktovat partiový soubor}
# ====== AI translated ======
translate C CompactBoth {Zhustit jména a partie}
# ====== AI translated ======
translate C NoUnusedNames "Nejsou ¾ádná nepou¾itá jména, soubor jmen je u¾ plnì zhu¹tìn."
# ====== AI translated ======
translate C NoUnusedGames "Soubor partií je u¾ plnì zhu¹tìn."
# ====== AI translated ======
translate C NameFileCompacted {Soubor jmen databáze "[file tail [sc_base filename]]" byl zhu¹tìn.}
# ====== AI translated ======
translate C GameFileCompacted {Soubor partií databáze "[file tail [sc_base filename]]" byl zhu¹tìn.}

# Sorting:
translate C SortCriteria {Kritéria}
translate C AddCriteria {Pøidat kritéria}
translate C CommonSorts {Bì¾ná øazení}
translate C Sort {Setøídit}

# Exporting:
translate C AddToExistingFile {Pøidat partie do existujícího souboru?}
translate C ExportComments {Exportovat komentáøe?}
translate C ExportVariations {Exportovat varianty?}
translate C IndentComments {Odsazovat komentáøe?}
translate C IndentVariations {Odsazovat varianty?}
# ====== AI translated ======
translate C InsertNewlines {Vlo¾it nový øádek ka¾dých 80 znakù?}
translate C ExportColumnStyle {Sloupcový styl (jeden tah na øádek)?}
translate C ExportSymbolStyle {Styl pro symbolické anotace:}
translate C ExportStripMarks {Odstranit kódové znaèky polí/¹ipek z komentáøù?}
# ====== AI translated ======
translate C ExportFlags {Exportovat pøíznaky Scid}

# Goto game/move dialogs:
translate C LoadGameNumber {Vlo¾te èíslo partie:}
translate C GotoMoveNumber {Pøejít na tah èíslo:}

# Copy games dialog:
translate C CopyGames {Kopírovat partie}
translate C CopyConfirm {
 Skuteènì chcete kopírovat
 [::utils::thousands $nGamesToCopy] filtrovaných partií
 z databáze "$fromName"
 do databáze "$targetName"?
}
translate C CopyErr {Nelze zkopírovat partie}
translate C CopyErrSource {zdrojová databáze}
translate C CopyErrTarget {cílová databáze}
translate C CopyErrNoGames {nemá ¾ádné partie ve filtru}
translate C CopyErrReadOnly {je pouze ke ètení}
translate C CopyErrNotOpen {není otevøena}

# Colors:
translate C LightSquares {Bílá pole}
translate C DarkSquares {Èerná pole}
translate C SelectedSquares {Vybraná pole}
# ====== AI translated ======
translate C SelectedOutline {Vybraný rámeèek}
# ====== AI translated ======
translate C SuggestedSquares {Navr¾ená}
# todo
translate C Grid {Grid}
translate C Previous {Pøedchozí}
translate C WhitePieces {Bílé figury}
translate C BlackPieces {Èerné figury}
translate C WhiteBorder {Obrys bílých figur}
translate C BlackBorder {Obrys èerných figur}
translate C ArrowMain   {Arrow}
translate C ArrowVar    {Var Arrows}
# ====== AI translated ======
translate C ShowArrows {Zobrazit ¹ipky}

# Novelty window:
translate C FindNovelty {Hledat novinku}
translate C Novelty {Novinka}
translate C NoveltyInterrupt {Hledání novinky pøeru¹eno}
translate C NoveltyNone {V této partii nebyla nalezena ¾ádná novinka}
translate C NoveltyHelp {
Scid bude hledat první tah aktuální partie, který dosáhne pozice, která se nevyskytla ve vybrané databázi ani v knihovnì zahájení ECO.
}

# Sounds configuration:
translate C SoundsFolder {Sound Files Folder} ;# ***
translate C SoundsAnnounceOptions {Move Announcement Options} ;# ***
translate C SoundsAnnounceNew {Announce new moves as they are made} ;# ***
translate C SoundsAnnounceForward {Announce moves when moving forward one move} ;# ***
translate C SoundsAnnounceBack {Announce when retracting or moving back one move} ;# ***

# Upgrading databases:
translate C Upgrading {Upgrade}
translate C ConfirmOpenNew {
Toto je starý formát (Scid 2) databáze, jen¾ není mo¾no otevøít ve Scidu 3. Verze s novým formátem (Scid 3) pøitom ji¾ byla vytvoøena.

Chcete otevøít verzi s novým formátem datábáze?
}
translate C ConfirmUpgrade {
Toto je starý formát (Scid 2) databáze. K otevøení ve Scidu 3 je nutno databázi nejprve zkonvertovat do nového formátu.

Upgrade vytvoøí novou verzi databáze; originální soubory se nebudou ani editovat, ani mazat.

Tento úkon mù¾e zabrat trochu èasu, ale je tøeba jej provést pouze jednou. Mù¾ete ho pøeru¹it, pokud bude trvat pøíli¹ dlouho.

Chcete tuto databázi upgradovat nyní?
}

# Recent files options:
translate C RecentFilesMenu {Poèet nedávných souborù v menu Soubor}
translate C RecentFilesExtra {Poèet nedávných souborù v extra podmenu}

# My Player Names options:
translate C MyPlayerNamesDescription {
Otevøe seznam se jmény preferovaných hráèù, ka¾dé jméno na jeden øádek. Zástupné znaky (tj. "?" pro jakýkoliv jeden znak, "*" pro jakoukoliv sekvenci znakù) jsou povoleny.

V¾dy, kdy¾ se natáhne partie hráèe uvedeného v seznamu, ¹achovnice v hlavním oknì se otoèí, jestli¾e je to nutné k zobrazení partie z perspektivy tohoto hráèe.
}
# ====== AI translated ======
translate C showblunderexists {zobrazit chybu Phalanxu}
# ====== AI translated ======
translate C showblundervalue {zobrazit hodnotu chyby}
# ====== AI translated ======
translate C showscore {zobrazit hodnocení}
# ====== AI translated ======
translate C coachgame {partie s trenérem}
# ====== AI translated ======
translate C configurecoachgame {Nastavit taktickou partii}
# ====== AI translated ======
translate C configuregame {Nastavit partii s UCI}
# ====== AI translated ======
translate C Phalanxengine {Motor Phalanx}
# ====== AI translated ======
translate C Coachengine {Motor trenéra}
# ====== AI translated ======
translate C difficulty {obtí¾nost}
# ====== AI translated ======
translate C hard {tì¾ká}
# ====== AI translated ======
translate C easy {lehká}
# ====== AI translated ======
translate C Playwith {Hrát za}
# ====== AI translated ======
translate C white {bílé}
# ====== AI translated ======
translate C black {èerné}
# ====== AI translated ======
translate C both {obì}
# ====== AI translated ======
translate C Play {Hrát}
# ====== AI translated ======
translate C Noblunder {®ádná chyba}
# ====== AI translated ======
translate C blunder {hrubá chyba}
# ====== AI translated ======
translate C Noinfo {-- Bez informací --}
# ====== AI translated ======
translate C moveblunderthreshold {tah je hrubá chyba, pokud je ztráta vìt¹í ne¾}
# ====== AI translated ======
translate C limitanalysis {Èas analýzy trenéra}
# ====== AI translated ======
translate C seconds {sekund}
# ====== AI translated ======
translate C Abort {Pøeru¹it}
# ====== AI translated ======
translate C Quit {Konec}
# ====== AI translated ======
translate C Resume {Pokraèovat}
# ====== AI translated ======
translate C Restart {Znovu}
# ====== AI translated ======
translate C OutOfOpening {Konec zahájení}
# ====== AI translated ======
translate C NotFollowedLine {Neodehráli jste linii}
# ====== AI translated ======
translate C DoYouWantContinue {Chcete pokraèovat?}
# ====== AI translated ======
translate C CoachIsWatching {Trenér sleduje}
# ====== AI translated ======
translate C Ponder {Pøemý¹lení na soupeøovì èase}
# ====== AI translated ======
translate C LimitELO {Omezit sílu Elo}
# ====== AI translated ======
translate C DubiousMovePlayedTakeBack {Zahrán pochybný tah, chcete ho vzít zpìt?}
# ====== AI translated ======
translate C WeakMovePlayedTakeBack {Zahrán slabý tah, chcete ho vzít zpìt?}
# ====== AI translated ======
translate C BadMovePlayedTakeBack {Zahrán ¹patný tah, chcete ho vzít zpìt?}
# ====== AI translated ======
translate C Iresign {Vzdávám}
# ====== AI translated ======
translate C yourmoveisnotgood {Vá¹ tah není dobrý}
# ====== AI translated ======
translate C EndOfVar {Konec varianty}
# ====== AI translated ======
translate C Openingtrainer {Trenér zahájení}
# ====== AI translated ======
translate C DisplayCM {Zobrazit kandidátní tahy}
# ====== AI translated ======
translate C DisplayCMValue {Zobrazit hodnotu kandidátních tahù}
# ====== AI translated ======
translate C DisplayOpeningStats {Zobrazit statistiku}
# ====== AI translated ======
translate C ShowReport {Zobrazit zprávu}
# ====== AI translated ======
translate C NumberOfGoodMovesPlayed {zahraných dobrých tahù}
# ====== AI translated ======
translate C NumberOfDubiousMovesPlayed {zahraných pochybných tahù}
# ====== AI translated ======
translate C NumberOfTimesPositionEncountered {kolikrát se pozice objevila}
# ====== AI translated ======
translate C PlayerBestMove {Povolit jen nejlep¹í tahy}
# ====== AI translated ======
translate C OpponentBestMove {Soupeø hraje nejlep¹í tahy}
# ====== AI translated ======
translate C RemoveGames {Neopakovat partii}
# ====== AI translated ======
translate C OnlyFlaggedLines {Jen oznaèené linie}
# ====== AI translated ======
translate C resetStats {Vynulovat statistiku}
# ====== AI translated ======
translate C Movesloaded {Tahy naèteny}
# ====== AI translated ======
translate C PositionsNotPlayed {Nehrané pozice}
# ====== AI translated ======
translate C PositionsPlayed {Hrané pozice}
# ====== AI translated ======
translate C Success {Úspìch}
# ====== AI translated ======
translate C DubiousMoves {Pochybné tahy}
# ====== AI translated ======
translate C NumberOfMovesPlayedNotInRepertoire {zahraných tahù mimo repertoár}
# ====== AI translated ======
translate C Repertoiretrainingconfiguration {Nastavení tréninku zahájení}
# ====== AI translated ======
translate C Loadingrepertoire {Naèítám repertoár}
# ====== AI translated ======
translate C Repertoirenotfound {Repertoár nenalezen}
# ====== AI translated ======
translate C NoRepertoireFound {Databáze repertoáru nenalezena}
# ====== AI translated ======
translate C Movenotinrepertoire {Tah není v repertoáru}
# ====== AI translated ======
translate C PositionsInRepertoire {Pozice v repertoáru}
# ====== AI translated ======
translate C OutOfRepertoire {Mimo repertoár}
# ====== AI translated ======
translate C NextGame {Dal¹í partie}
# ====== AI translated ======
# ====== AI translated ======
translate C ResetScores {Vynulovat body}
# ====== AI translated ======
translate C YourRating {Vá¹ rating}
# ====== AI translated ======
translate C LichessPuzzles {Úlohy Lichess}
# ====== AI translated ======
translate C PuzzleEasier {Lehèí}
# ====== AI translated ======
translate C PuzzleNormal {Normální}
# ====== AI translated ======
translate C PuzzleHarder {Tì¾¹í}
# ====== AI translated ======
translate C PuzzleHistory {Historie}
# ====== AI translated ======
translate C PuzzleTheme {Téma}
# ====== AI translated ======
translate C PuzzleTries {Pokusy}
# ====== AI translated ======
translate C PuzzleSolved {Úloha vyøe¹ena}
# ====== AI translated ======
translate C WrongMove {©patný tah, zkuste to znovu}
# ====== AI translated ======
translate C LoadingBase {Naèítám databázi}
# ====== AI translated ======
translate C Tactics {Taktika}
# ====== AI translated ======
translate C ShowSolution {Zobrazit øe¹ení}
# ====== AI translated ======
translate C Next {Dal¹í}
# ====== AI translated ======
translate C ResettingScore {Nuluji body}
# ====== AI translated ======
translate C LoadingGame {Naèítám partii}
# ====== AI translated ======
translate C MateFound {Mat nalezen}
# ====== AI translated ======
translate C BestSolutionNotFound {Nejlep¹í øe¹ení nenalezeno.}
# ====== AI translated ======
translate C MateNotFound {Mat nenalezen}
# ====== AI translated ======
translate C ShorterMateExists {Existuje krat¹í mat}
# ====== AI translated ======
translate C ScorePlayed {Hodnocení zahraného}
# ====== AI translated ======
translate C Expected {oèekáváno}
# ====== AI translated ======
translate C ChooseTrainingBase {Vybrat tréninkovou databázi}
# ====== AI translated ======
translate C Thinking {Pøemý¹lím}
# ====== AI translated ======
translate C AnalyzeDone {Analýza hotova}
# ====== AI translated ======
translate C WinWonGame {Dohrát cvièení}
# ====== AI translated ======
translate C Lines {Varianty}
# ====== AI translated ======
translate C ConfigureUCIengine {Nastavit motor}
# ====== AI translated ======
translate C SpecificOpening {Konkrétní zahájení}
# ====== AI translated ======
translate C ImportECO {Importovat ECO}
# ====== AI translated ======
translate C StartNewGame {Nová partie}
# ====== AI translated ======
translate C FixedLevel {Pevná úroveò}
# ====== AI translated ======
translate C Opening {Zahájení}
# ====== AI translated ======
translate C RandomLevel {Náhodná úroveò}
# ====== AI translated ======
translate C StartFromCurrentPosition {Zaèít z aktuální pozice}
# ====== AI translated ======
translate C FixedDepth {Pevná hloubka}
# ====== AI translated ======
translate C Nodes {Uzly}
# ====== AI translated ======
translate C Depth {Hloubka}
# ====== AI translated ======
translate C Time {Èas}
# ====== AI translated ======
translate C Auto {Automaticky}
# ====== AI translated ======
translate C Score {Hodnocení}
# ====== TODO To be translated ======
translate C {Score Combo} {Score Combo}
# ====== TODO To be translated ======
translate C {Time Combo} {Time Combo}
# ====== TODO To be translated ======
translate C {Time Score} {Time and Score}
# ====== AI translated ======
translate C SecondsPerMove {Sekund na tah}
# ====== AI translated ======
translate C DepthPerMove {Hloubka na tah}
# ====== AI translated ======
translate C MoveControl {Kontrola tahù}
# ====== AI translated ======
translate C TimeLabel {Èas na tah}
# ====== AI translated ======
translate C AddVars {Pøidat varianty}
# ====== AI translated ======
translate C AddScores {Pøidat hodnocení}
# ====== AI translated ======
translate C Engine {Motor}
# ====== AI translated ======
translate C TimeMode {Èasový re¾im}
# ====== AI translated ======
translate C TimeBonus {Èas + pøídavek}
# ====== AI translated ======
translate C TimeMin {min}
# ====== AI translated ======
translate C TimeSec {s}
# ====== AI translated ======
translate C AllExercisesDone {V¹echna cvièení hotova}
# ====== AI translated ======
translate C MoveOutOfBook {Tah mimo knihu}
# ====== AI translated ======
translate C LastBookMove {Poslední tah z knihy}
# ====== AI translated ======
translate C AnnotateSeveralGames {Hromadné komentování}
# ====== AI translated ======
translate C FindOpeningErrors {Jen chyby v zahájení}
# ====== AI translated ======
translate C MarkTacticalExercises {Oznaèit taktická cvièení}
# ====== AI translated ======
translate C UseBook {Pou¾ít knihu}
# ====== AI translated ======
translate C MultiPV {Více variant}
# ====== AI translated ======
translate C Hash {Pamì» hash}
# ====== AI translated ======
translate C OwnBook {Pou¾ít knihu motoru}
# ====== AI translated ======
translate C BookFile {Kniha zahájení}
# ====== AI translated ======
translate C AnnotateVariations {Zpracovat varianty}
# ====== AI translated ======
translate C AnnotateBackward {Analyzovat pozpátku}
# ====== AI translated ======
translate C AnnotateQuickPasses {Pravý klik: rychlý graf hodnocení}
# ====== AI translated ======
translate C ShortAnnotations {Krátké komentáøe}
# ====== AI translated ======
translate C addAnnotatorTag {Pøidat znaèku komentátora}
# ====== AI translated ======
translate C addAccuracyTags {Pøidat znaèky pøesnosti}
# ====== AI translated ======
translate C AddScoreToShortAnnotations {Pøidat hodnocení ke komentáøùm}
# ====== AI translated ======
translate C Export {Export}
# ====== AI translated ======
translate C BookPartiallyLoaded {Kniha naètena èásteènì}
# ====== AI translated ======
translate C AddLine {Pøidat linii}
# ====== AI translated ======
translate C RemLine {Odebrat linii}
# ====== AI translated ======
translate C Calvar {Propoèet variant}
# ====== AI translated ======
translate C ConfigureCalvar {Nastavení}
# ====== AI translated ======
translate C Reti {Rétiho hra}
# ====== AI translated ======
translate C English {Anglická hra}
# ====== AI translated ======
translate C d4Nf6Miscellaneous {1.d4 Jf6 rùzné}
# ====== AI translated ======
translate C Trompowsky {Trompowského útok}
# ====== AI translated ======
translate C Budapest {Budape¹»ský gambit}
# ====== AI translated ======
translate C OldIndian {Staroindická obrana}
# ====== AI translated ======
translate C BenkoGambit {Benkùv gambit}
# ====== AI translated ======
translate C ModernBenoni {Moderní Benoni}
# ====== AI translated ======
translate C DutchDefence {Holandská obrana}
# ====== AI translated ======
translate C Scandinavian {Skandinávská obrana}
# ====== AI translated ======
translate C AlekhineDefence {Aljechinova obrana}
# ====== AI translated ======
translate C Pirc {Pircova obrana}
# ====== AI translated ======
translate C CaroKann {Caro-Kann}
# ====== AI translated ======
translate C CaroKannAdvance {Caro-Kann, postupová varianta}
# ====== AI translated ======
translate C Sicilian {Sicilská obrana}
# ====== AI translated ======
translate C SicilianAlapin {Sicilská, Alapinova varianta}
# ====== AI translated ======
translate C SicilianClosed {Sicilská, uzavøená}
# ====== AI translated ======
translate C SicilianRauzer {Sicilská, Rauzerova varianta}
# ====== AI translated ======
translate C SicilianDragon {Sicilská, draèí varianta}
# ====== AI translated ======
translate C SicilianScheveningen {Sicilská, Scheveningen}
# ====== AI translated ======
translate C SicilianNajdorf {Sicilská, Najdorfova varianta}
# ====== AI translated ======
translate C OpenGame {Otevøené hry}
# ====== AI translated ======
translate C Vienna {Vídeòská hra}
# ====== AI translated ======
translate C KingsGambit {Královský gambit}
# ====== AI translated ======
translate C RussianGame {Ruská hra}
# ====== AI translated ======
translate C ItalianTwoKnights {Italská hra/obrana dvou jezdcù}
# ====== AI translated ======
translate C Spanish {©panìlská hra}
# ====== AI translated ======
translate C SpanishExchange {©panìlská, výmìnná varianta}
# ====== AI translated ======
translate C SpanishOpen {©panìlská, otevøená}
# ====== AI translated ======
translate C SpanishClosed {©panìlská, uzavøená}
# ====== AI translated ======
translate C FrenchDefence {Francouzská obrana}
# ====== AI translated ======
translate C FrenchAdvance {Francouzská, postupová varianta}
# ====== AI translated ======
translate C FrenchTarrasch {Francouzská, Tarraschova varianta}
# ====== AI translated ======
translate C FrenchWinawer {Francouzská, Winawerova varianta}
# ====== AI translated ======
translate C FrenchExchange {Francouzská, výmìnná varianta}
# ====== AI translated ======
translate C QueensPawn {Hry dámským pì¹cem}
# ====== AI translated ======
translate C Slav {Slovanská obrana}
# ====== AI translated ======
translate C QGA {Pøijatý dámský gambit}
# ====== AI translated ======
translate C QGD {Odmítnutý dámský gambit}
# ====== AI translated ======
translate C QGDExchange {Odmítnutý dámský gambit, výmìnná varianta}
# ====== AI translated ======
translate C SemiSlav {Poloslovanská obrana}
# ====== AI translated ======
translate C QGDwithBg5 {Odmítnutý dámský gambit se Sg5}
# ====== AI translated ======
translate C QGDOrthodox {Odmítnutý dámský gambit, ortodoxní obrana}
# ====== AI translated ======
translate C Grunfeld {Grünfeldova indická}
# ====== AI translated ======
translate C GrunfeldExchange {Grünfeldova, výmìnná varianta}
# ====== AI translated ======
translate C GrunfeldRussian {Grünfeldova, ruská varianta}
# ====== AI translated ======
translate C Catalan {Katalánská hra}
# ====== AI translated ======
translate C CatalanOpen {Katalánská, otevøená}
# ====== AI translated ======
translate C CatalanClosed {Katalánská, uzavøená}
# ====== AI translated ======
translate C QueensIndian {Dámská indická}
# ====== AI translated ======
translate C NimzoIndian {Nimcovièova indická}
# ====== AI translated ======
translate C NimzoIndianClassical {Nimcovièova indická, klasická}
# ====== AI translated ======
translate C NimzoIndianRubinstein {Nimcovièova indická, Rubinsteinova}
# ====== AI translated ======
translate C KingsIndian {Královská indická}
# ====== AI translated ======
translate C KingsIndianSamisch {Královská indická, Sämischova}
# ====== AI translated ======
translate C KingsIndianMainLine {Královská indická, hlavní varianta}
# ====== TODO To be translated ======

translate C ConfigureFics {Konfigurovat FICS}
translate C FICSLogin {Pøihlásit}
translate C FICSGuest {Pøihlásit jako host}
translate C FICSServerPort {Port serveru}
translate C FICSServerAddress {IP adresa}
translate C FICSRefresh {Obnovit}
# TODO
translate C FICSTimeseal {Timeseal}
translate C FICSTimesealPort {Port timesealu}
translate C FICSSilence {Ticho}
translate C FICSOffers {Nabídky}
# ====== AI translated ======
translate C FICSMakeOffer {Uèinit nabídku}
translate C FICSGames {Hry}
translate C FICSFindOpponent {Najít soupeøe}
translate C FICSTakeback {Vrátit tah}
translate C FICSTakeback2 {Vrátit tah 2}
translate C FICSInitTime {Poèáteèní èas (min)}
translate C FICSIncrement {Inkrement (s)}
translate C FICSRatedGame {Partie zapoèítaná do ratingu}
translate C FICSAutoColour {automatické}
translate C FICSManualConfirm {potvrdit ruènì}
translate C FICSFilterFormula {Filtrovat formulí}
# ====== AI translated ======
translate C FICSIssueSeek {Vypsat výzvu}
# ====== AI translated ======
translate C FICSAccept {Pøijmout}
# ====== AI translated ======
translate C FICSDecline {Odmítnout}
translate C FICSColour {Barva}
# ====== AI translated ======
translate C FICSSend {Odeslat}
translate C FICSConnect {Pøipojit}
# ====== AI translated ======
translate C FICSShouts {Výkøiky}
# ====== AI translated ======
translate C FICSTells {Zprávy}
# ====== AI translated ======
translate C FICSOpponent {Informace o soupeøi}
# ====== AI translated ======
translate C FICSInfo {Informace}
# ====== AI translated ======
translate C FICSDraw {Nabídnout remízu}
# ====== AI translated ======
translate C FICSRematch {Odveta}
# ====== AI translated ======
translate C FICSQuit {Ukonèit FICS}
# ====== AI translated ======
translate C FICSCensor {Cenzor}
# ====== AI translated ======
translate C Tournament {Turnaj}
# ====== AI translated ======
translate C TourConfigure {Nastavit turnaj}
# ====== AI translated ======
translate C TourEngineNum {Poèet motorù}
# ====== AI translated ======
translate C TourName {Název turnaje}
# ====== AI translated ======
translate C TourRounds {Poèet kol}
# ====== AI translated ======
translate C TourControl {Èasová kontrola na}
# ====== AI translated ======
translate C TourPer {Èas na tah}
# ====== AI translated ======
translate C TourPer2 {Èas na partii (sekundy)}
# ====== AI translated ======
translate C TourClocks {Zobrazit hodiny}
# ====== AI translated ======
translate C TourAnimate {Animovat tahy}
# ====== AI translated ======
translate C TourComments {Hodnocení motorù jako komentáøe}
# ====== AI translated ======
translate C TourShed {Rozpis partií}
# ====== AI translated ======
translate C TourPause {Pauza}
# ====== AI translated ======
translate C TourEnd {Ukonèit}
# ====== AI translated ======
translate C TourWinner {Vítìz(ové)}
# ====== AI translated ======
translate C TourGame {Partie}
# ====== AI translated ======
translate C TourMove {Tah}
# ====== AI translated ======
translate C TourBase {Základní èas}
# ====== AI translated ======
translate C TourInc {Pøídavek}
# ====== AI translated ======
translate C TourSecs {s}

translate C CCDlgConfigureWindowTitle {Konfigurovat korespondenèní ¹ach}
translate C CCDlgCGeneraloptions {Obecná nastavení}
translate C CCDlgDefaultDB {Výchozí databáze:}
translate C CCDlgInbox {Pøíchozí schránka (cesta):}
translate C CCDlgOutbox {Odchozí schránka (cesta):}
translate C CCDlgXfcc {Konfigurace Xfcc:}
translate C CCDlgExternalProtocol {Externí nástroj pro protokoly (napø. Xfcc)}
translate C CCDlgFetchTool {Stahovací nástroj:}
translate C CCDlgSendTool {Odesílací nástroj:}
translate C CCDlgEmailCommunication {E-mailová komunikace}
translate C CCDlgMailPrg {E-mailový program:}
translate C CCDlgBCCAddr {(B)CC adresa:}
translate C CCDlgMailerMode {Re¾im:}
translate C CCDlgThunderbirdEg {napø. Thunderbird, Mozilla Mail, Icedove...}
translate C CCDlgMailUrlEg {napø. Evolution}
translate C CCDlgClawsEg {napø. Sylpheed Claws}
translate C CCDlgmailxEg {napø. mailx, mutt, nail...}
translate C CCDlgAttachementPar {Parametr pøílohy:}
translate C CCDlgInternalXfcc {Pou¾ít vystavìnou podporu Xfcc}
translate C CCDlgConfirmXfcc {Potvrdit tahy}
translate C CCDlgSubjectPar {Pøedmìt:}
translate C CCDlgDeleteBoxes {Prázdná pøíchozí/odchozí schránka}
translate C CCDlgDeleteBoxesText {Opravdu chcete vyprázdnit pøíchozí a odchozí schránky pro korespondeèní ¹ach? To vy¾aduje novou synchronizaci, aby mohl být zobrazen poslední stav va¹ich partií.}
translate C CCDlgConfirmMove {Potvrdit tah}
translate C CCDlgConfirmMoveText {Pokud potvrdíte, následující tah a komentáø bude zaslán na server:}
translate C CCDlgDBGameToLong {Nekonzistentní hlavní varianta}
translate C CCDlgDBGameToLongError {Hlavní varianta v databázi je del¹í ne¾ partie v pøíchozí schránce. Jestli¾e pøíchozí schránka obsahuje aktuální partie, tj. èerstvì po synchronizaci, nìkteré tahy byly do hlavní varianty v databázi pøidány chybnì.\nV takovém pøípadì prosím zkra»te hlavní variantu do (max.) tahu\n}
translate C CCDlgStartEmail {Zaèít novou e-mailovou partii}
translate C CCDlgYourName {Va¹e jména:}
translate C CCDlgYourMail {Va¹e e-mailová adresa:}
translate C CCDlgOpponentName {Jméno soupeøe:}
translate C CCDlgOpponentMail {E-mailová adresa soupeøe:}
translate C CCDlgGameID {Identifikátor partie (jednoznaèný):}
translate C CCDlgTitNoOutbox {Scid: Odchozí schránka korespondenèního ¹achu}
translate C CCDlgTitNoInbox {Scid: Pøíchozí schránka korespondenèního ¹achu}
translate C CCDlgTitNoGames {Scid: ®ádné korespondenèní partie}
translate C CCErrInboxDir {Adresáø pøíchozí schránky korespondenèního ¹achu:}
translate C CCErrOutboxDir {Adresáø odchozí schránky korespondenèního ¹achu:}
translate C CCErrDirNotUsable {neexistuje nebo není pøístupná!\nProsím zkontrolujte a opravte nastavení.}
translate C CCErrNoGames {neobsahuje ¾ádné partie!\nNejprve je prosím stáhnìte.}
translate C CCDlgTitNoCCDB {Scid: ®ádná korespondenèní databáze.}
translate C CCErrNoCCDB {®ádná korespondenèní databáze není otevøena. Prosím otevøete nìjakou ne¾ budete pou¾ívat funkce korespondenèního ¹achu.}
translate C CCFetchBtn {Stáhnout partie ze serveru a zpracovat pøíchozí schránku}
translate C CCPrevBtn {Jít na pøedchozí partii}
translate C CCNextBtn {Jít na následující partii}
translate C CCSendBtn {Poslat tah}
translate C CCEmptyBtn {Vyprázdnit pøíchozí a odchozí schránku}
translate C CCHelpBtn {Nápovìda k ikonám a stavovým indikátorùm.\nPro obecnou nápovìdu stisknìte F1!}
translate C CCDlgServerName {Jméno serveru:}
translate C CCDlgLoginName  {Pøihla¹ovací jméno:}
translate C CCDlgPassword   {Heslo:}
translate C CCDlgURL        {URL Xfcc:}
translate C CCDlgRatingType {Typ ratingu:}
translate C CCDlgDuplicateGame {Nejednoznaèný identifikátor partie}
translate C CCDlgDuplicateGameError {Tato partie se v databázi vyskytuje více ne¾ jednou. Prosím sma¾te v¹echny duplikáty a soubor partií zhutnìte (Soubor/Údr¾ba/Zhutnit databázi).}
translate C CCDlgSortOption {Tøídìní:}
# ====== AI translated ======
translate C CCDlgListOnlyOwnMove {Jen partie, kde jsem na tahu}
translate C CCOrderClassicTxt {Místo, událost, kolo, výsledek, bílý, èerný}
translate C CCOrderMyTimeTxt {Mé hodiny}
translate C CCOrderTimePerMoveTxt {Èas na ka¾dý tah do pøí¹tí èasové kontroly}
translate C CCOrderStartDate {Poèáteèní datum}
translate C CCOrderOppTimeTxt {Soupeøovy hodiny}
translate C CCDlgConfigRelay {Konfigurovat sledování ICCF}
translate C CCDlgConfigRelayHelp {Bì¾te na stránku partií na http://www.iccf-webchess.com a zobrazte partii, která má být sledována. Pokud vidíte ¹achovnici, zkopírujte URL z prohlí¾eèe do seznamu ní¾e. Pouze jediné URL na ka¾dém øádku!\nPøíklad: http://www.iccf-webchess.com/MakeAMove.aspx?id=266452}

# ====== AI translated ======
translate C ExtHWConfigConnection {Nastavit externí hardware}
# ====== AI translated ======
translate C ExtHWPort {Port}
# ====== AI translated ======
translate C ExtHWEngineCmd {Pøíkaz motoru}
# ====== AI translated ======
translate C ExtHWEngineParam {Parametry motoru}
# ====== AI translated ======
translate C ExtHWShowButton {Zobrazit tlaèítko v hlavním oknì}
# ====== AI translated ======
translate C ExtHWHardware {Hardware}
# ====== AI translated ======
translate C ExtHWNovag {Novag Citrine}
# ====== AI translated ======
translate C ExtHWInputEngine {Input Engine}
# ====== AI translated ======
translate C ExtHWNoBoard {Bez ¹achovnice}
# ====== AI translated ======
translate C IEConsole {Konzole Input Engine}
# ====== AI translated ======
translate C IESending {Tahy odeslány pro}
# ====== AI translated ======
translate C IESynchronise {Synchronizovat}
# ====== AI translated ======
translate C IERotate {Otoèit}
# ====== AI translated ======
translate C IEUnableToStart {Nelze spustit Input Engine:}
# ====== AI translated ======
translate C DoneWithPosition {Pozice hotova}
translate C Board {©achovnice}
translate C showGameInfo {Ukázat informace o partii}
translate C autoResizeBoard {Automatická zmìna velikosti ¹achovnice}
translate C DockTop {Pøesunout nahoru}
translate C DockBottom {Pøesunout dolù}
translate C DockLeft {Pøesunout doleva}
translate C DockRight {Pøesunout doprava}
# ====== AI translated ======
translate C Undock {Uvolnit}
translate C ChangeIcon {Zmìnit ikonu}
# ====== AI translated ======
translate C More {Více}

# Drag & Drop
# ====== AI translated ======
translate C CannotOpenUri {Nelze otevøít toto URI:}
# ====== AI translated ======
translate C InvalidUri {Pøeta¾ený obsah není platný seznam URI.}
# ====== AI translated ======
translate C UriRejected {Tyto soubory byly odmítnuty:}
# ====== AI translated ======
translate C UriRejectedDetail {Zpracovat lze jen uvedené typy souborù:}
# ====== AI translated ======
translate C EmptyUriList {Pøeta¾ený obsah je prázdný.}
# ====== AI translated ======
translate C SelectionOwnerDidntRespond {Vypr¹el èas pøi pøeta¾ení: vlastník výbìru neodpovìdìl.}
# ====== AI translated ======
translate C PasteAnal {Vlo¾it analýzu}
# ====== AI translated ======
translate C SortOpcodes {Seøadit operaèní kódy}
# ====== AI translated ======
translate C AddPosition {Pøidat pozici}
# ====== AI translated ======
translate C FindPos {Najít nejhlub¹í pozici partie}
# ====== AI translated ======
translate C AnalPosition {Analyzovat pozice}
# ====== AI translated ======
translate C StripOpcodes {Odstranit operaèní kódy}
# ====== AI translated ======
translate C NoMoves {Z této pozice nejsou ¾ádné tahy}
# ====== AI translated ======
translate C CountBestMoves {Spoèítat nejlep¹í tahy}


### Formerly hard coded strings
# ====== Machine translated (AI), please check ======
# tcl/edit.tcl
translate C SetupBoard {Nastavit pozici}
translate C LeftButtonPaste {Levé tlaèítko: vlo¾it,}
translate C MiddleSelect {prostøední: vybrat,}
translate C RightButtonClear {pravé: smazat}
translate C SwapColours {Prohodit barvy}
# tcl/end.tcl
translate C UpMove {Na tahu    }
translate C SetFileExportText {Text exportu pro soubory %s}
translate C LaTeXSystemOptions {Mo¾nosti systému LaTeX}
translate C CommandForS {Pøíkaz pro %s:}
translate C ResetDefault {Obnovit výchozí}
translate C ConvertNullMovesComments {Pøevést nulové tahy na komentáøe}
translate C CharacterEncoding {Kódování znakù}
translate C PGNFile {soubor PGN}
translate C HTMLFile {soubor HTML}
translate C LaTeXFile {soubor LaTeX}
translate C AddGames {Pøidat partie do %s}
translate C CreateS {Vytvoøit %s}
translate C SaveGameList {Ulo¾it seznam partií}
translate C Default {Výchozí}
translate C SetGameInformation {Údaje o partii}
translate C ECOCode2 {Kód ECO}
translate C AsLastGame {Jako poslední partii}
translate C TextAtStart {Text na zaèátku souboru %s}
translate C TextAtEnd {Text na konci souboru %s}
# tcl/file.tcl
translate C OpeningReadOnly {Otevírám %s jen pro ètení\n}
# tcl/file/bookmark.tcl
translate C NestFolders {Vnoøit slo¾ky}
# tcl/file/epd.tcl
translate C EPDFile {Soubor EPD: %s}
translate C EPDFileHasBeen {Tento soubor EPD byl zmìnìn.\nChcete jej ulo¾it?}
translate C AnalyzeEPD {Analyzovat EPD}
translate C AnalyzingWithSecsMove {Analýza: %s (%s s/tah)}
translate C StripEPDOpcode {Odstranit operaèní kód EPD}
translate C EPDOpcodeRemovedFrom {Operaèní kód EPD k odstranìní z %s}
translate C StripEPDField {Odstranit pole EPD}
# tcl/file/finder.tcl
translate C ScidRename {Scid: pøejmenovat}
translate C NewName {Nový název}
# tcl/file/maint.tcl
translate C AllocateRatings {Pøiøadit rating}
translate C StrippingCannotUndone {Odstranìní %s nelze vrátit zpìt.}
translate C EnterTagNameValue {Zadejte název a hodnotu znaèky}
translate C ScidAddedEloRatings {   Scid pøidal %s hodnocení Elo do %s partií.\n}
translate C NameFileAlreadyCompacted {   Soubor jmen je ji¾ zhu¹tìn.\n}
translate C DoneN {   Hotovo.\n}
translate C GameFileAlreadyCompacted {   Soubor partií je ji¾ zhu¹tìn.\n}
translate C Done {Hotovo.}
translate C ReadWrite {%s (ètení/zápis)}
# tcl/file/recent.tcl
translate C NumberGamesGameHistory {Poèet partií v historii}
translate C NumberPlayersHistory {Poèet hráèù v historii}
# tcl/file/spellchk.tcl
translate C ScidSpellcheckTitle {Scid: pravopis %s}
# tcl/game.tcl
translate C ThereNoGameEmpty {  V tomto smìru není ¾ádná partie: databáze je prázdná.}
translate C ThereNoGameCurrent {  Ve filtru není v tomto smìru dal¹í partie.}
translate C GameAlreadyLoaded {  Partie %s je ji¾ naètena.}
# tcl/main.tcl
translate C Promotion {Promìna}
translate C MoveDelay {Zpo¾dìní mezi tahy}
translate C FicsWarningBoardDoesn {FICS: pozor, ¹achovnice neukazuje pozici aktuální partie}
# tcl/menus.tcl
translate C SelectUpTablebaseDirectories {Vyberte a¾ 4 slo¾ky s tabulkami koncovek:}
translate C OptionsSaved {Mo¾nosti ulo¾eny do %s}
translate C DefaultBasesCleared {Výchozí databáze vymazány}
translate C DefaultBasesNow {Výchozí databáze: %s}
# tcl/search/board.tcl
translate C CheckTest {Test ¹achu}
# tcl/search/header.tcl
translate C FIDETitle {Titul FIDE %s}
translate C ResultS {Výsledek: %s}
translate C ChooseECORange {Zvolit rozsah ECO}
translate C GameEndAny {Libovolný}
translate C GameEndCheckmate {Mat}
translate C GameEndStalemate {Pat}
# tcl/search/material.tcl
translate C QRBP {(%s = %s - %s; D=9 V=5 S=3 J=3 P=1)}
# tcl/tools/analysis.tcl
translate C SeqCount {Poèet tahù}
translate C MainPVVisualisationLength {Tahy hlavní varianty zobrazené jako sled}
translate C ColourBar {Barevný pruh}
translate C HotKey {Klávesová zkratka}
translate C MateInS {Mat v %s}
translate C MateInS2 {Mat v %s...}
translate C EngineThinkingTime {Èas na pøemý¹lení motoru}
translate C Mainboard {Hlavní ¹achovnice}
translate C ScidExeDir {Slo¾ka scid.exe}
translate C MiddleClickSeeMoves {\n\n\n     Prostøední klik zobrazí tahy\n}
translate C LoadS {Zátì¾ CPU: %s }
translate C TBHits {Zásahy TB: %s }
translate C EngineInitWait {Poèkejte nìkolik sekund, ne¾ bude motor pøipraven.\n(Pokud se analýza nezobrazí, posuòte se o tah vpøed nebo vzad.)}
translate C ConfigureEngine {Nastavit motor}
translate C BoardArrows {©ipky}
translate C BoardSequential {Sled tahù}
translate C BoardPosition {Koncová pozice}
translate C EngineLogTitle {Protokol %s}
# tcl/tools/calvar.tcl
translate C InitialThinkingTime {Poèáteèní èas na pøemý¹lení}
translate C VariationThinkingTime {Èas na pøemý¹lení na variantu}
# tcl/tools/comp.tcl
translate C STournament {Turnaj %s}
translate C SSGames {%s: %s partií}
translate C SGames {%s partií}
translate C VResult {%s - %s výsledek: %s}
# tcl/tools/correspondence.tcl
translate C CorrespondenceChessOptionsWere {Mo¾nosti korespondenèního ¹achu ulo¾eny do: %s}
# tcl/tools/email.tcl
translate C ScidEmailManager {Scid: správce e-mailu}
translate C OpponentList {Seznam soupeøù}
translate C Edit2 {Upravit...}
translate C Delete2 {Smazat...}
translate C LoadGame2 {Naèíst partii}
translate C SendEmail {Odeslat e-mail...}
translate C ReceivedToday {Pøijato dnes}
translate C SentToday {Odesláno dnes}
translate C Settings {Nastavení}
translate C SendEmailUsing {Odesílat pomocí:}
translate C SMTPServer {Server SMTP:}
translate C SendmailProcess {Proces sendmail:}
translate C EmailAddressFields {Pole e-mailové adresy:}
translate C From {Od:}
translate C EmailTimes {Èasy e-mailù pro %s}
translate C From2 {Od: }
translate C To {Komu: }
translate C Subject {Pøedmìt: }
translate C EmailMessageWasSent {E-mail byl odeslán; kopie byla pøipojena k %s}
translate C AddOpponentDetails {Pøidat soupeøe}
translate C EditOpponentDetails {Upravit soupeøe}
translate C EmailAddress {E-mailová adresa: }
translate C GameNumbers {Èísla partií: }
translate C Signature {Podpis: }
translate C ScidEmailTimes {Scid: èasy e-mailù}
translate C SendEmail2 {Odeslat e-mail pro %s}
# tcl/tools/fics.tcl
translate C ConfigureFics2 {Nastavit FICS}
translate C ScidOffersGraphDisabled {Scid: graf nabídek je bìhem partie vypnut}
translate C ScidSmovesDisabledWhile {Scid: smoves je bìhem partie vypnuto}
translate C ScidFollowDisabledWhile {Scid: follow+ je bìhem partie vypnuto}
translate C ScidFollowNeedsPlayer {Scid: follow+ vy¾aduje jméno hráèe}
translate C OffersDraw {%s nabízí remízu}
translate C FicsOffers {Nabídky FICS}
translate C SForS {%s pro %s}
translate C ExaminingGame {%s: %s - %s (prohlí¾ení partie %s)}
translate C NowExaminingGame {Prohlí¾ení partie %s}
translate C SSSGame {%s: %s - %s (partie %s: %s)}
translate C AwaitingOffer {Èekání na nabídku}
translate C SSSecs {%s (%s s)}
translate C NoOffers {®ádné nabídky}
# tcl/tools/graphs.tcl
translate C StartYear {Poèáteèní rok}
translate C SinceS {Od %s}
translate C StartELO {Poèáteèní Elo}
translate C ScoreGraph {Graf hodnocení}
translate C TimeGraphSeconds {Graf èasu (sekundy)}
# tcl/tools/import.tcl
translate C ScidImportPGNGame {Scid: importovat partii PGN}
translate C ScidImportingPGNFile {Scid: importuji soubor PGN}
translate C ImportingFile {Importuji soubor %s\n}
translate C Successfully { úspì¹nì.}
translate C Undo {Zpìt}
translate C Redo {Znovu}
translate C SelectAll {Vybrat v¹e}
translate C NImportedGame {\nImportováno partií: %s}
translate C NImportedGames {\nImportováno partií: %s}
# tcl/tools/inputengine.tcl
translate C ExternalHardwareOptionsWere {Mo¾nosti externího hardwaru ulo¾eny do: %s}
translate C StoreClock {Ulo¾it hodiny}
translate C Setup {Nastavení}
# tcl/tools/optable.tcl
translate C GeneratingReport {Vytváøení zprávy}
translate C AddOpeningReportFavorite {Pøidat zprávu o zahájení do oblíbených}
translate C EnterNamePosition {Zadejte název této pozice}
translate C ExistingFavoriteReportNames {Existující oblíbené zprávy}
translate C GenerateReports {Vytvoøit zprávy...}
translate C SelectReportType2 {Vyberte typ zprávy:}
translate C Full {Úplná}
translate C CompactNoTheoryTable {Struèná (bez tabulky teorie)}
translate C TheoryTableOnly {Jen tabulka teorie}
translate C SelectReportFileFormat {Vyberte formát souboru:}
translate C SaveReportsFolder {Ulo¾it zprávy do slo¾ky}
translate C GeneratingReports {Vytváøení zpráv}
translate C GeneratingReportsPleaseWait {Vytváøení zpráv. Èekejte prosím...}
translate C None2 {¾ádný}
# tcl/tools/preport.tcl
translate C GeneratePlayerReport {Vytvoøit zprávu o hráèi}
translate C Player2 {Hráè:}
translate C Color {Barva:}
translate C StartPosition {Výchozí pozice:}
translate C GameStart2 {Zaèátek partie}
translate C CurrentPosition {Aktuální pozice}
translate C GeneratingReportInformation {Vytváøení údajù zprávy}
translate C PlayerReportHelp {Nápovìda ke zprávì o hráèi}
# tcl/tools/sergame.tcl
translate C SWins {%s vyhrává}
# tcl/tools/tablebase.tcl
translate C NNoSummaryTablebase {\nPro tuto tabulku koncovek není souhrn.}
translate C UGamesPerMillion {    %5u partií na milion\n\n}
translate C SideLongest {Strana  Nejdel¹í   %     %     %\n}
translate C MoveMateWinDraw {na tahu   mat    Výhra Remíza Prohra\n}
translate C White2 {Bílý      }
translate C Black2 {Èerný     }
translate C MutualZugzwangs {Vzájemné nevýhody tahu: }
translate C BlackDrawsWhiteLoses { Èerný remíza, bílý prohrává: }
translate C WhoeverMovesLoses { Kdo je na tahu, prohrává: }
translate C DN {%5d\n}
translate C TrainingModeResultsHidden {\n (Tréninkový re¾im; výsledky skryty)}
translate C OnlineNoResult {Online: ¾ádný výsledek}
translate C NSelectedZugzwangPositions {\nVybrané pozice nevýhody tahu:}
translate C WonSN {Výhra   %s\n}
translate C DrawnSN {Remíza  %s\n}
translate C LossSN {Prohra  %s\n}
translate C OnlineResultNotFound {Online: výsledek nenalezen\nNeplatný FEN pro Shredder\nBílé kameny %s Èerné kameny %s\n}
translate C OnlineResultNotFound2 {Online: výsledek nenalezen\n}
translate C CursedWin {Výhra (remíza 50 tahù) %s\n}
translate C BlessedLoss {Prohra (remíza 50 tahù) %s\n}
translate C TBNoResult {®ádný výsledek}
# ====== AI translated ======
# ====== AI translated ======
translate C CloudChessdbTip {V¹echny známé tahy se ¹ancemi na výhru z chessdb.cn (asi 71 miliard pozic)}
# ====== AI translated ======
translate C CloudLichessTip {A¾ 5 variant motoru z cloudových hodnocení Lichess (asi 320 milionù pozic)}
# ====== AI translated ======
# ====== AI translated ======
translate C CloudCacheUsed {Vyu¾itá mezipamì»}
# ====== AI translated ======
translate C CloudOff {Offline, není v mezipamìti}
# ====== AI translated ======
translate C CloudArrow {©ipka pøi najetí my¹í}
# ====== AI translated ======
translate C CloudMaxAge {Obnovit mezipamì» po}
# ====== AI translated ======
translate C CloudDay {1 dni}
# ====== AI translated ======
translate C CloudDays {%d dnech}
# ====== AI translated ======
translate C CloudArrowColour {Barva ¹ipky...}
# ====== AI translated ======
translate C CloudEval {Hodn.}
# ====== AI translated ======
translate C CloudLine {Varianta}
# ====== AI translated ======
translate C CloudMove {Tah}
# ====== AI translated ======
translate C CloudScore {Skóre}
# ====== AI translated ======
translate C CloudClear {Vyprázdnit mezipamì»}
# ====== AI translated ======
translate C CloudClearAsk {Smazat v¹echny pozice pøijaté ze serverù?\nPozice dodané se Scid zùstanou.}
# ====== AI translated ======
translate C CloudOnlineTip {Ptát se serveru na pozice, které nejsou v mezipamìti}
# ====== AI translated ======
translate C CloudOnline {Online}
# ====== AI translated ======
translate C CloudCache {Mezipamì»}
# ====== AI translated ======
translate C CloudOffline {Offline/mezipamì»}
# ====== AI translated ======
translate C CloudWait {Pøipojování k serveru}
# ====== AI translated ======
translate C CloudNoConnection {Bez pøipojení}
# ====== AI translated ======
translate C CloudUnknown {Neznámá pozice}
# ====== TODO To be translated ======
translate C CloudTraining {Training: play for the side to move}
# ====== TODO To be translated ======
translate C CloudTrainingMode {Training with Lichess Masters/Games}
# ====== TODO To be translated ======
translate C CloudTrainingMost {Most frequent move}
# ====== TODO To be translated ======
translate C CloudTrainingRandom {Random, as often as played}
# ====== TODO To be translated ======
translate C CloudOutOfBook {Out of book}
# ====== TODO To be translated ======
translate C CloudBlocked {Too many requests, Lichess asks to wait a minute}
# ====== TODO To be translated ======
translate C CloudFilter {Lichess Games filter...}
# ====== TODO To be translated ======
translate C CloudDownload {Download Lichess games}
# ====== TODO To be translated ======
translate C CloudDownloadUser {Lichess user name:}
# ====== TODO To be translated ======
translate C CloudDownloadMax {Newest games (empty: all):}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate C CloudDownloadStart {Download}
# ====== TODO To be translated ======
translate C CloudDownloading {Downloading: %d KB}
# ====== TODO To be translated ======
translate C CloudDownloadNoUser {Lichess user not found}
# ====== TODO To be translated ======
translate C CloudBroadcast {Lichess broadcasts}
# ====== TODO To be translated ======
translate C CloudBroadcastMonths {Monthly databases: all official Lichess broadcasts since 2020}
# ====== TODO To be translated ======
translate C CloudBroadcastFrom {From}
# ====== TODO To be translated ======
translate C CloudBroadcastTo {to}
# ====== TODO To be translated ======
translate C CloudBroadcastTours {Tournaments}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate C CloudBroadcastName {Tournament}
# ====== TODO To be translated ======
translate C CloudBroadcastPlayers {Top players}
# ====== TODO To be translated ======
translate C CloudBroadcastGet {Download selected}
# ====== TODO To be translated ======
translate C CloudBroadcastTotal {Total: %s MB, %s games}
# ====== TODO To be translated ======
translate C CloudBroadcastSelected {Selected tournaments: %d, games: %s}
# ====== TODO To be translated ======
translate C CloudBroadcastPreview {Players}
# ====== TODO To be translated ======
translate C CloudBroadcastAllPlayers {All players}
# ====== TODO To be translated ======
translate C CloudBroadcastPerf {Performance}
# ====== TODO To be translated ======
translate C CloudBroadcastHead {# Ti Name Elo Fed Pts Perf +/-}
# ====== TODO To be translated ======
translate C CloudBroadcastAge {%d years}
# ====== TODO To be translated ======
translate C CloudBroadcastRank {Rank}
# ====== TODO To be translated ======
translate C CloudBroadcastPoints {Points}
# ====== TODO To be translated ======
translate C CloudBroadcastGamesHead {# Col Res Moves Ti Opponent Elo Fed +/-}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate C CloudBroadcastOngoing {Ongoing}
# ====== TODO To be translated ======
translate C CloudBroadcastPast {Finished}
# ====== TODO To be translated ======
translate C CloudBroadcastStandings {Standings}
# ====== TODO To be translated ======
translate C CloudBroadcastStandingsTip {The official standings of the tournament in the web browser}
# ====== TODO To be translated ======
translate C CloudBroadcastGroup {No players yet: this part has no games yet. It belongs to "%s":}
# ====== TODO To be translated ======
translate C CloudBroadcastLive {live}
# ====== TODO To be translated ======
translate C CloudBroadcastNoPlayers {Lichess has no list of players for this tournament.}
# ====== TODO To be translated ======
translate C CloudBroadcastFound {%d tournaments from Lichess}
# ====== TODO To be translated ======
translate C CloudBroadcastImport {importing}
# ====== TODO To be translated ======
translate C CloudBroadcastDone {Download finished}
# ====== TODO To be translated ======
translate C CloudBroadcastSkipped {Chess960 games left out: %d}
# ====== TODO To be translated ======
translate C CloudBroadcastZstd {The program zstd is needed to unpack the monthly databases.\nPlease install it (on Linux the package "zstd").}
# ====== TODO To be translated ======
translate C CloudDownloadReadOnly {The current database is read-only or not open.}
# ====== TODO To be translated ======
translate C CloudSpeeds {Time control}
# ====== TODO To be translated ======
translate C CloudRatings {Average rating}
# ====== TODO To be translated ======
translate C CloudRapid {Rapid}
# ====== TODO To be translated ======
translate C CloudClassical {Classical}
# ====== TODO To be translated ======
translate C CloudCorrespondence {Correspondence}
# ====== TODO To be translated ======
translate C CloudToken {Lichess token...}
# ====== TODO To be translated ======
translate C CloudNoToken {Lichess token missing}
# ====== TODO To be translated ======
translate C CloudTokenBad {Lichess token not accepted}
# ====== TODO To be translated ======
translate C CloudTokenNeeded {The Lichess opening explorer needs a free personal token. Click here to enter it.}
# ====== TODO To be translated ======
translate C CloudTokenHelp {The Lichess opening explorer only answers with a personal token.\n\n"Create token" opens the Lichess page for it (log in first).\nDo not tick any of the boxes there, just click the button at the bottom.\nThen copy the token (it starts with lip_) into this field.\n\nWithout ticked boxes, the token can only read public data.\n\nThe token also makes "Download Lichess Games" faster:\n30 instead of 20 games a second, 60 for your own games.}
# ====== TODO To be translated ======
translate C CloudTokenCreate {Create token...}
translate C WhiteDrawsBlackLoses { Bílý remíza, èerný prohrává: }
# tcl/tools/tacgame.tcl
translate C FischerChess {Fischerùv ¹ach}
translate C RandomPawns {Náhodní pì¹ci}
translate C PhalanxRandomPawns {Phalanx (náhodní pì¹ci %s)}
# tcl/tools/uci.tcl
translate C UCIConfigure {Nastavení UCI %s}
# tcl/utils/date.tcl
translate C ScidChooseDate {Scid: vybrat datum}
# tcl/utils/font.tcl
translate C ScidFont {Scid: písmo %s}
translate C Sample {Ukázka}
translate C FontStyle {Styl písma}
# tcl/utils/selectcolor.tcl
translate C PickFromScreen {Vybrat z obrazovky}
translate C BaseColours {Základní barvy}
translate C UserColours {Vlastní barvy}
translate C ColourSelectors {Výbìr barev}
# tcl/utils/sound.tcl
translate C ScidSoundOptions {Scid: mo¾nosti zvuku}
translate C ScidCouldNotFind {Scid pøi startu nena¹el zvukový balíèek Snack. Zvuk je vypnut.}
translate C PlayTickTockSound {Pøehrát tikání místo tahu}
translate C SoundSystem {Zvukový systém}
translate C SnackSoundDevice {Zvukové zaøízení Snack}
translate C SoundCommand {Pøíkaz pøehrávání}
translate C SoundNone {Bez zvuku}
translate C SoundUseCommand {Pøíkaz}
# tcl/windows/book.tcl
translate C STuning {Ladìní %s}
translate C MovesOtherBookPositions {Tahy vedoucí k jiným pozicím knihy}
# tcl/windows/eco.tcl
translate C GamesClassified {Klasifikováno %s / %s partií}
# tcl/windows/gamelist.tcl
translate C ScidMoveGame {Scid: pøejít na partii N}
translate C MoveGame {Pøejít na partii N}
translate C AddColumn {Pøidat sloupec}
translate C RemoveColumn {Odebrat sloupec}
# tcl/windows/switcher.tcl
translate C SwitcherColour {Barva pøepínaèe databází}
translate C CurrentGameColour {Barva aktuální partie}
translate C ChooseDatabaseType {Vyberte typ databáze}
translate C BaseTypeNames {{Neznámý} {Doèasná databáze} {Schránka} {Soubor PGN} {Moje partie} {Velká databáze} {Korespondenèní ¹ach} {Poèítaèový ¹ach} {Rejstøík partií} {Sbírka hráèe} {Turnaj} {Internet} {Partie velmistrù} {Partie mezinárodních mistrù} {Bleskové partie} {Taktika} {Koncovky} {Zahájení bílými} {Zahájení èernými} {Zahájení za obì barvy} {Teorie: 1.c4} {Teorie: 1.d4} {Teorie: 1.d4 d5} {Teorie: odmítnutý dámský gambit} {Teorie: slovanská} {Teorie: 1.d4 Jf6} {Teorie: 1.e4} {Teorie: sicilská} {Teorie: sicilská 1.e4 c5 2.Jf3 d6 3.d4} {Teorie: Caro-Kann} {Teorie: francouzská} {Teorie: otevøené hry}}
# tcl/windows/tree.tcl
translate C MoveComment {Komentáø k tahu}
translate C PositionComment {Komentáø k pozici}

}

### Czech help pages: removed because they are too old :( S.A.

# end of czech.tcl
