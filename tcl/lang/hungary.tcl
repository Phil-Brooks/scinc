# hungary.tcl:
# Hungarian text for menu names and status bar help messages for SCID
# Translated by: Gábor Szõts

addLanguage H Hungarian 0 iso8859-2

proc setLanguage_H {} {

# File menu:
menuText H File "Fájl" 0
menuText H FileNew "Új..." 0 {Új SCID-adatbázis létrehozása}
menuText H FileOpen "Megnyit..." 3 {Meglévõ SCID-adatbázis megnyitása}
menuText H FileClose "Bezár" 2 {Az aktív SCID-adatbázis bezárása}
menuText H FileFinder "Fájlkeresõ" 0 {Kinyitja a Fájlkeresõ ablakot.}
menuText H FileSavePgn "Save Pgn..." 0 {}
# ====== AI translated ======
menuText H FileOpenBaseAsTree "Adatbázis megnyitása faként" 21 {Adatbázis megnyitása és használata a fa ablakban}
# ====== AI translated ======
menuText H FileOpenRecentBaseAsTree "Legutóbbi megnyitása faként" 22 {Legutóbbi adatbázis megnyitása a fa ablakban}
menuText H FileBookmarks "Könyvjelzõk" 0 {Könyvjelzõmenü (gyorsbillentyû: Ctrl+B)}
menuText H FileBookmarksAdd "Új könyvjelzõ" 0 \
  {Megjelöli az aktuális játszmát és állást.}
menuText H FileBookmarksFile "Könyvjelzõ mentése" 11 \
  {Az álláshoz tartozó könyvjelzõt külön könyvtárba teszi.}
menuText H FileBookmarksEdit "Könyvjelzõk szerkesztése..." 13 \
  {Könyvjelzõk szerkesztése}
menuText H FileBookmarksList "Megjelenítés listaként" 13 \
  {A könyvjelzõk könyvtárai nem almenüként, hanem listaként jelennek meg.}
menuText H FileBookmarksSub "Megjelenítés almenüként" 13 \
  {A könyvjelzõk könyvtárai nem listaként, hanem almenüként jelennek meg.}
menuText H FileReadOnly "Írásvédelem..." 0 \
  {Az aktuális adatbázist csak olvashatóvá teszi, nehogy meg lehessen változtatni.}
menuText H FileSwitch "Adatbázisváltás" 0 \
  {Átvált egy másik megnyitott adatbázisra.}
menuText H FileExit "Kilép" 2 {Kilép SCID-bõl.}

# Edit menu:
menuText H Edit "Szerkesztés" 1
menuText H EditAdd "Új változat" 0 {Ennél a lépésnél új változatot szúr be a játszmába.}
menuText H EditPasteVar "Beillesztés változása" 0
menuText H EditDelete "Változat törlése" 9 {Töröl egy változatot ennél a lépésnél.}
# ====== AI translated ======
menuText H EditDeleteComment "Megjegyzés törlése" 11
menuText H EditFirst "Elsõ változattá tesz" 0 \
  {Elsõ helyre teszi a változatot a listán.}
menuText H EditMain "Fõváltozattá tesz" 0 \
  {A változatot fõváltozattá lépteti elõ.}
menuText H EditTrial "Változat kipróbálása" 11 \
  {Elindítja/megállítja a próbaüzemmódot, amellyel egy elgondolást lehet a táblán kipróbálni.}
menuText H EditStrip "Lecsupaszít" 2 {Eltávolítja a megjegyzéseket vagy a változatokat ebbõl a játszmából.}
# ====== AI translated ======
menuText H EditUndo "Visszavonás" 0 {Az utolsó játszmamódosítás visszavonása}
menuText H EditRedo "Redo" 0
menuText H EditStripComments "Megjegyzések" 0 \
  {Eltávolítja az összes megjegyzést és elemzést ebbõl a játszmából.}
menuText H EditStripVars "Változatok" 0 {Eltávolítja az összes változatot ebbõl a játszmából.}
menuText H EditStripBegin "Az elejétõl" 3 \
  {Levágja a játszma elejét}
menuText H EditStripEnd "A végéig" 2 \
  {Levágja a játszma végét}
menuText H EditReset "Kiüríti a Vágóasztalt" 2 \
  {Alaphelyzetbe hozza a Vágóasztalt, hogy az teljesen üres legyen.}
menuText H EditCopy "A Vágóasztalra másolja ezt a játszmát." 15 \
  {Ezt a játszmát átmásolja a Vágóasztal adatbázisba.}
menuText H EditPaste "Beilleszti az utolsó játszmát a Vágóasztalról." 0 \
  {A Vágóasztal aktív játszmáját beilleszti ide.}
menuText H EditPastePGN "A vágólap tartalmát PGN-játszmaként beilleszti" 20 \
  {A vágólap tartalmát PGN-jelölésû játszmának tekinti, és idemásolja.}
menuText H EditSetup "Kezdõállás felállítása..." 14 \
  {Felállítja a kezdõállást ehhez a játszmához.}
menuText H EditCopyBoard "Állás másolása FEN-ként" 17 \
  {Az aktuális állást FEN-jelöléssel a vágólapra másolja.}
menuText H EditCopyPGN "Állás másolása PGN" 0 {}
menuText H EditPasteBoard "Kezdõállás beillesztése" 13 \
  {Felállítja a kezdõállást kijelölt szöveg (vágólap) alapján.}

# Game menu:
menuText H Game "Játszma" 0
menuText H GameNew "Új játszma" 0 \
  {Új játszmát kezd; a változtatásokat elveti.}
menuText H GameFirst "Betölti az elsõ játszmát." 11 {Betölti az elsõ szûrt játszmát.}
menuText H GamePrev "Betölti az elõzõ játszmát." 12 {Betölti az elõzõ szûrt játszmát.}
menuText H GameReload "Ismét betölti az aktuális játszmát." 0 \
  {Újra betölti ezt a játszmát; elvet minden változtatást.}
menuText H GameNext "Betölti a következõ játszmát." 10 {Betölti a következõ szûrt játszmát.}
menuText H GameLast "Betölti az utolsó játszmát." 11 {Betölti az utolsó szûrt játszmát.}
menuText H GameRandom "Véletlenszerûen betölt egy játszmát." 0 {Véletlenszerûen betölt egy szûrt játszmát.}
menuText H GameNumber "Megadott sorszámú játszma betöltése..." 9 \
  {Betölti a sorszámmal megadott játszmát.}
menuText H GameReplace "Mentés cserével..." 7 \
  {Elmenti ezt a játszmát; felülírja a régi változatot.}
menuText H GameAdd "Mentés új játszmaként..." 0 \
  {Elmenti ezt a játszmát; új játszmát hoz létre az adatbázisban.}
menuText H GameInfo "Set Game Information" 9
menuText H GameBrowse "Böngésszen játékok" 0
menuText H GameList "Összes Játék" 0
# ====== AI translated ======
menuText H GameDelete "Játszma törlése" 8
menuText H GameDeepest "Megnyitás azonosítása" 10 \
  {Az ECO-könyvben szereplõ legnagyobb mélységig megy bele a játszmába.}
menuText H GameGotoMove "Ugrás megadott sorszámú lépéshez..." 1 \
  {Megadott sorszámú lépéshez ugrik az aktuális játszmában.}
menuText H GameNovelty "Újítás keresése..." 2 \
  {Megkeresi ebben a játszmában az elsõ olyan lépést, amely korábban nem fordult elõ.}

# Search Menu:
menuText H Search "Keresés" 0
menuText H SearchReset "Szûrõ törlése" 6 {Alaphelyzetbe hozza a szûrõt, hogy az összes játszma benne legyen.}
menuText H SearchNegate "Szûrõ negálása" 6 {Negálja a szûrõt, hogy csak a kizárt játszmák legyenek benne.}
menuText H SearchEnd "Áthelyezés Utolsó Filter" 0
menuText H SearchCurrent "Aktuális állás..." 0 {A táblán lévõ állást keresi.}
menuText H SearchHeader "Fejléc..." 0 {Keresés fejléc (játékos, esemény, stb.) alapján}
menuText H SearchMaterial "Anyag/szerkezet..." 6 {Keresés anyag vagy állásszerkezet alapján}
menuText H SearchMoves {Lépések} 0 {}
menuText H SearchUsing "Keresõfájl használata..." 0 {Keresés SearchOptions fájl használatával}
# ====== TODO To be translated ======
menuText H Cloud "Cloud" 0
# ====== TODO To be translated ======
menuText H CloudMenuDownload "Download Lichess Games..." 0 {Download the newest games of a Lichess player into the current database}
# ====== TODO To be translated ======
menuText H CloudMenuBroadcast "Lichess Broadcasts..." 8 {Download the games of tournaments that Lichess broadcasts, into the current database}
# ====== TODO To be translated ======
menuText H CloudMenuToken "Lichess Token..." 8 {Enter the personal Lichess token for the opening explorer and faster game downloads}
# ====== TODO To be translated ======
menuText H CloudMenuCacheInfo "Cache Info" 6 {How many positions are in the Cloud Database cache}
# ====== TODO To be translated ======
menuText H CloudMenuClear "Clear Cache" 0 {Delete all positions received from the servers}
# ====== TODO To be translated ======
menuText H CloudMenuHelp "Help" 0 {Help for the Cloud Database window}

# Windows menu:
menuText H Windows "Ablakok" 0
menuText H WindowsGameinfo "A jtszma adatai" 0 {Show/hide the game info panel}
menuText H WindowsComment "Megjegyzésszerkesztõ" 0 {Megnyitja/bezárja a megjegyzésszerkesztõt.}
menuText H WindowsGList "Játszmák listája" 9 {Kinyitja/becsukja a játszmák listáját mutató ablakot.}
menuText H WindowsPGN "PGN" 0 {Kinyitja/becsukja a PGN-(játszmajegyzés)-ablakot.}
menuText H WindowsCross "Versenytáblázat" 0 {Megmutatja az ehhez a játszmához tartozó verseny táblázatát.}
menuText H WindowsPList "Játékoskeresõ" 0 {Kinyitja/becsukja a játékoskeresõt.}
menuText H WindowsTmt "Versenykeresõ" 0 {Kinyitja/becsukja a versenykeresõt.}
menuText H WindowsSwitcher "Adatbázisváltó" 0 \
  {Kinyitja/becsukja az adatbázisváltó ablakot.}
menuText H WindowsMaint "Adatbázisgondozó" 9 \
  {Kinyitja/becsukja az adatbázisgondozó ablakot.}
menuText H WindowsECO "ECO-böngészõ" 0 {Kinyitja/becsukja az ECO-böngészõ ablakot.}
menuText H WindowsStats "Statisztika" 0 \
  {Kinyitja/becsukja a szûrési statisztika ablakát.}
menuText H WindowsTree "Faszerkezet" 0 {Kinyitja/becsukja a faszerkezet-ablakot.}
menuText H WindowsTB "Végjátéktáblázatok" 8 \
  {Kinyitja/becsukja a végjátéktáblázatok ablakát.}
# ====== AI translated ======
menuText H WindowsBook "Könyv ablak" 0 {A könyv ablak megnyitása/bezárása}
# ====== AI translated ======
menuText H WindowsCloud "Felhõ-adatbázis" 0 {A felhõ-adatbázis ablakának megnyitása/bezárása (chessdb.cn)}
# ====== AI translated ======
menuText H WindowsCorrChess "Levelezési ablak" 0 {A levelezési sakk ablakának megnyitása/bezárása}

# Tools menu:
menuText H Tools "Eszközök" 0
menuText H ToolsAnalysis "Elemzõ motor..." 0 \
  {Elindít/leállít egy sakkelemzõ programot.}
menuText H ToolsEmail "Levelezési sakk" 0 \
  {Kinyitja/becsukja az elektronikus sakklevelezés lebonyolítására szolgáló ablakot.}
menuText H ToolsFilterGraph "Szûrõgrafikon" 0 \
  {Kinyitja/becsukja a szûrõgrafikont mutató ablakot.}
# ====== AI translated ======
menuText H ToolsAbsFilterGraph "Abszolút szûrõgrafikon" 0 {Abszolút értékes szûrõgrafikon megnyitása/bezárása}
menuText H ToolsOpReport "Megnyitási összefoglaló" 0 \
  {Ismertetõt készít az aktuális álláshoz tartozó megnyitásról.}
menuText H ToolsTracker "Figurakövetõ"  0 {Kinyitja/becsukja a figurakövetõ ablakot.}
# ====== AI translated ======
menuText H ToolsTraining "Edzés" 0 {Edzõeszközök (taktika, megnyitások,...)}
menuText H ToolsComp "Tournament" 2 {Chess engine tournament}
# ====== AI translated ======
menuText H ToolsTacticalGame "Számítógép - Phalanx" 13 {Taktikai játszma}
# ====== AI translated ======
menuText H ToolsSeriousGame "Számítógép - UCI-motor" 13 {Játék egy UCI-motor ellen}
# ====== AI translated ======
menuText H ToolsTrainTactics {"Matt N lépésben" feladat} 1 {"Matt N lépésben" feladatok megoldása}
# ====== AI translated ======
menuText H ToolsTrainOpening "Megnyitásedzés" 9 {Repertoáredzés}
# ====== AI translated ======
menuText H ToolsTrainCalvar "Változatszámítás" 0 {Sztojko-gyakorlat}
# ====== AI translated ======
menuText H ToolsTrainFindBestMove "A legjobb lépés keresése" 2 {A legjobb lépés keresése}
# ====== AI translated ======
menuText H ToolsTrainFics "Internet (FICS)" 0 {Játék a freechess.org-on}
# ====== AI translated ======
menuText H ToolsBookTuning "Könyv hangolása" 6 {Megnyitáskönyv hangolása}
menuText H ToolsMaint "Gondozás" 0 {SCID adatbázisgondozó eszközök}
menuText H ToolsMaintWin "Adatbázisgondozó ablak" 0 \
  {Kinyitja/becsukja az SCID adatbázisgondozó ablakot.}
# ====== AI translated ======
menuText H ToolsMaintExtra "További címkék" 0 {További címkék}
menuText H ToolsMaintCompact "Adatbázis tömörítése..." 10 \
  {Eltávolítja az adatbázisból a törölt játszmákat és a használaton kívül álló neveket.}
menuText H ToolsMaintClass "Osztályba sorolás..." 0 \
  {Újra kiszámítja az összes játszma ECO-kódját.}
menuText H ToolsMaintSort "Rendezés..." 0 \
  {Rendezi az adatbázis összes játszmáját.}
menuText H ToolsMaintDelete "Ikerjátszmák törlése..." 0 \
  {Megkeresi az ikerjátszmákat, és megjelöli õket törlésre.}
menuText H ToolsMaintTwin "Ikerkeresõ ablak" 4 \
  {Kinyitja/becsukja az ikerkeresõ ablakot.}
menuText H ToolsMaintNameEditor "Névszerkesztõ" 0 \
  {Kinyitja/becsukja a névszerkesztõ ablakot.}
menuText H ToolsMaintNamePlayer "Játékosnevek ellenõrzése..." 0 \
  {A helyesírás-ellenõrzõ fájl segítségével ellenõrzi a játékosok nevét.}
menuText H ToolsMaintNameEvent "Eseménynevek ellenõrzése..." 0 \
  {A helyesírás-ellenõrzõ fájl segítségével ellenõrzi események nevét.}
menuText H ToolsMaintNameSite "Helynevek ellenõrzése..." 0 \
  {A helyesírás-ellenõrzõ fájl segítségével ellenõrzi a helyszínek nevét.}
menuText H ToolsMaintNameRound "Fordulónevek ellenõrzése..." 0 \
  {A helyesírás-ellenõrzõ fájl segítségével ellenõrzi a fordulók nevét.}
# ====== AI translated ======
menuText H ToolsMaintFixBase "Adatbázis javítása" 10 {Sérült adatbázis javításának megkísérlése}
# ====== AI translated ======
menuText H ToolsConnectHardware "Elektronikus táblák/külsõ hardver" 20 {Külsõ hardver csatlakoztatása}
# ====== AI translated ======
menuText H ToolsConnectHardwareConfigure "Beállítás" 0 {A külsõ hardver és a kapcsolat beállítása}
# ====== AI translated ======
menuText H ToolsConnectHardwareNovagCitrineConnect "Novag Citrine csatlakoztatása" 0 {Novag Citrine csatlakoztatása a Scidhez}
# ====== AI translated ======
menuText H ToolsConnectHardwareInputEngineConnect "Input Engine csatlakoztatása" 0 {Input Engine (pl. DGT-tábla) csatlakoztatása a Scidhez}
# ====== AI translated ======
menuText H ToolsPInfo "Játékosadatok" 0 {A játékosadatok ablakának megnyitása/frissítése}
menuText H ToolsPlayerReport "Összefoglaló játékosról" 0 \
    {Összefoglalót készít a játékosról}
menuText H ToolsRating "Értékszám alakulása" 0\
  {Grafikusan ábrázolja, hogyan alakult az aktuális játszma résztvevõinek értékszáma.}
menuText H ToolsScore "Eredmény alakulása" 1 {Megmutatja az eredménygrafikont.}
menuText H ToolsExpCurrent "Az aktuális játszma exportálása" 21 \
  {Szövegfájlba írja az aktuális játszmát.}
menuText H ToolsExpCurrentPGN "Exportálás PGN-fájlba..." 11 \
  {PGN-fájlba írja az aktuális játszmát.}
menuText H ToolsExpCurrentHTML "Exportálás HTML-fájlba..." 11 \
  {HTML-fájlba írja az aktuális játszmát.}
# ====== AI translated ======
menuText H ToolsExpCurrentHTMLJS "Játszma exportálása HTML-be és JavaScriptbe" 31 {Az aktuális játszma írása HTML- és JavaScript-fájlba}
menuText H ToolsExpCurrentLaTeX "Exportálás LaTeX-fájlba..." 11 \
  {LaTeX-fájlba írja az aktuális játszmát.}
# ====== AI translated ======
menuText H ToolsExpFilter "A szûrõ összes játszmájának exportálása" 8 {A szûrõ összes játszmájának írása szövegfájlba}
menuText H ToolsExpFilterPGN "Szûrõ exportálása PGN-fájlba..." 18 \
  {PGN-fájlba írja az összes szûrt játszmát.}
menuText H ToolsExpFilterHTML "Szûrõ exportálása HTML-fájlba..." 18 \
  {HTML-fájlba írja az összes szûrt játszmát.}
# ====== AI translated ======
menuText H ToolsExpFilterHTMLJS "Szûrõ exportálása HTML-be és JavaScriptbe" 29 {A szûrõ összes játszmájának írása HTML- és JavaScript-fájlba}
menuText H ToolsExpFilterLaTeX "Szûrõ exportálása LaTeX-fájlba..." 18 \
  {LaTeX-fájlba írja az összes szûrt játszmát.}
# ====== AI translated ======
menuText H ToolsExpFilterEPD "Szûrõ exportálása EPD/FEN formátumba" 18 {A szûrõ összes játszmájának írása EPD-fájlba}
# ====== AI translated ======
menuText H ToolsExpFilterGames "Játszmalista exportálása szövegként" 25 {Formázott játszmalista nyomtatása.}
menuText H ToolsImportOne "PGN-játszma importálása..." 0 \
  {PGN-formátumú játszma importálása}
menuText H ToolsImportFile "PGN-fájl importálása..." 2 \
  {PGN-fájl összes játszmájának importálása}
# ====== AI translated ======
menuText H ToolsStartEngine1 "1. motor indítása" 0 {Az 1. motor indítása}
# ====== AI translated ======
menuText H ToolsStartEngine2 "2. motor indítása" 0 {A 2. motor indítása}
# ====== AI translated ======
menuText H ToolsScreenshot "Táblakép" 5 {Képernyõkép készítése}
menuText H Play "Játék" 0
menuText H CorrespondenceChess "Levelezési sakk" 0 {Segédeszközök eMail vagy Xfcc alapú levelezési sakkhoz}
menuText H CCConfigure "Beállítások" 0 {Külsõ eszközök és alaptulajdonságok}
# ====== AI translated ======
menuText H CCConfigRelay "Játszmák követése" 9 {A követendõ játszmák beállítása}
menuText H CCOpenDB "Adatbázis megnyitása" 0 {Megnyitja az alapértelmezésû levelezési adatbázist.}
menuText H CCRetrieve "Játszmák bekérése" 0 {Játszmák lekérdezése külsõ (Xfcc-) segédeszköz útján}
menuText H CCInbox "Bejövõ postafiók feldolgozása" 7 {A SCID bejövõ postafiókjában található összes fájl feldolgozása}
menuText H CCSend "Lépés elküldése" 8 {Lépés elküldése eMail vagy külsõ (Xfcc-) segédeszköz útján}
menuText H CCResign "Feladás" 0 {Feladás (nem eMail útján)}
menuText H CCClaimDraw "Döntetlen igénylése" 10 {Lépés elküldése és döntetlen igénylése (nem eMail útján)}
menuText H CCOfferDraw "Döntetlenajánlat" 0 {Lépés elküldése és döntetlenajánlat (nem eMail útján)}
menuText H CCAcceptDraw "Döntetlenajánlat elfogadása" 17 {Döntetlenajánlat elfogadása (nem eMail útján)}
menuText H CCNewMailGame "Új eMail-es játszma" 0 {Új eMail-es játszma kezdése}
menuText H CCMailMove "Lépés elküldése" 4 {Lépés elküldése az ellenfélnek eMail útján}
menuText H CCGamePage "Játszmaoldal..." 0 {Böngészõvel jeleníti meg a játszmát.}
# ====== AI translated ======
menuText H CCEditCopy "Játszmalista másolása a vágólapra" 13 {A játszmák másolása CSV-listaként a vágólapra}

# Options menu:
menuText H Options "Beállítások" 0
menuText H OptionsBoard "Sakktábla" 0 {Sakktábla megjelenésének megváltoztatása}
# ====== AI translated ======
menuText H OptionsColour "Színek" 0 {A szövegmezõk alapszíne}
# ====== AI translated ======
menuText H OptionsBackColour "Háttér" 0 {A szövegmezõk alapértelmezett háttérszíne}
# ====== AI translated ======
menuText H OptionsBackColourGlobal "Általános" 0 {Általános háttérszín}
# ====== AI translated ======
menuText H OptionsMainLineColour "Fõváltozat színe" 0 {A fõváltozat nyilai}
# ====== AI translated ======
menuText H OptionsVarLineColour "Változat színe" 0 {A változatok nyilai}
# ====== AI translated ======
menuText H OptionsEngineLineColour "Motor színe" 0 {Motornyilak}
# ====== AI translated ======
menuText H OptionsArrows "Nyilak" 0 {Nyilak beállításai}
# ====== AI translated ======
menuText H OptionsArrowsWidth "Szélesség" 0 {A táblanyilak vastagsága}
# ====== AI translated ======
menuText H OptionsArrowsLength "Hossz" 0 {A táblanyilak hossza}
# ====== AI translated ======
menuText H OptionsArrowsEngineColour "Motornyilak" 0 {Motornyilak beállításai}
# ====== AI translated ======
menuText H OptionsArrowsEngineFixed "Normál szín" 0 {A legjobb motornyíl a motor színével, a többi szürke}
# ====== AI translated ======
menuText H OptionsArrowsEngineRelative "Közlekedési lámpa (relatív)" 19 {A nyilak színezése a legjobb változathoz mért értékvesztés szerint: zöld, sárga, narancs, piros}
# ====== AI translated ======
menuText H OptionsArrowsEngineAbsolute "Közlekedési lámpa (abszolút)" 19 {A nyilak színezése abszolút értékelés szerint, mint a MultiPV színsáv}
# ====== AI translated ======
menuText H OptionsArrowsEngineChange "Szín módosítása..." 5 {A motornyilak színének kiválasztása}
# ====== AI translated ======
menuText H OptionsArrowsEngineLabelsOff "Felirat: nincs" 9 {Nincsenek számok a motornyilakon}
# ====== AI translated ======
menuText H OptionsArrowsEngineLabelsPV "Felirat: sorrend" 9 {A MultiPV-sorrend mutatása minden nyílon}
# ====== AI translated ======
menuText H OptionsArrowsEngineLabelsDiff "Felirat: különbség" 9 {A legjobb változathoz mért értékkülönbség minden nyílon}
# ====== AI translated ======
menuText H OptionsArrowsEngineLabelsScore "Felirat: értékelés" 9 {A motor értékelése gyalogtizedben minden nyílon}
# ====== AI translated ======
menuText H OptionsArrowsEngineThick "Vastagabb nyilak a jobb változatokhoz" 0 {A jobb változatok rajzolása vastagabb nyilakkal}
# ====== TODO To be translated ======
# ====== AI translated ======
menuText H OptionsRowColour "Sorok" 2 {A fa/könyv sorainak alapszíne}
# ====== AI translated ======
menuText H OptionsHighlightColour "Kiemelés" 0 {A szövegkiemelés alapszíne}
# ====== AI translated ======
menuText H OptionsSwitcherColour "Adatbázisváltó" 0 {Az adatbázisváltó alapszíne}
# ====== AI translated ======
menuText H OptionsProgressColour "Folyamatjelzõ" 0 {A folyamatjelzõ alapszíne}
# ====== AI translated ======
menuText H OptionsScoreColour "Az értékelési grafikon színe" 14
# ====== AI translated ======
menuText H OptionsScoreBarColour "Aktuális lépés a grafikonon" 0
menuText H OptionsNames "Játékosnevek..." 0 {Játékosnevek átszerkesztése}
menuText H OptionsExport "Exportálás" 1 {Exportálási beállítások változtatása}
menuText H OptionsFonts "Karakterkészlet" 0 {Karakterkészlet változtatása}
menuText H OptionsFontsRegular "Szokásos" 0 {A szokásos karakterkészlet változtatása}
menuText H OptionsFontsMenu "Menü" 0 {A menük karakterkészletének a változtatása}
menuText H OptionsFontsSmall "Kisbetûs" 0 {A kisbetûs karakterkészlet változtatása}
menuText H OptionsFontsFixed "Rögzített" 0 {A rögzített szélességû karakterkészlet változtatása}
# ====== AI translated ======
menuText H OptionsEvalbar "Értékelõsáv" 0 {Az értékelõsáv beállításai}
menuText H OptionsGInfo "Játszmainformáció" 0 {Játszmainformáció változtatása}
menuText H OptionsFics "FICS" 0
menuText H OptionsFicsAuto "Autopromote Királyno" 0
# ====== AI translated ======
menuText H OptionsFicsClk "Óraidõk mentése" 3
# ====== AI translated ======
menuText H OptionsFicsColour "Szövegszín" 6
# ====== AI translated ======
menuText H OptionsFicsSize "Táblaméret" 5
# ====== AI translated ======
menuText H OptionsFicsButtons "Felhasználói gombok" 0
# ====== AI translated ======
menuText H OptionsFicsCommands "Indítóparancsok" 0
# ====== AI translated ======
menuText H OptionsFicsNoRes "Eredmények nélkül" 0
# ====== AI translated ======
menuText H OptionsFicsNoReq "Kérések nélkül" 0
# ====== AI translated ======
menuText H OptionsFicsPremove "Elõlépés engedélyezése" 0
# ====== AI translated ======
menuText H OptionsEvalMain "Fõtábla" 0
# ====== AI translated ======
menuText H OptionsEvalBrowser "Játszmanézegetõk" 0
# ====== AI translated ======
menuText H OptionsEvalFics "FICS-táblák" 0
# ====== AI translated ======
menuText H OptionsEvalTime "Értékelési idõ" 11 {A gyors elemzés ideje}
# ====== AI translated ======
menuText H OptionsEvalScale "Skála" 1 {Az értékelõsáv skálája}
# ====== AI translated ======
menuText H OptionsEvalTicks "Beosztás mutatása" 9
# ====== AI translated ======
menuText H OptionsEvalLog "Logaritmikus értékelés" 0
menuText H OptionsLanguage "Nyelv" 0 {A menü nyelvének kiválasztása}
# ====== AI translated ======
menuText H OptionsMovesTranslatePieces "Figurák fordítása" 8 {A figurák kezdõbetûjének fordítása}
# ====== AI translated ======
menuText H OptionsMovesHighlightLastMove "Az utolsó lépés kiemelése" 3 {Az utolsó lépés kiemelése}
# ====== AI translated ======
menuText H OptionsMovesHighlightLastMoveDisplay "Mutatás" 0 {Az utolsó lépés kiemelésének mutatása}
# ====== AI translated ======
menuText H OptionsMovesHighlightLastMoveWidth "Vastagság" 0 {A vonal vastagsága}
# ====== AI translated ======
menuText H OptionsMovesHighlightLastMoveColor "Szín választása" 5 {A vonal színe}
# ====== AI translated ======
menuText H OptionsMovesColorSelected "Kijelölt mezõ színe" 9 {Lépés színe}
menuText H OptionsMoves "Lépések" 0 {Lépések bevitelének beállításai}
menuText H OptionsMovesAsk "Lépés cseréje elõtt rákérdez." 6 \
  {Mielõtt átírna egy meglevõ lépést, rákérdez.}
menuText H OptionsMovesAnimate "Megelevenítés ideje" 0 \
  {Beállítja az idõt lépések megelevenítéséhez.}
menuText H OptionsMovesDelay "Automatikus visszajátszás késleltetése..." 0 \
  {Beállítja a késleltetést automatikus visszajátszáshoz.}
menuText H OptionsMovesCoord "Lépés megadása koordinátákkal" 15 \
  {Koordinátákkal megadott lépést ("g1f3") is elfogad.}
# ====== AI translated ======
menuText H OptionsMovesSuggest "Javasolt lépések mutatása" 9 {Lépésjavaslat be/ki}
# ====== AI translated ======
menuText H OptionsShowVarPopup "Változatablak mutatása" 8 {A változatválasztó ablak be/ki}
# ====== AI translated ======
menuText H OptionsMovesSpace "Szóköz a lépésszám után" 0 {Szóköz beszúrása a lépésszám után}
menuText H OptionsMovesKey "Billentyû-kiegészítés" 0 \
  {Be/kikapcsolja a billentyûzettel részlegesen bevitt lépések automatikus kiegészítését.}
menuText H OptionsMovesShowVarArrows "Show Variation Colour" 0 {Turn on/off arrows showing moves in variations}
menuText H OptionsNumbers "Számformátum" 1 {Számformátum kiválasztása}
menuText H OptionsStartup "Indítás" 0 {Az indításkor kinyitandó ablakok kiválasztása}
menuText H OptionsTheme "Téma" 0 {A program megjelenésének megváltoztatása}
menuText H OptionsWindows "Ablakok" 0 {Ablakbeállítások}
menuText H OptionsWindowsIconify "Automatikus ikonizálás" 12 \
  {A fõ ablak ikonizálásakor az összes többit is ikonizálja.}
menuText H OptionsWindowsRaise "Automatikus elõhozás" 12 \
  {Elõhoz bizonyos ablakokat (pl. elõrehaladás-sávokat), amikor el vannak takarva.}
menuText H OptionsSounds "Hangok..." 3 {Lépéseket bejelentõ hangok definiálása}
menuText H OptionsWindowsDock "Ablakok helyhez rögzítése" 8 {Dock windows}
menuText H OptionsWindowsSaveLayout "Elrendezés mentése" 11 {Ablakelrendezés mentése}
menuText H OptionsWindowsRestoreLayout "Elrendezés visszaállítása" 11 {Ablakelrendezés visszaállítása}
menuText H OptionsWindowsShowGameInfo "Játszmainformáció" 0 {Játszma adatainak megjelenítése ablakban}
menuText H OptionsWindowsAutoLoadLayout "Az elsõ elrendezés automatikus betöltése" 19 {Induláskor automatikusan betölti az elsõ ablakelrendezést.}
# todo
menuText H OptionsWindowsAutoResize "Auto resize board" 0 {}
# ====== AI translated ======
menuText H OptionsWindowsFullScreen "Teljes képernyõ" 0 {Teljes képernyõs mód be/ki}
menuText H OptionsToolbar "Eszköztár" 0 {A fõ ablak eszköztárának összeállítása}
menuText H OptionsECO "ECO-fájl betöltése..." 2 {Betölti az ECO-osztályozó fájlt.}
menuText H OptionsSpell "Helyesírás-ellenõrzõ fájl betöltése..." 0 \
  {Betölti a helyesírás-ellenõrzõ fájlt.}
menuText H OptionsTable "Végjátéktáblázatok könyvtára..." 0 \
  {Végjátéktáblázat-fájl kiválasztása; a könyvtárban levõ összes végjátéktáblázatot használatba veszi.}
menuText H OptionsRecent "Aktuális fájlok..." 3 \
  {A Fájl menüben megjelenített aktuális fájlok számának megváltoztatása}
# ====== AI translated ======
menuText H OptionsBooksDir "Könyvek mappája" 0 {A megnyitáskönyvek mappájának beállítása}
# ====== AI translated ======
menuText H OptionsTacticsBasesDir "Adatbázisok mappája" 0 {A taktikai (edzõ) adatbázisok mappájának beállítása}
# ====== AI translated ======
menuText H OptionsInformant "Informátor-értékek beállítása" 0
menuText H OptionsSave "Beállítások mentése" 12 \
  "Minden beállítható értéket elment a $::optionsFile fájlba."
# ====== AI translated ======
menuText H OptionsSaveBases "Adatbázisok mentése alapértelmezettként" 20
menuText H OptionsAutoSave "Beállítások automatikus mentése kilépéskor." 0 \
  {Automatikusan elment minden beállítást, amikor kilépsz SCID-bõl.}

# Help menu:
menuText H Help "Segítség" 0
menuText H HelpContents "Tartalomjegyzék" 0 {Megjeleníti a tartalomjegyzéket}
menuText H HelpIndex "Tárgymutató" 0 {Megjeleníti a tárgymutatót}
menuText H HelpGuide "Rövid ismertetõ" 0 {Rövid ismertetõt nyújt a program használatáról.}
menuText H HelpHints "Kérdés-felelet" 0 {Néhány hasznos tanács}
menuText H HelpContact "Címek" 0 {Fontosabb internetcímek}
menuText H HelpTip "A nap tippje" 2 {Hasznos tipp SCID használatához}
menuText H HelpStartup "Induló ablak" 0 {A program indításakor megjelenõ ablak}
menuText H HelpAbout "SCID-rõl" 0 {Tájékoztatás SCID-rõl}

# Game info box popup menu:
menuText H GInfoHideNext "Elrejti a következõ lépést." 0
# ====== AI translated ======
menuText H GInfoShow "Lépésen lévõ fél" 0
# ====== AI translated ======
menuText H GInfoCoords "Koordináták be/ki" 0
menuText H GInfoMaterial "Mutatja az anyagi helyzetet" 11
menuText H GInfoFEN "FEN-formátum megmutatása" 0
menuText H GInfoMarks "Mutatja a színes mezõket és nyilakat." 10
menuText H GInfoWrap "Hosszú sorok tördelése" 0
menuText H GInfoFullComment "A teljes kommentárt megmutatja." 9
menuText H GInfoPhotos "Mutatja a fényképeket" 1
menuText H GInfoTBNothing "Végjátéktáblázatok: nincs információ" 20
menuText H GInfoTBResult "Végjátéktáblázatok: csak eredmény" 25
menuText H GInfoTBAll "Végjátéktáblázatok: eredmény és a legjobb lépések" 42
menuText H GInfoDelete "Törli/helyreállítja ezt a játszmát." 0
menuText H GInfoMark "Megjelöli ezt a játszmát/megszünteti a jelölést." 0
# ====== AI translated ======
menuText H GInfoMenuBar "Menüsor" 0
# ====== AI translated ======
menuText H GInfoToolBar "Eszköztár" 0
# ====== AI translated ======
menuText H GInfoButtonBar "Gombsor" 0
# ====== AI translated ======
menuText H GInfoStatusBar "Állapotsor" 7
# ====== AI translated ======
menuText H GInfoEvalBar "Értékelõsáv" 0
# ====== AI translated ======
translate H FlipBoard {Tábla forgatása}
# ====== AI translated ======
translate H RaiseWindows {Ablakok elõtérbe}
# ====== AI translated ======
translate H AutoPlay {Automatikus lejátszás}
# ====== AI translated ======
translate H TrialMode {Próbamód}
# ====== AI translated ======
translate H KeepOpen {Nyitva marad indítás után}
# ====== AI translated ======
translate H BigIcons {Nagy ikonok}

# General buttons:
# ====== AI translated ======
translate H Apply {Alkalmaz}
translate H Back {Vissza}
translate H Browse {Browse}
translate H Cancel {Mégse}
# ====== AI translated ======
translate H Continue {Folytatás}
translate H Clear {Töröl}
translate H Close {Bezár}
translate H Contents {Contents}
translate H Defaults {Alapértékek}
translate H Delete {Töröl}
translate H Graph {Grafikon}
translate H Help {Segítség}
translate H Import {Import}
translate H Index {Tartalom}
translate H LoadGame {Játszma betöltése}
translate H BrowseGame {Játszma nézegetése}
translate H MergeGame {Játszma beolvasztása}
# ====== AI translated ======
translate H MergeGames {Játszmák egyesítése}
translate H Preview {Elõnézet}
translate H Revert {Elvet}
translate H Save {Ment}
# ====== AI translated ======
translate H DontSave {Nem menti}
translate H Search {Keres}
translate H Stop {Állj}
translate H Store {Tárol}
translate H Update {Frissít}
translate H ChangeOrient {Ablak elhelyezkedésének változtatása}
translate H ShowIcons {Show Icons} ;# ***
# ====== AI translated ======
translate H ConfirmCopy {Másolás megerõsítése}
translate H None {Nincs}
translate H First {Elsõ}
translate H Current {Aktuális}
translate H Last {Utolsó}
# ====== AI translated ======
translate H Font {Betûtípus}
# ====== AI translated ======
translate H Change {Módosítás}
# ====== AI translated ======
translate H Random {Véletlen}

# General messages:
translate H game {játszma}
translate H games {játszma}
translate H move {lépés}
translate H moves {lépés}
translate H all {mind}
translate H Yes {Igen}
translate H No {Nem}
translate H Both {Mindkettõ}
translate H King {Király}
translate H Queen {Vezér}
translate H Rook {Bástya}
translate H Bishop {Futó}
translate H Knight {Huszár}
translate H Pawn {Gyalog}
translate H White {Világos}
translate H Black {Sötét}
translate H Player {Játékos}
translate H Rating {Értékszám}
translate H RatingDiff {Értékszámkülönbség (világos - sötét)}
translate H AverageRating {Átlagos értékszám}
translate H Event {Esemény}
translate H Site {Helyszín}
translate H Country {Ország}
translate H IgnoreColors {A szín közömbös}
# ====== AI translated ======
translate H MatchEnd {Csak végállás}
translate H Date {Dátum}
translate H EventDate {Az esemény dátuma}
translate H Decade {Évtized}
translate H Year {Év}
translate H Month {Hónap}
translate H Months {január február március április május június július augusztus szeptember október november december}
translate H Days {vasárnap hétfõ kedd szerda csütörtök péntek szombat}
translate H YearToToday {Az utolsó egy évben}
translate H Result {Eredmény}
translate H Round {Forduló}
translate H Length {Hossz}
translate H ECOCode {ECO-kód}
translate H ECO {ECO}
translate H Deleted {törölt}
translate H SearchResults {A keresés eredménye}
translate H OpeningTheDatabase {Adatbázis megnyitása}
translate H Database {Adatbázis}
translate H Filter {Szûrõ}
# ====== AI translated ======
translate H Reset {Visszaállítás}
# todo
translate H IgnoreCase {Ignore Case}
translate H noGames {Nincs találat}
translate H allGames {Összes játszma}
translate H empty {üres}
translate H clipbase {vágóasztal}
translate H score {Eredmény}
translate H Start {Start}
translate H StartPos {Kezdõállás}
translate H Total {Összesen}
translate H readonly {read-only} ;# ***
# ====== AI translated ======
translate H altered {módosítva}
# ====== AI translated ======
translate H tagsDescript {További címkék (pl.: Annotator "Anand")}
# ====== AI translated ======
translate H prevTags {Az elõzõk használata}
# ====== AI translated ======
translate H value {Érték}

# Standard error messages:
translate H ErrNotOpen {Ez az adatbázis nincs megnyitva.}
translate H ErrReadOnly {Ez az adatbázis csak olvasható; nem lehet megváltoztatni.}
translate H ErrSearchInterrupted {Keresés megszakítva; az eredmények hiányosak.}

# Game information:
translate H twin {iker}
translate H deleted {törölt}
translate H comment {megjegyzés}
translate H hidden {rejtett}
translate H LastMove {Utolsó lépés}
translate H NextMove {Következõ}
translate H GameStart {Játszma eleje}
translate H LineStart {Elágazás eleje}
translate H GameEnd {Játszma vége}
translate H LineEnd {Elágazás vége}

# Player information:
translate H PInfoAll {összes játszma alapján}
translate H PInfoFilter {szûrt játszmák alapján}
translate H PInfoAgainst {Eredmények, ha az ellenfél}
translate H PInfoMostWhite {Leggyakoribb megnyitások világosként}
translate H PInfoMostBlack {Leggyakoribb megnyitások sötétként}
translate H PInfoRating {Értékszám alakulása}
translate H PInfoBio {Életrajz}
translate H PInfoEditRatings {Értékszámok átszerkesztése}
# ====== AI translated ======
translate H PinfoEditName {Név szerkesztése}
# ====== AI translated ======
translate H PinfoLookupName {Név keresése}

# Tablebase information:
translate H Draw {Döntetlen}
translate H stalemate {patt}
# ====== AI translated ======
translate H checkmate {matt}
translate H withAllMoves {az összes lépéssel}
translate H withAllButOneMove {egy híján az összes lépéssel}
translate H with {with}
translate H only {csak}
translate H lose {veszítenek}
translate H loses {veszít}
translate H allOthersLose {minden más veszít}
translate H matesIn {mates in}
translate H longest {leghosszabb}
translate H WinningMoves {Nyerõ lépés}
translate H DrawingMoves {Döntetlenre vezetõ lépés}
translate H LosingMoves {Vesztõ lépés}
translate H UnknownMoves {Bizonytalan kimenetelû lépés}

# Tip of the day:
translate H Tip {Tipp}
translate H TipAtStartup {Tipp induláskor}

# Tree window menus:
menuText H TreeFile "Fájl" 0
menuText H TreeFileFillWithBase "Adatbázis betöltése a gyorsítótárba" 0 {Betölti a gyorsítótárba a megnyitott adatbázis összes játszmáját.}
menuText H TreeFileFillWithGame "Játszma betöltése a gyorsítótárba" 0 {Betölti a gyorsítótárba a megnyitott adatbázis aktuális játszmáját.}
menuText H TreeFileCacheInfo "Gyorsítótár-használat" 12 {Tájékoztató a gyorsítótár használatáról}
menuText H TreeFileSave "Cache-fájl mentése" 11 {Elmenti a faszerkezet-cache-fájlt (.stc)}
menuText H TreeFileFill "Cache-fájl feltöltése" 14 \
  {Feltölti a cache-fájlt gyakori megnyitásokkal.}
menuText H TreeFileBest "Legjobb játszmák listája" 0 {Megmutatja a legjobb játszmákat a fáról.}
menuText H TreeFileGraph "Grafikon" 0 {Megmutatja ennek a faágnak a grafikonját.}
menuText H TreeFileCopy "Szöveg másolása a vágólapra" 0 \
  {A kiírt statisztikai adatokat a vágólapra másolja.}
menuText H TreeFileClose "Faablak bezárása" 10 {Bezárja a faszerkezet-ablakot.}
menuText H TreeMask "Maszk" 0
menuText H TreeMaskNew "Új" 0 {Új maszk}
menuText H TreeMaskOpen "Megnyitás" 0 {Maszk megnyitása}
# ====== AI translated ======
menuText H TreeMaskOpenRecent "Legutóbbiak" 0 {Legutóbbi maszk megnyitása}
menuText H TreeMaskSave "Mentés" 5 {Maszk mentése}
menuText H TreeMaskClose "Bezárás" 0 {Maszk bezárása}
# ====== AI translated ======
menuText H TreeMaskFillWithLine "Kitöltés vonallal" 9 {A maszk kitöltése az összes elõzõ lépéssel}
menuText H TreeMaskFillWithGame "Feltöltés játszmával" 1 {Maszk feltöltése játszmával}
menuText H TreeMaskFillWithBase "Feltöltés adatbázissal" 2 {Maszk feltöltése az adatbázis összes játszmájával}
menuText H TreeMaskInfo "Információ" 0 {Az aktuális maszk fõbb adatai}
# ====== AI translated ======
menuText H TreeMaskDisplay "Maszk mutatása" 6 {A maszk adatainak mutatása faként}
# ====== AI translated ======
menuText H TreeMaskSearch "Keresés a maszkban" 0 {Keresés az aktuális maszkban}
menuText H TreeSort "Rendezés" 0
menuText H TreeSortAlpha "ABC" 0
menuText H TreeSortECO "ECO-kód" 0
menuText H TreeSortFreq "Gyakoriság" 0
menuText H TreeSortScore "Pontszám" 0
menuText H TreeOpt "Beállítások" 0
menuText H TreeOptSlowmode "Lassú üzemmód" 0 {Lassú frissítés (nagy pontosság)}
menuText H TreeOptFastmode "Gyors üzemmód" 0 {Gyors frissítés (nincsenek lépéscserék)}
menuText H TreeOptFastAndSlowmode "Gyors és lassú üzemmód" 1 {Gyors majd lassú frissítés}
# ====== AI translated ======
menuText H TreeOptMultiCore "Több mag használata" 5 {A fa számítása több processzormagon}
menuText H TreeOptStartStop "Automatikus frissítés" 0 {Átváltja a faszerkezet-ablak automatikus frissítését.}
menuText H TreeOptLock "Rögzítés" 0 {A fát az aktuális adatbázishoz köti ill. a kötést feloldja.}
menuText H TreeOptTraining "Edzés" 0 {Edzésüzemmód be- vagy kikapcsolása}
# ====== AI translated ======
menuText H TreeOptShort "Rövid nézet" 0 {Ne mutassa az Élõ-pontszámot}
menuText H TreeOptAutosave "Cache-fájl automatikus mentése" 11 \
  {A faablak bezárásakor automatikusan elmenti a cache-fájlt.}
# ====== AI translated ======
menuText H TreeOptAutomask "Maszk automatikus betöltése" 6 {A legutóbbi maszk betöltése nyitott fával.}
menuText H TreeOptCacheSize "A gyorsítótár mérete" 14 {Beállítja a gyorsítótár méretét.}
# ====== AI translated ======
menuText H TreeOptShowBar "Folyamatjelzõ mutatása" 0 {A fa folyamatjelzõjének mutatása.}
# ====== AI translated ======
menuText H TreeOptShowFrame "Gombsor mutatása" 0 {A fa gombsorának mutatása.}
# ====== AI translated ======
menuText H TreeOptSmallFont "Saját betûtípus" 6 {font_Small használata a játszmalistában.}
# ====== AI translated ======
menuText H TreeOptSortBest "Legjobb játszmák rendezése" 17 {A legjobb játszmák rendezése Élõ szerint.}
menuText H TreeHelp "Segítség" 0
menuText H TreeHelpTree "Segítség a fához" 0
menuText H TreeHelpIndex "Tartalom" 0

translate H Training {Edzés}
translate H LockTree {Rögzítés}
translate H TreeLocked {rögzítve}
translate H TreeBest {Legjobb}
translate H TreeBestGames {A fa legjobb játszmái}
# ====== AI translated ======
translate H TreeAdjust {Szûrõ igazítása}
translate H TreeTitleRow {    Lépés    Gyakoriság    Eredm   év ÁtlÉlõ Telj. Átl.  ECO}
translate H TreeTitleRowShort {    Lépés    Gyakoriság    Eredm   év}
translate H TreeTotal: {ÖSSZESEN: }
translate H DoYouWantToSaveFirst {Akarod elõbb menteni?}
translate H AddToMask {Add hozzá a maszkhoz}
translate H RemoveFromMask {Vedd ki a maszkból}
translate H AddThisMoveToMask {Add hozzá ezt a lépést a maszkhoz}
# ====== AI translated ======
translate H SearchMask {Keresés a maszkban}
# ====== AI translated ======
translate H DisplayMask {Maszk}
# ====== AI translated ======
translate H MaskShowMarkers {Jelölõk mutatása}
# ====== AI translated ======
translate H MaskShowToolTips {Tippek mutatása}
translate H Nag {NAG-kód}
translate H Marker {Jelölés}
translate H Include {Belevesz}
translate H Exclude {Kizár}
translate H MainLine {Fõváltozat}
translate H Bookmark {Könyvjelzõ}
translate H NewLine {Soremelés}
translate H ToBeVerified {Ellenõrizni kell}
translate H ToTrain {Gyakorolni kell}
translate H Dubious {Kétes}
translate H ToRemove {Törölni kell}
translate H NoMarker {Nincs jelölés}
translate H ColorMarker {Szín}
translate H WhiteMark {Fehér}
translate H GreenMark {Zöld}
translate H YellowMark {Sárga}
translate H BlueMark {Kék}
translate H RedMark {Piros}
translate H CommentMove {Lépés kommentálása}
translate H CommentPosition {Állás kommentálása}
translate H AddMoveToMaskFirst {Elõbb add hozzá a lépést a maszkhoz}
translate H OpenAMaskFileFirst {Elõbb nyiss meg egy maszkfájlt}
# ====== AI translated ======
translate H positions {állás}
translate H Moves {Lépések}

# Finder window:
menuText H FinderFile "Fájl" 0
menuText H FinderFileSubdirs "Keresés az alkönyvtárakban" 0
menuText H FinderFileClose "A fájlkeresõ bezárása" 15
menuText H FinderSort "Rendezés" 0
menuText H FinderSortType "Típus" 0
menuText H FinderSortSize "Méret" 0
menuText H FinderSortMod "Idõ" 0
menuText H FinderSortName "Név" 0
menuText H FinderSortPath "Útvonal" 0
menuText H FinderTypes "Típusok" 0
menuText H FinderTypesScid "SCID-adatbázisok" 0
menuText H FinderTypesOld "Régi formátumú SCID-adatbázisok" 5
menuText H FinderTypesPGN "PGN-fájlok" 0
menuText H FinderTypesEPD "EPD-fájlok" 0
menuText H FinderHelp "Segítség" 0
menuText H FinderHelpFinder "Segítség a fájlkeresõhöz" 0
menuText H FinderHelpIndex "Tartalom" 0
translate H FileFinder {Fájlkeresõ}
translate H FinderDir {Könyvtár}
translate H FinderDirs {Könyvtárak}
translate H FinderFiles {Fájlok}
translate H FinderUpDir {fel}
# ====== AI translated ======
translate H FinderCtxOpen {Megnyitás}
# ====== AI translated ======
translate H FinderCtxBackup {Biztonsági másolat}
# ====== AI translated ======
translate H FinderCtxCopy {Másolás}
# ====== AI translated ======
translate H FinderCtxMove {Áthelyezés}
# ====== AI translated ======
translate H FinderCtxDelete {Törlés}
# ====== AI translated ======
translate H FinderCtxRename {Átnevezés}
# ====== AI translated ======
translate H FinderDirOpen {Mappa megnyitása}

# Player finder:
menuText H PListFile "Fájl" 0
menuText H PListFileUpdate "Frissít" 0
menuText H PListFileClose "Játékoskeresõ bezárása" 16
menuText H PListSort "Rendezés" 0
menuText H PListSortName "Név" 0
menuText H PListSortElo "Élõ" 0
menuText H PListSortGames "Játszmák" 0
menuText H PListSortOldest "Legrégibb" 0
menuText H PListSortNewest "Legújabb" 3
# ====== AI translated ======
menuText H PListSortCountry "Ország" 0

# Tournament finder:
menuText H TmtFile "Fájl" 0
menuText H TmtFileUpdate "Frissít" 0
menuText H TmtFileClose "A versenykeresõ bezárása" 18
menuText H TmtSort "Rendezés" 0
menuText H TmtSortDate "Dátum" 0
menuText H TmtSortPlayers "Játékosok" 0
menuText H TmtSortGames "Játszmák" 1
menuText H TmtSortElo "Élõ" 0
menuText H TmtSortSite "Helyszín" 0
menuText H TmtSortEvent "Esemény" 0
menuText H TmtSortWinner "Gyõztes" 0
translate H TmtLimit "Lista hossza"
translate H TmtMeanElo "Legkisebb átlagos Élõ"
translate H TmtNone "Nem találtam hozzá versenyt."

# Graph windows:
menuText H GraphFile "Fájl" 0
menuText H GraphFileColor "Mentés Color PostScript-ként..." 7
menuText H GraphFileGrey "Mentés Greyscale PostScript-ként..." 7
# ====== AI translated ======
menuText H GraphFilePreview "Az elõnézet értékeléseinek hozzáadása a játszmához" 27
menuText H GraphFileClose "Ablak bezárása" 8
menuText H GraphOptions "Beállítások" 0
menuText H GraphOptionsWhite "Világos" 0
menuText H GraphOptionsBlack "Sötét" 0
# ====== AI translated ======
menuText H GraphOptionsDots "Pontok mutatása" 0
# ====== AI translated ======
menuText H GraphOptionsSpelling "Értékszámok a helyesírási fájlból" 14
# ====== AI translated ======
menuText H GraphOptionsBar "Az aktuális lépés kiemelése" 18
# ====== AI translated ======
menuText H GraphOptionsLine "Az aktuális lépés értékelése" 18
menuText H GraphOptionsBoth "Mindkettõ" 1
menuText H GraphOptionsPInfo "A játékosinformáció játékosa" 0
translate H GraphFilterTitle "Szûrõgrafikon: gyakoriság 1000 játszmánként"
# ====== AI translated ======
translate H GraphAbsFilterTitle "Játszmagyakoriság"
# ====== AI translated ======
translate H ConfigureFilter "X tengely beállítása"
# ====== AI translated ======
translate H FilterEstimate "Becslés"
# ====== AI translated ======
translate H TitleFilterGraph "Scid: szûrõgrafikon"

# Analysis window:
translate H AddVariation {Változat beszúrása}
# ====== AI translated ======
translate H AddAllVariations {Összes változat hozzáadása}
translate H AddMove {Lépés beszúrása}
translate H Annotate {Értékelõ jelekkel lát el}
# ====== AI translated ======
translate H ShowAnalysisBoard {Elemzõtábla mutatása}
# ====== AI translated ======
translate H ShowInfo {Motoradatok mutatása}
# ====== AI translated ======
translate H FinishGame {Játszma befejezése}
# ====== AI translated ======
translate H StopEngine {Motor leállítása}
# ====== AI translated ======
translate H StartEngine {Motor indítása}
# ====== AI translated ======
translate H ExcludeMove {Lépés kizárása}
# ====== AI translated ======
translate H LockEngine {Motor rögzítése az aktuális álláshoz}
translate H AnalysisCommand {Elemzésparancs}
translate H PreviousChoices {Korábbi választások}
translate H AnnotateTime {Két lépés közötti idõ másodpercben}
translate H AnnotateWhich {Változatok hozzáadása}
translate H AnnotateAll {Mindkét fél lépéseihez}
# ====== AI translated ======
translate H AnnotateAllMoves {Minden lépés}
translate H AnnotateWhite {Csak világos lépéseihez}
translate H AnnotateBlack {Csak sötét lépéseihez}
translate H AnnotateNotBest {Ha a játszmában nem a legjobbat lépték}
# ====== AI translated ======
translate H AnnotateBlundersOnly {Ha a lépés durva hiba}
# ====== AI translated ======
translate H BlundersNotBest {Durva hibák/nem a legjobb}
# ====== AI translated ======
translate H AnnotateTitle {Kommentálás beállítása}
# ====== AI translated ======
translate H AnnotateMissedMates {Elmulasztott/rövidebb mattok}
# ====== AI translated ======
translate H AnnotateEnd {A játszma végén}
translate H BlundersThreshold {Threshold}
# ====== AI translated ======
translate H ScoreFormat {Értékelés formátuma}
# ====== AI translated ======
translate H CutOff {Levágás}
translate H LowPriority {Alacsony CPU-prioritás}
# ====== AI translated ======
translate H LogEngines {Napló mérete}
# ====== AI translated ======
translate H LogName {Névvel}
# ====== AI translated ======
translate H MaxPly {Max. féllépés}
# ====== AI translated ======
translate H ClickHereToSeeMoves {Kattintson ide a lépésekhez}
# ====== AI translated ======
translate H ConfigureInformant {Informátor beállítása}
# ====== AI translated ======
translate H Informant!? {Érdekes lépés}
# ====== AI translated ======
translate H Informant? {Gyenge lépés}
# ====== AI translated ======
translate H Informant?? {Durva hiba}
# ====== AI translated ======
translate H Informant?! {Kétes lépés}
# ====== AI translated ======
translate H Informant+= {Világos kissé jobban áll}
# ====== AI translated ======
translate H Informant+/- {Világos jobban áll}
# ====== AI translated ======
translate H Informant+- {Világos döntõ elõnyben van}
# ====== AI translated ======
translate H Informant++- {A játszma megnyertnek tekinthetõ}
# ====== AI translated ======
translate H Book {Könyv}
# ====== AI translated ======
translate H OtherBook {Más lépések}
# ====== AI translated ======
translate H Alphabetical {Ábécérendben}
# ====== AI translated ======
translate H TwoBooks {Két könyv}

# Analysis Engine open dialog:
translate H EngineList {Elemzõ motorok listája}
# ====== AI translated ======
translate H EngineKey {Billentyû}
# ====== AI translated ======
translate H EngineType {Típus}
translate H EngineName {Név}
translate H EngineCmd {Parancssor}
translate H EngineArgs {Paraméterek}
translate H EngineDir {Könyvtár}
translate H EngineElo {Élõ}
translate H EngineTime {Dátum}
translate H EngineNew {Új}
translate H EngineEdit {Szerkesztés}
translate H EngineRequired {A vastagbetûs mezõk szükségesek, a többiek kihagyhatók.}

# Stats window menus:
menuText H StatsFile "Fájl" 0
menuText H StatsFilePrint "Nyomtatás fájlba..." 0
menuText H StatsFileClose "Ablak bezárása" 8
menuText H StatsOpt "Beállítások" 0

# PGN window menus:
menuText H PgnFile "Fájl" 0
menuText H PgnFileCopy "A vágólapra másolja a játszmát" 2
menuText H PgnFilePrint "Nyomtatás fájlba..." 0
menuText H PgnFileClose "PGN-ablak bezárása" 12
menuText H PgnOpt "Megjelenítés" 0
menuText H PgnOptColor "Színes szöveg" 0
menuText H PgnOptShort "Rövid (3-soros) fejléc" 0
menuText H PgnOptSymbols "Szimbólumok használata" 1
menuText H PgnOptIndentC "Megjegyzések behúzása" 0
menuText H PgnOptIndentV "Változatok behúzása" 0
menuText H PgnOptColumn "Oszlopok stílusa (soronként egy lépés)" 0
menuText H PgnOptSpace "Szóköz a lépés sorszáma után" 3
menuText H PgnOptStripMarks "Színes mezõk és nyilak kifejtése" 2
menuText H PgnOptCenter "Aktuális lépés középre" 0
menuText H PgnOptChess "Sakk darabok" 0
menuText H PgnOptScrollbar "Görgetosav" 0
menuText H PgnOptBoldMainLine "A fõváltozat lépései vastag betûvel" 21
menuText H PgnColor "Színek" 1
menuText H PgnColorHeader "Fejléc..." 0
menuText H PgnColorAnno "Értékelõ jelek..." 0
menuText H PgnColorComments "Megjegyzések..." 0
menuText H PgnColorVars "Változatok..." 0
menuText H PgnColorBackground "Háttér..." 0
# ====== AI translated ======
menuText H PgnColorMain "Fõváltozat" 0
# ====== AI translated ======
menuText H PgnColorCurrent "Aktuális lépés" 0
# ====== AI translated ======
menuText H PgnColorNextMove "Következõ lépés" 0
menuText H PgnHelp "Segítség" 0
menuText H PgnHelpPgn "Segítség PGN-hez" 9
menuText H PgnHelpIndex "Tartalom" 0
translate H PgnWindowTitle {Játszmajegyzés - %u. játszma}

# Crosstable window menus:
menuText H CrosstabFile "Fájl" 0
menuText H CrosstabFileText "Nyomtatás szövegfájlba..." 10
menuText H CrosstabFileHtml "Nyomtatás HTML-fájlba..." 10
menuText H CrosstabFileLaTeX "Nyomtatás LaTeX-fájlba..." 10
menuText H CrosstabFileClose "Ablak bezárása" 8
menuText H CrosstabEdit "Szerkesztés" 1
menuText H CrosstabEditEvent "Esemény" 0
menuText H CrosstabEditSite "Helyszín" 0
menuText H CrosstabEditDate "Dátum" 0
menuText H CrosstabOpt "Megjelenítés" 0
menuText H CrosstabOptColorPlain "Közönséges szöveg" 0
menuText H CrosstabOptColorHyper "Hypertext" 0
# ====== AI translated ======
menuText H CrosstabOptTieWin "Holtverseny gyõzelmek szerint" 12
# ====== AI translated ======
menuText H CrosstabOptTieHead "Holtverseny egymás elleni eredmény szerint" 12
# todo
menuText H CrosstabOptThreeWin "3 Points for Win" 1
menuText H CrosstabOptAges "Életkor évben" 0
menuText H CrosstabOptNats "Nemzetiség" 0
# todo
menuText H CrosstabOptTallies "Win/Loss/Draw" 0
menuText H CrosstabOptRatings "Értékszámok" 1
menuText H CrosstabOptTitles "Címek" 0
menuText H CrosstabOptBreaks "Pontszám holtverseny eldöntéséhez" 0
menuText H CrosstabOptDeleted "Törölt játszmákkal együtt" 0
menuText H CrosstabOptColors "Színek (csak svájci rendszer esetén)" 2
# ====== AI translated ======
menuText H CrosstabOptColorRows "Színes sorok" 0
# ====== AI translated ======
menuText H CrosstabOptRowsColor "Sorszín" 3 {A kereszttábla sorainak alapszíne}
menuText H CrosstabOptColumnNumbers "Számozott oszlopok (csak körmérkõzéshez)" 2
menuText H CrosstabOptGroup "Pontcsoportok" 1
menuText H CrosstabSort "Rendezés" 0
menuText H CrosstabSortName "Név" 0
menuText H CrosstabSortRating "Értékszám" 0
menuText H CrosstabSortScore "Pontszám" 0
menuText H CrosstabSortCountry "Ország" 0
# todo
menuText H CrosstabType "Format" 0
menuText H CrosstabTypeAll "Körmérkõzés" 0
menuText H CrosstabTypeSwiss "Svájci" 0
menuText H CrosstabTypeKnockout "Kieséses" 1
menuText H CrosstabTypeAuto "Találd ki!" 0
menuText H CrosstabHelp "Segítség" 0
menuText H CrosstabHelpCross "Segítség versenytáblázathoz" 0
menuText H CrosstabHelpIndex "Tartalom" 0
translate H SetFilter {Szûrõ beállítása}
translate H AddToFilter {Hozzáadja a szûrõhöz}
translate H Swiss {Svájci}
translate H Category {Kategória}

# Opening report window menus:
menuText H OprepFile "Fájl" 0
menuText H OprepFileText "Nyomtatás szövegfájlba..." 10
menuText H OprepFileHtml "Nyomtatás HTML-fájlba..." 10
menuText H OprepFileLaTeX "Nyomtatás LaTeX-fájlba..." 10
menuText H OprepFileOptions "Beállítások..." 0
menuText H OprepFileClose "Ablak bezárása" 8
menuText H OprepFavorites "Kedvencek" 0
menuText H OprepFavoritesAdd "Összefoglaló hozzáadása..." 0
menuText H OprepFavoritesEdit "Kedvencek átszerkesztése..." 0
menuText H OprepFavoritesGenerate "Összefoglaló készítése..." 0
menuText H OprepHelp "Segítség" 0
menuText H OprepHelpReport "Segítség a megnyitási összefoglalóhoz" 0
menuText H OprepHelpIndex "Tárgymutató" 0
menuText H EnableWheelmouse {Egérgörgõ bekapcsolása } 0

# Header search:
translate H HeaderSearch {Keresés fejléc alapján}
translate H EndSideToMove {Aki a játszma végén lépésre következik}
translate H GamesWithNoECO {Játszmák ECO nélkül?}
translate H GameLength {Játszmahossz}
translate H FindGamesWith {Megjelölt játszmák}
translate H StdStart {Különleges kezdés}
translate H Promotions {Gyalogátváltozások}
# ====== AI translated ======
translate H UnderPromo {Alulváltozás}
translate H Comments {Megjegyzések}
translate H Variations {Változatok}
translate H Annotations {Értékelõ jelek}
translate H DeleteFlag {Megjelölés törlése}
translate H WhiteOpFlag {Megnyitás világossal}
translate H BlackOpFlag {Megnyitás sötéttel}
translate H MiddlegameFlag {Középjáték}
translate H EndgameFlag {Végjáték}
translate H NoveltyFlag {Újítás}
translate H PawnFlag {Gyalogszerkezet}
translate H TacticsFlag {Taktika}
translate H QsideFlag {Vezérszárnyi játék}
translate H KsideFlag {Királyszárnyi játék}
translate H BrilliancyFlag {Csillogás}
translate H BlunderFlag {Elnézés}
translate H UserFlag {Felhasználó}
translate H PgnContains {Szöveg a PGN-ben}
# ====== AI translated ======
translate H PreComment {Játszma elõtti megjegyzés}
# ====== AI translated ======
translate H PostComment {Záró megjegyzés}

# Game list window:
translate H GlistNumber {Szám}
translate H GlistWhite {Világos}
translate H GlistBlack {Sötét}
translate H GlistWElo {Világos Élõje}
translate H GlistBElo {Sötét Élõje}
translate H GlistEvent {Esemény}
translate H GlistSite {Helyszín}
translate H GlistRound {Forduló}
translate H GlistDate {Dátum}
translate H GlistYear {Év}
translate H GlistEventDate {Az esemény dátuma}
translate H GlistResult {Eredmény}
translate H GlistLength {Hossz}
translate H GlistCountry {Ország}
translate H GlistECO {ECO}
translate H GlistOpening {Lépések}
translate H GlistEndMaterial {Végsõ anyagi helyzet}
translate H GlistDeleted {Törölt}
translate H GlistFlags {Megjelölések}
translate H GlistVariations {Variations}
translate H GlistComments {Megjegyzések}
translate H GlistAnnos {Értékelõ jelek}
translate H GlistStart {Kezdet}
translate H GlistGameNumber {A játszma sorszáma}
translate H GlistFindText {Szöveg keresése}
translate H GlistMoveField {Lépés}
translate H GlistEditField {Konfigurálás}
translate H GlistAddField {Hozzáad}
translate H GlistDeleteField {Eltávolít}
translate H GlistColor {Szín}
# ====== AI translated ======
translate H GlistSort {Adatbázis rendezése}
# ====== AI translated ======
translate H GlistRemoveThisGameFromFilter {Eltávolítás}
# ====== AI translated ======
translate H GlistRemoveGameAndAboveFromFilter {Minden fölötte eltávolítása}
# ====== AI translated ======
translate H GlistRemoveGameAndBelowFromFilter {Minden alatta eltávolítása}
# ====== AI translated ======
translate H GlistDeleteGame {Játszma törlése}
# ====== AI translated ======
translate H GlistDeleteAllGames {A szûrõ összes játszmájának törlése}
# ====== AI translated ======
translate H GlistUndeleteAllGames {A szûrõ összes játszmájának visszaállítása}
# ====== AI translated ======
translate H GlistAlignL {Balra igazítás}
# ====== AI translated ======
translate H GlistAlignR {Jobbra igazítás}
# ====== AI translated ======
translate H GlistAlignC {Középre igazítás}
# ====== AI translated ======
translate H GlistMoveFieldUp {Feljebb}
# ====== AI translated ======
translate H GlistMoveFieldDown {Lejjebb}
# ====== AI translated ======
translate H GlistMoveFieldFirst {Az elejére}
# ====== AI translated ======
translate H GlistMoveFieldLast {A végére}
# ====== AI translated ======
translate H GlistMoveFieldN {Az N. helyre}

# Maintenance window:
translate H DatabaseName {Az adatbázis neve:}
translate H TypeIcon {Típusikon}
translate H NumOfGames {Játszmák:}
translate H NumDeletedGames {Törölt játszmák:}
translate H NumFilterGames {Szûrt játszmák:}
translate H YearRange {Évtartomány:}
translate H RatingRange {Értékszámtartomány:}
translate H Description {Leírás}
translate H Flag {Megjelölés}
# ====== AI translated ======
translate H CustomFlags {Egyéni jelzõk}
translate H DeleteCurrent {Törli az aktuális játszmát.}
translate H DeleteFilter {Törli a szûrt játszmákat.}
translate H DeleteAll {Minden játszmát töröl.}
translate H UndeleteCurrent {Helyreállítja az aktuális játszmát.}
translate H UndeleteFilter {Helyreállítja a szûrt játszmákat.}
translate H UndeleteAll {Minden játszmát helyreállít.}
translate H DeleteTwins {Törli az ikerjátszmákat.}
translate H MarkCurrent {Megjelöli az aktuális játszmát.}
translate H MarkFilter {Megjelöli a szûrt játszmákat.}
translate H MarkAll {Minden játszmát megjelöl.}
translate H UnmarkCurrent {Eltávolítja az aktuális játszma megjelölését.}
translate H UnmarkFilter {Eltávolítja a szûrt játszmák megjelölését.}
translate H UnmarkAll {Minden játszma megjelölését eltávolítja.}
translate H Spellchecking {Helyesírás-ellenõrzés}
# ====== AI translated ======
translate H MakeCorrections {Javítások elvégzése}
# ====== AI translated ======
translate H Ambiguous {Kétértelmû}
# ====== AI translated ======
translate H Surnames {Vezetéknevek}
translate H Players {Játékosok}
translate H Events {Események}
translate H Sites {Helyszínek}
translate H Rounds {Fordulók}
translate H DatabaseOps {Adatbázismûveletek}
translate H ReclassifyGames {ECO alapján osztályozza a játszmákat.}
translate H CompactDatabase {Adatbázis tömörítése}
translate H SortDatabase {Adatbázis rendezése}
translate H AddEloRatings {Élõ-értékszámok hozzáadása}
translate H AutoloadGame {Játszmasorszám automatikus betöltése}
# ====== AI translated ======
translate H StripTags {További címkék}
#Igaz ez?
translate H StripTag {Címke eltüntetése}
# ====== AI translated ======
translate H AddTag {Címke hozzáadása}
# ====== AI translated ======
translate H CheckGames {Játszmák ellenõrzése}
translate H Cleaner {Takarító}
translate H CleanerHelp {
SCID Takarítója el fogja végezni az aktuális adatbázison az összes olyan gondozási feladatot, amelyet az alábbi listáról kijelölsz.

Az ECO-osztályozásra és az ikertörlésre vonatkozó jelenlegi beállítások akkor jutnak érvényre, ha ezeket a feladatokat is kijelölöd.
}
translate H CleanerConfirm {
Ha a Takarító már elindult, többé nem lehet megállítani!

Nagy adatbázison a kiválasztott feladatoktól és aktuális beállításaiktól függõen a mûvelet sokáig eltarthat.

Biztos, hogy neki akarsz látni a kijelölt gondozási feladatoknak?
}
# ====== AI translated ======
translate H TwinCheckUndelete {átváltáshoz)}
# ====== AI translated ======
translate H TwinCheckprevPair {Elõzõ pár}
# ====== AI translated ======
translate H TwinChecknextPair {Következõ pár}
# ====== AI translated ======
translate H TwinChecker {Ikerjátszma-ellenõrzõ}
# ====== AI translated ======
translate H TwinCheckTournament {Játszmák a versenyben:}
# ====== AI translated ======
translate H TwinCheckNoTwin {Nincs ikerjátszma  }
# ====== AI translated ======
translate H TwinCheckNoTwinfound {Ehhez a játszmához nem található ikerjátszma.\nAhhoz, hogy itt ikerjátszmák látsszanak, elõbb az "Ikerjátszmák törlése" funkciót kell használni.}
# ====== AI translated ======
translate H TwinCheckTag {Címkék megosztása...}
# ====== AI translated ======
translate H TwinCheckFound1 {A Scid $result ikerjátszmát talált}
# ====== AI translated ======
translate H TwinCheckFound2 { és törlésre jelölte õket}
# ====== AI translated ======
translate H TwinCheckNoDelete {Ebben az adatbázisban nincs törölhetõ játszma.}
# ====== AI translated ======
translate H TwinCriteria1 {Figyelem: gyenge feltételek\n}
# ====== AI translated ======
translate H TwinCriteria2 {Az "Azonos lépések" beállításnál "Nem"-et választott, ami nagyon rossz.\n\nMégis folytatja?}
# ====== AI translated ======
translate H TwinCriteria3 {Az "Azonos helyszín", "Azonos forduló" és "Azonos év" közül legalább kettõnél "Igen" legyen.\n\nMégis folytatja?}
# ====== AI translated ======
translate H TwinCriteriaConfirm {Scid: ikerjátszma-beállítások megerõsítése}
# ====== AI translated ======
translate H TwinChangeTag "A következõ címkék módosítása:\n\n"
# ====== AI translated ======
translate H AllocRatingDescription "A játékosok Élõ-pontszámának hozzáadása a játszmákhoz a helyesírási (értékszám-) fájl alapján."
# ====== AI translated ======
translate H RatingOverride "Felülírja a meglévõ értékszámokat?"
# ====== AI translated ======
translate H AddRatings "Értékszámok hozzáadása ehhez:"
# ====== AI translated ======
translate H AddedRatings {A Scid $r Élõ-pontszámot adott hozzá $g játszmához.}
# ====== AI translated ======
translate H NewSubmenu "Menü hozzáadása"

# Comment editor:
translate H AnnotationSymbols  {Értékelõ szimbólumok:}
translate H Comment {Megjegyzés:}
translate H InsertMark {Megjelölés beszúrása}
translate H InsertMarkHelp {
Megjelölés beszúrása/törlése: szín, típus, mezõ kiválasztása.
Nyíl beszúrása/törlése: Kattintás a jobb gombbal két mezõn.
}

# Nag buttons in comment editor:
translate H GoodMove {Jó lépés}
translate H PoorMove {Rossz lépés}
translate H ExcellentMove {Kitûnõ lépés}
translate H Blunder {Elnézés}
translate H InterestingMove {Érdekes lépés}
translate H DubiousMove {Kétes értékû lépés}
translate H WhiteDecisiveAdvantage {Világosnak döntõ elõnye van.}
translate H BlackDecisiveAdvantage {Sötétnek döntõ elõnye van.}
translate H WhiteClearAdvantage {Világos elõnye nyilvánvaló.}
translate H BlackClearAdvantage {Sötét elõnye nyilvánvaló.}
translate H WhiteSlightAdvantage {Világos valamivel jobban áll.}
translate H BlackSlightAdvantage {Sötét valamivel jobban áll.}
translate H Equality {Egyenlõ állás}
translate H Unclear {Tisztázatlan állás}
translate H Diagram {Diagram}

# Board search:
translate H BoardSearch {Állás keresése}
translate H FilterOperation {Elvégzendõ mûvelet az aktuális szûrõn:}
translate H FilterAnd {ÉS (Szûrõ szûkítése)}
translate H FilterOr {VAGY (Szûrõ bõvítése)}
translate H FilterIgnore {SEMMI (Szûrõ törlése)}
translate H SearchType {A keresés fajtája:}
translate H SearchBoardExact {Pontos állás (minden figura azonos mezõn)}
translate H SearchBoardPawns {Gyalogok (azonos anyag, minden gyalog azonos mezõn)}
translate H SearchBoardFiles {Vonalak (azonos anyag, minden gyalog azonos vonalon)}
translate H SearchBoardAny {Bármi (azonos anyag, gyalogok és figurák bárhol)}
# ====== AI translated ======
translate H SearchInRefDatabase { Keresés az adatbázisban }
translate H LookInVars {Változatokban is keres.}
# ====== AI translated ======
translate H CQLLabel {CQL-szkript}
# ====== AI translated ======
translate H CQLComments {Megjegyzések engedélyezése}
# ====== AI translated ======
translate H CQLStrip {Találati megjegyzések eltávolítása}
# ====== AI translated ======
translate H CQLTabMates {Matt és taktika}
# ====== AI translated ======
translate H CQLTabEndings {Végjátékok és anyag}
# ====== AI translated ======
translate H CQLChecks {Sakkok és átváltozás}
# ====== AI translated ======
translate H CQLPassed {Szabadgyalogok}
# ====== AI translated ======
translate H CQLWeakPawns {Gyaloggyengeségek}
# ====== AI translated ======
translate H CQLHeavy {Bástyák és vezérek}
# ====== AI translated ======
translate H CQLMinor {Könnyûtisztek}
# ====== AI translated ======
translate H CQLKing {Király és sáncolás}
# ====== AI translated ======
translate H CQLEndType {Azonos figurák}
# ====== AI translated ======
translate H CQLMaterial {Anyag}
# ====== AI translated ======
translate H CQLSpecial {Elméleti végjátékok}
# ====== AI translated ======
translate H CQLClear {Minden jelölés törlése}
# ====== AI translated ======
translate H CQLSearching {Keresés:}
# ====== AI translated ======
translate H CQLAnd {ÉS}
# ====== AI translated ======
translate H CQLEmpty {Elõbb jelöljön be egy építõelemet, vagy írjon CQL-lekérdezést}
# ====== AI translated ======
translate H CQLFound {Eddig talált:}
# ====== AI translated ======
translate H CQLWhiteOnly {Csak világos}
# ====== AI translated ======
translate H CQLOwnQuery {Saját CQL-lekérdezés}
# ====== AI translated ======
translate H CQLMates {Mattképek}
# ====== AI translated ======
translate H CQLTactics {Taktika}
# ====== AI translated ======
translate H CQLPawns {Gyalogok}
# ====== AI translated ======
translate H CQLPieces {Figurák}
# ====== AI translated ======
translate H CQLBothColours {Mindkét szín}
# ====== AI translated ======
translate H CQLMoves {Lépések}
# ====== AI translated ======
translate H CQLTabGame {Játszma}
# ====== AI translated ======
translate H CQLResult {Eredmény}
# ====== AI translated ======
translate H CQLToMove {Állás}
# ====== AI translated ======
translate H CQLPlayers {Játékosok és év}
# ====== AI translated ======
translate H CQLMateBy {Matt ezzel}
# ====== AI translated ======
translate H CQLPawnFork {Gyalogvilla}
# ====== AI translated ======
translate H CQLPinOnQueen {Kötés a vezérre}
# ====== AI translated ======
translate H CQLPromotion {Átváltozás}
# ====== AI translated ======
translate H CQLProtectedPassed {Védett szabadgyalog a soron}
# ====== AI translated ======
translate H CQLDoubledPawns {Dupla gyalogok a vonalon}
# ====== AI translated ======
translate H CQLBlockedIQP {Elszigetelt gyalog blokádolva (Hd5)}
# ====== AI translated ======
translate H CQLRooksOnRank {Két bástya a soron}
# ====== AI translated ======
translate H CQLDoubledRooks {Megkettõzött bástyák}
# ====== AI translated ======
translate H CQLRookOpenFile {Bástya nyílt vonalon}
# ====== AI translated ======
translate H CQLBishopPair {Futópár F+H ellen}
# ====== AI translated ======
translate H CQLKingInCentre {Király a centrumban a lépéstõl}
# ====== AI translated ======
translate H CQLKnightEnding {Huszárvégjáték (H a H ellen)}
# ====== AI translated ======
translate H CQLBishopEnding {Futóvégjáték (F a F ellen)}
# ====== AI translated ======
translate H CQLMaterialPlus {Anyagelõny legalább}
# ====== AI translated ======
translate H CQLExchangeUp {Minõségelõny}
# ====== AI translated ======
translate H CQLQueenVsRook {Vezér bástya ellen}
# ====== AI translated ======
translate H CQLRookPawnVsRook {Bástya + gyalog bástya ellen}
# ====== AI translated ======
translate H CQLResultWin {Nyert}
# ====== AI translated ======
translate H CQLResultDraw {Döntetlen}
# ====== AI translated ======
translate H CQLResultLoss {Vesztes}
# ====== AI translated ======
translate H CQLWhiteToMove {Lépésen}
# ====== AI translated ======
translate H CQLCheck {Ellenfél sakkban}
# ====== AI translated ======
translate H CQLEloBoth {Mindkét játékos Élõ-pontszáma ettõl}
# ====== AI translated ======
translate H CQLBlockadedPassed {Blokádolt szabadgyalog a soron}
# ====== AI translated ======
translate H CQLRookBehindPassed {Bástya a szabadgyalog mögött a soron}
# ====== AI translated ======
translate H CQLDoubledIsolated {Elszigetelt dupla gyalogok a vonalon}
# ====== AI translated ======
translate H CQLCarlsbad {Karlsbadi szerkezet}
# ====== AI translated ======
translate H CQLHedgehog {Sün}
# ====== AI translated ======
translate H CQLMaroczy {Maróczy-szerkezet}
# ====== AI translated ======
translate H CQLStonewall {Stonewall}
# ====== AI translated ======
translate H CQLFrenchChain {Francia, elõretolt (d4 e5)}
# ====== AI translated ======
translate H CQLRookHalfOpen {Bástya félig nyílt vonalon}
# ====== AI translated ======
translate H CQLRookOn7King {Bástya a 7., király a 8. soron}
# ====== AI translated ======
translate H CQLBishopVsKnight {1 futó 1 huszár ellen}
# ====== AI translated ======
translate H CQLFianchetto {Fianchetto (Fg2, sáncolt)}
# ====== AI translated ======
translate H CQLKingExposed {Sáncolt király g/h-gyalog nélkül}
# ====== AI translated ======
translate H CQLLongCastling {Hosszú sánc}
# ====== AI translated ======
translate H CQLTwoRooksVsQueen {Két bástya vezér ellen}
# ====== AI translated ======
translate H CQLRookBishopVsRook {Bástya + futó bástya ellen}
# ====== AI translated ======
translate H CQLBishopVsKnightEnd {1 futó 1 huszár ellen}
# ====== AI translated ======
translate H CQLRookVsPawns {Bástya gyalogok ellen}
# ====== AI translated ======
translate H CQLQueenVsPawn7 {Vezér gyalog ellen a 7. soron}
# ====== AI translated ======
translate H CQLOpposition {Királyok oppozícióban}
# ====== AI translated ======
translate H CQLEloSide {Élõ-pontszám ettõl}
# ====== AI translated ======
translate H CQLEloSideBelow {Élõ-pontszám eddig}
# ====== AI translated ======
translate H CQLEloOpponent {Ellenfél Élõ-pontszáma ettõl}
# ====== AI translated ======
translate H CQLYearFrom {Év ettõl}
# ====== AI translated ======
translate H CQLYearTo {Év eddig}
# ====== AI translated ======
translate H CQLTabStructures {Gyalogszerkezetek}
# ====== AI translated ======
translate H CQLQueenPawn {Vezérgyalog-megnyitások}
# ====== AI translated ======
translate H CQLFrenchCaro {Francia, Caro, Spanyol}
# ====== AI translated ======
translate H CQLSicilian {Szicíliai}
# ====== AI translated ======
translate H CQLIndianCentre {Indiai és centrum}
# ====== AI translated ======
translate H CQLSlav {Szláv (c4 d4/c6 d5)}
# ====== AI translated ======
translate H CQLExchangeSlav {Szláv, cserés változat}
# ====== AI translated ======
translate H CQLNimzoDoubled {Dupla c-gyalogok (c3 c4 d4)}
# ====== AI translated ======
translate H CQLBigCentre {Nagy centrum (d4 e4)}
# ====== AI translated ======
translate H CQLFrenchExchange {Francia, cserés változat}
# ====== AI translated ======
translate H CQLCaroAdvance {Caro-Kann, elõretolt változat}
# ====== AI translated ======
translate H CQLCaroClassical {Caro-Kann (d4/c6 e6)}
# ====== AI translated ======
translate H CQLClosedRuy {Spanyol (d4 e4/d6 e5)}
# ====== AI translated ======
translate H CQLRuyExchange {Spanyol, cserés változat}
# ====== AI translated ======
translate H CQLOpenSicilian {Nyílt szicíliai}
# ====== AI translated ======
translate H CQLScheveningen {Scheveningeni (d6 e6)}
# ====== AI translated ======
translate H CQLSicilianE5 {Szicíliai (d6 e5)}
# ====== AI translated ======
translate H CQLDragon {Sárkány (d6 g6)}
# ====== AI translated ======
translate H CQLKIDClosed {Királyindiai, zárt}
# ====== AI translated ======
translate H CQLModernBenoni {Modern Benoni}
# ====== AI translated ======
translate H CQLCzechBenoni {Cseh Benoni}
# ====== AI translated ======
translate H CQLOpenCentre {Nyílt centrum}
# ====== AI translated ======
translate H CQLClosedCentre {Zárt centrum}
# ====== AI translated ======
translate H CQLPawnPlay {Gyalogjáték}
# ====== AI translated ======
translate H CQLPassedOnFile {Szabadgyalog a vonalon}
# ====== AI translated ======
translate H CQLPawnRoller {Három gyalog egymás mellett a soron}
# ====== AI translated ======
translate H CQLPawnStorm {Gyalogroham g/h}
# ====== AI translated ======
translate H CQLQueensideMajority {Vezérszárnyi többség 3 a 2 ellen}
# ====== AI translated ======
translate H CQLPawnsVsPiece {Gyalogok könnyûtiszt ellen}
# ====== AI translated ======
translate H CQLArabianMate {Arab matt (B+H)}
# ====== AI translated ======
translate H CQLEpauletteMate {Epolett-matt}
# ====== AI translated ======
translate H CQLBishopsVsKnights {2 futó 2 huszár ellen}
# ====== AI translated ======
translate H CQLPawnsVsQueen {Gyalogok vezér ellen}
# ====== AI translated ======
translate H CQLRookMinorVsQueen {Bástya + könnyûtiszt vezér ellen}
# ====== AI translated ======
translate H CQLThreeMinorsVsQueen {3 könnyûtiszt vezér ellen}
# ====== AI translated ======
translate H CQLTwoMinorsVsRook {2 könnyûtiszt bástya ellen}
# ====== AI translated ======
translate H CQLBishopsVsKnightsEnd {2 futó 2 huszár ellen}
# ====== AI translated ======
translate H CQLKBNvK {Futó + huszár a király ellen}
# ====== AI translated ======
translate H CQLUnequal {Különbözõ figurák}
# ====== AI translated ======
translate H CQLCheckmate {Matt}
# ====== AI translated ======
translate H CQLBackRankMate {Alapsori matt}
# ====== AI translated ======
translate H CQLSmotheredMate {Fojtott matt}
# ====== AI translated ======
translate H CQLStalemate {Patt}
# ====== AI translated ======
translate H CQLKnightFork {Huszárvilla}
# ====== AI translated ======
translate H CQLPinDiagonal {Kötés átlón}
# ====== AI translated ======
translate H CQLPinLine {Kötés vonalon/soron}
# ====== AI translated ======
translate H CQLSkewer {Nyárs (sakkal)}
# ====== AI translated ======
translate H CQLDoubleCheck {Kettõs sakk}
# ====== AI translated ======
translate H CQLUnderpromotion {Alulváltozás}
# ====== AI translated ======
translate H CQLPassedPawn {Szabadgyalog a soron}
# ====== AI translated ======
translate H CQLConnectedPassed {Összefüggõ szabadgyalogok a sortól}
# ====== AI translated ======
translate H CQLIsolatedPawn {Elszigetelt gyalog a vonalon}
# ====== AI translated ======
translate H CQLHangingPawns {Lógó gyalogok itt}
# ====== AI translated ======
translate H CQLTripledPawns {Hármas gyalogok}
# ====== AI translated ======
translate H CQLKnightOutpost {Huszár elõretolt állásban}
# ====== AI translated ======
translate H CQLOppCastling {Ellentétes sáncok}
# ====== AI translated ======
translate H CQLKingWalk {Királyséta a sorig}
# ====== AI translated ======
translate H CQLPawnEnding {Gyalogvégjáték}
# ====== AI translated ======
translate H CQLRookEnding {Bástyavégjáték (B a B ellen)}
# ====== AI translated ======
translate H CQLQueenEnding {Vezérvégjáték (V a V ellen)}
# ====== AI translated ======
translate H CQLMinorEnding {Könnyûtiszt-végjáték}
# ====== AI translated ======
translate H CQLOppBishops {Ellentétes színû futók}
# ====== AI translated ======
translate H CQLRookVsMinor {Bástya könnyûtiszt ellen}

# Material search:
translate H MaterialSearch {Keresés anyagra}
translate H Material {Anyag}
translate H Patterns {Alakzatok}
translate H Zero {Nullázás}
translate H Any {Bármi}
translate H CurrentBoard {Aktuális állás}
translate H CommonEndings {Gyakori végjátékok}
translate H CommonPatterns {Gyakori alakzatok}
translate H MaterialDiff {Anyagkülönbség}
translate H squares {mezõk}
translate H SameColor {Azonos szín}
translate H OppColor {Ellenkezõ szín}
translate H Either {Bármelyik}
translate H MoveNumberRange {Lépéstartomány}
translate H MatchForAtLeast {Egyezzen legalább}
translate H HalfMoves {fél lépésig.}

# Common endings in material search:
translate H EndingPawns {Gyalogvégjátékok}
translate H EndingRookVsPawns {Bástya gyalog(ok) ellen}
translate H EndingRookPawnVsRook {Bástya és 1 gyalog bástya ellen}
translate H EndingRookPawnsVsRook {Bástya és gyalogok bástya ellen}
translate H EndingRooks {Bástyavégjátékok}
translate H EndingRooksPassedA {Bástyavégjátékok szabad a-gyaloggal}
translate H EndingRooksDouble {Kettõs bástyavégjátékok}
translate H EndingBishops {Futóvégjátékok}
translate H EndingBishopVsKnight {Futó huszár ellen}
translate H EndingKnights {Huszárvégjátékok}
translate H EndingQueens {Vezérvégjátékok}
translate H EndingQueenPawnVsQueen {Vezér és 1 gyalog vezér ellen}
translate H BishopPairVsKnightPair {Futópár huszárpár ellen a középjátékban}

# Common patterns in material search:
translate H PatternWhiteIQP {Izolált világos vezérgyalog}
translate H PatternWhiteIQPBreakE6 {d4-d5 áttörés e6 ellen}
translate H PatternWhiteIQPBreakC6 {d4-d5 áttörés c6 ellen}
translate H PatternBlackIQP {Izolált sötét vezérgyalog}
translate H PatternWhiteBlackIQP {Izolált világos d-gyalog izolált sötét d-gyalog ellen}
translate H PatternCoupleC3D4 {Izolált világos c3-d4 gyalogpár}
translate H PatternHangingC5D5 {Lógó sötét gyalogok c5-ön és d5-ön}
translate H PatternMaroczy {Maróczy-centrum (gyalogok c4-en és e4-en)}
translate H PatternRookSacC3 {Bástyaáldozat c3-on}
translate H PatternKc1Kg8 {O-O-O O-O ellen (Kc1 és Kg8)}
translate H PatternKg1Kc8 {O-O O-O-O ellen (Kg1 és Kc8)}
translate H PatternLightFian {Világos mezejû fianchetto (g2 futó b7 futó ellen)}
translate H PatternDarkFian {Sötét mezejû fianchetto (b2 futó g7 futó ellen)}
translate H PatternFourFian {Négyes fianchetto (futók b2-n, g2-n, b7-en és g7-en)}

# Game saving:
translate H Today {Ma}
translate H ClassifyGame {Játszma osztályozása}

# Setup position:
translate H EmptyBoard {Tábla letakarítása}
translate H InitialBoard {Alapállás}
translate H SideToMove {Ki lép?}
translate H MoveNumber {Lépés száma}
translate H Castling {Sáncolás}
translate H EnPassantFile {"en passant"-vonal}
translate H ClearFen {FEN törlése}
translate H PasteFen {FEN beillesztése}
# ====== AI translated ======
translate H TextCut {Kivágás}
translate H TextCopy {Másolás}
translate H TextPaste {Beillesztés}
# ====== AI translated ======
translate H SaveAndContinue {Mentés és folytatás}
# ====== AI translated ======
translate H DiscardChangesAndContinue {Módosítások elvetése}
# ====== AI translated ======
translate H GoBack {Vissza}

# Replace move dialog:
translate H ReplaceMove {Lépés cseréje}
translate H AddNewVar {Új változat beszúrása}
# ====== AI translated ======
translate H NewMainLine {Új fõváltozat}
translate H ReplaceMoveMessage {Itt már van lépés.

Kicserélheted, miáltal az összes õt követõ lépés elvész, vagy lépésedet beszúrhatod új változatként.

(Ha a jövõben nem akarod látni ezt az üzenetet, kapcsold ki a Beállítások:Lépések menüben a "Lépés cseréje elõtt rákérdez." beállítást.)}

# Make database read-only dialog:
translate H ReadOnlyDialog {Ha ezt az adatbázist kizárólag olvashatóvá teszed, nem lehet változtatásokat végezni rajta. Nem lehet játszmákat elmenteni vagy kicserélni, sem a törléskijelöléseket megváltoztatni. Minden rendezés vagy ECO-osztályozás csak átmeneti lesz.

Könnyen újra írhatóvá teheted az adatbázist, ha bezárod, majd újból megnyitod.

Tényleg kizárólag olvashatóvá akarod tenni ezt az adatbázist?}

# Exit dialog:
translate H ExitDialog {Tényleg ki akarsz lépni SCID-bõl?}
# ====== AI translated ======
translate H ClearGameDialog {Ez a játszma megváltozott.\nMenti?}
translate H ExitUnsaved {A következõ adatbázisokban elmentetlen játszmaváltoztatások vannak. Ha most kilépsz, ezek a változtatások elvesznek.}
# ====== AI translated ======
translate H ChangeTextDialog {A szövegszín általános bekapcsolásához újraindítás kell.}
# ====== AI translated ======
translate H ChangeDockDialog {A dokkolás módosításához újraindítás kell.}
# ====== AI translated ======
translate H FontSelectDialog "Ez egy mintaszöveg\nA betûtípus módosításához kattintson duplán fent, majd válassza az 'ok' gombot\nAaBbCcDdEeFfGgHhIiJjKkLlMm 0123456789. +=-"
# ====== AI translated ======
translate H ExitNow {Kilép most?}

# Import window:
translate H PasteCurrentGame {Beilleszti az aktuális játszmát.}
translate H ImportHelp1 {Bevisz vagy beilleszt egy PGN-formátumú játszmát a fenti keretbe.}
translate H ImportHelp2 {Itt jelennek meg az importálás közben fellépõ hibák.}
# ====== AI translated ======
translate H OverwriteExistingMoves {Felülírja a meglévõ lépéseket?}

# ECO Browser:
translate H ECOAllSections {összes ECO-osztály}
translate H ECOSection {ECO-osztály}
translate H ECOSummary {Összefoglalás:}
translate H ECOFrequency {Alkódok gyakorisága:}

# Opening Report:
translate H OprepTitle {Megnyitási összefoglaló}
translate H OprepReport {Összefoglaló}
translate H OprepGenerated {Készítette:}
#Lehet, hogy ez "készült"?
translate H OprepStatsHist {Statisztika és történet}
translate H OprepStats {Statisztika}
translate H OprepStatAll {Az összefoglaló összes játszmája}
translate H OprepStatBoth {Mindkettõ}
translate H OprepStatSince {Idõszak kezdete:}
translate H OprepOldest {A legrégibb játszmák}
translate H OprepNewest {A legújabb játszmák}
translate H OprepPopular {Jelenlegi népszerûség}
translate H OprepFreqAll {Gyakoriság a teljes idõszakban:   }
translate H OprepFreq1   {Az utóbbi 1 évben: }
translate H OprepFreq5   {Az utóbbi 5 évben: }
translate H OprepFreq10  {Az utóbbi 10 évben: }
translate H OprepEvery {minden %u játszmában egyszer}
translate H OprepUp {%u%s növekedés az évek során}
translate H OprepDown {%u%s csökkenés az évek során}
translate H OprepSame {nincs változás az évek során}
translate H OprepMostFrequent {Leggyakoribb játékosok}
translate H OprepMostFrequentOpponents {Leggyakoribb ellenfelek}
translate H OprepRatingsPerf {Értékszám és teljesítmény}
translate H OprepAvgPerf {Átlagos értékszám és teljesítmény}
translate H OprepWRating {Világos értékszáma}
translate H OprepBRating {Sötét értékszáma}
translate H OprepWPerf {Világos teljesítménye}
translate H OprepBPerf {Sötét teljesítménye}
translate H OprepHighRating {A legnagyobb átlagértékszámú játszmák}
translate H OprepTrends {Tendenciák}
translate H OprepResults {Eredmény hosszúság és gyakoriság szerint}
translate H OprepLength {Játszmahossz}
translate H OprepFrequency {Gyakoriság}
translate H OprepWWins {Világos nyer: }
translate H OprepBWins {Sötét nyer:   }
translate H OprepDraws {Döntetlen:    }
translate H OprepWholeDB {teljes adatbázis}
translate H OprepShortest {A legrövidebb gyõzelmek}
translate H OprepMovesThemes {Lépések és témák}
translate H OprepMoveOrders {A vizsgált álláshoz vezetõ lépéssorrendek}
translate H OprepMoveOrdersOne \
  {Csak egy lépéssorrend vezetett ehhez az álláshoz:}
translate H OprepMoveOrdersAll \
  {%u lépéssorrend vezetett ehhez az álláshoz:}
translate H OprepMoveOrdersMany \
  {%u lépéssorrend vezetett ehhez az álláshoz. Az elsõ %u:}
translate H OprepMovesFrom {A vizsgált állásban tett lépések}
translate H OprepMostFrequentEcoCodes {Leggyakoribb ECO-kódok}
translate H OprepThemes {Pozíciós témák}
translate H OprepThemeDescription {Témák gyakorisága az egyes játszmák elsõ %u lépésében}
translate H OprepThemeSameCastling {Sáncolás azonos oldalra}
translate H OprepThemeOppCastling {Sáncolás ellenkezõ oldalra}
translate H OprepThemeNoCastling {Egyik király sem sáncolt.}
translate H OprepThemeKPawnStorm {Királyszárnyi gyalogroham}
translate H OprepThemeQueenswap {Vezércsere}
translate H OprepThemeWIQP {Elszigetelt világos vezérgyalog}
translate H OprepThemeBIQP {Elszigetelt sötét vezérgyalog}
translate H OprepThemeWP567 {Világos gyalog az 5./6./7. soron}
translate H OprepThemeBP234 {Sötét gyalog a 4./3./2. soron}
translate H OprepThemeOpenCDE {Nyílt c/d/e-vonal}
translate H OprepTheme1BishopPair {Csak az egyik félnek van futópárja.}
translate H OprepEndgames {Végjátékok}
translate H OprepReportGames {Az összefoglaló játszmái}
translate H OprepAllGames    {Összes játszma}
translate H OprepEndClass {Anyagi viszonyok az egyes játszmák végén}
translate H OprepTheoryTable {Elmélettáblázat}
translate H OprepTableComment {a legnagyobb értékszámú %u játszma alapján}
translate H OprepExtraMoves {A külön megjegyzéssel ellátott lépések száma az elmélettáblázatban}
translate H OprepMaxTableGames {Az elmélettáblázat létrehozásához felhasználható játszmák maximális száma}
# ====== AI translated ======
translate H OprepMaxGames {Játszmák legnagyobb száma a statisztikához}
translate H OprepViewHTML {HTML megtekintése}
translate H OprepViewLaTeX {LaTeX megtekintése}

# Player Report:
translate H PReportTitle {Összefoglaló játékosról}
translate H PReportColorWhite {világossal}
translate H PReportColorBlack {sötéttel}
# ====== AI translated ======
translate H PReportBeginning {Kezdve ezzel}
translate H PReportMoves {%s után}
translate H PReportOpenings {Megnyitások}
translate H PReportClipbase {Kiüríti a vágólapot, és odamásolja a feltételnek megfelelõ játszmákat}

# Piece Tracker window:
translate H TrackerSelectSingle {A bal egérgomb kiválasztja ezt a figurát.}
translate H TrackerSelectPair {A bal egérgomb kiválasztja ezt a figurát; a jobb egérgomb a párját is kiválasztja.}
translate H TrackerSelectPawn {A bal egérgomb kiválasztja ezt a gyalogot; a jobb egérgomb az összes gyalogot kiválasztja.}
translate H TrackerStat {Statisztika}
translate H TrackerGames {Játszmák %-a, amelyekben erre a mezõre lépett}
translate H TrackerTime {Idõ %-a, amelyet az egyes mezõkön töltött}
translate H TrackerMoves {Lépések}
translate H TrackerMovesStart {Add meg a lépés számát, amelynél a nyomkövetésnek el kell kezdõdnie.}
translate H TrackerMovesStop {Add meg a lépés számát, amelynél a nyomkövetésnek be kell fejezõdnie.}

# Game selection dialogs:
translate H SelectAllGames {Az adatbázis összes játszmája}
translate H SelectFilterGames {Csak a szûrt játszmák}
translate H SelectTournamentGames {Csak az aktuális verseny játszmái}
translate H SelectOlderGames {Csak régebbi játszmák}

# Delete Twins window:
translate H TwinsNote {Két játszma akkor iker, ha ugyanazok játsszák õket, és megfelelnek az alant meghatározható kritériumoknak. Az ikerpárból a rövidebb játszma törlõdik. Javaslat: ikrek törlése elõtt érdemes helyesírás-ellenõrzést végezni az adatbázison, mert az javítja az ikerfelderítést.}
translate H TwinsCriteria {Kritériumok: Az ikerjátszmák közös tulajdonságai...}
translate H TwinsWhich {A megvizsgálandó játszmák}
translate H TwinsColors {Azonos szín?}
translate H TwinsEvent {Ugyanaz az esemény?}
translate H TwinsSite {Azonos helyszín?}
translate H TwinsRound {Ugyanaz a forduló?}
translate H TwinsYear {Azonos év?}
translate H TwinsMonth {Azonos hónap?}
translate H TwinsDay {Ugyanaz a nap?}
translate H TwinsResult {Azonos eredmény?}
translate H TwinsECO {Azonos ECO-kód?}
translate H TwinsMoves {Azonos lépések?}
translate H TwinsPlayers {A játékosok nevének összehasonlításakor:}
translate H TwinsPlayersExact {Teljes egyezés kell.}
translate H TwinsPlayersPrefix {Elég az elsõ 4 betûnek egyeznie.}
translate H TwinsWhen {Ikerjátszmák törlésekor}
translate H TwinsSkipShort {Hagyjuk figyelmen kívül az 5 lépésnél rövidebb játszmákat?}
translate H TwinsUndelete {Elõször állítsuk helyre az összes játszmát?}
translate H TwinsSetFilter {A szûrõt állítsuk az összes törölt ikerjátszmára?}
translate H TwinsComments {A megjegyzésekkel ellátott játszmákat mindig tartsuk meg?}
translate H TwinsVars {A változatokat tartalmazó játszmákat mindig tartsuk meg?}
translate H TwinsDeleteWhich {Melyik játszmát töröljem?}
translate H TwinsDeleteShorter {A rövidebbet}
translate H TwinsDeleteOlder {A kisebb sorszámút}
translate H TwinsDeleteNewer {A nagyobb sorszámút}
translate H TwinsDelete {Játszmák törlése}

# Name editor window:
translate H NameEditType {Szerkesztendõ névtípus}
translate H NameEditSelect {Szerkesztendõ játszmák}
translate H NameEditReplace {Cserél}
translate H NameEditWith {Erre}
translate H NameEditMatches {Egyezések: Ctrl+1...Ctrl+9 választ.}
# ====== AI translated ======
translate H MatchPattern {Reguláris kifejezés}

# Classify window:
translate H Classify {Osztályoz}
translate H ClassifyWhich {Mely játszmák essenek át ECO-osztályozáson?}
translate H ClassifyAll {Az összes (írja felül a régi ECO-kódokat)}
translate H ClassifyYear {Az utóbbi évben játszott játszmák}
translate H ClassifyMonth {Az utóbbi hónapban játszott játszmák}
translate H ClassifyNew {Csak az eddig még nem osztályozott játszmák}
translate H ClassifyCodes {Használandó ECO-kódok}
translate H ClassifyBasic {Csak az alapkódok ("B12", ...)}
translate H ClassifyExtended {Kiterjesztett SCID-kódok ("B12j", ...)}

# Compaction:
translate H NameFile {Névfájl}
translate H GameFile {Játszmafájl}
translate H Names {Nevek}
translate H Unused {Használaton kívül}
translate H SizeKb {Méret (kB)}
translate H CurrentState {Jelenlegi állapot}
translate H AfterCompaction {Tömörítés után}
translate H CompactNames {Névfájl tömörítése}
translate H CompactGames {Játszmafájl tömörítése}
# ====== AI translated ======
translate H CompactBoth {Nevek és játszmák tömörítése}
# ====== AI translated ======
translate H NoUnusedNames "Nincsenek használatlan nevek, a névfájl már teljesen tömörített."
# ====== AI translated ======
translate H NoUnusedGames "A játszmafájl már teljesen tömörített."
# ====== AI translated ======
translate H NameFileCompacted {A(z) "[file tail [sc_base filename]]" névfájlja tömörítve.}
# ====== AI translated ======
translate H GameFileCompacted {A(z) "[file tail [sc_base filename]]" játszmafájlja tömörítve.}

# Sorting:
translate H SortCriteria {Kritériumok}
translate H AddCriteria {Kritériumok hozzáadása}
translate H CommonSorts {Szokásos rendezések}
translate H Sort {Rendezés}

# Exporting:
translate H AddToExistingFile {Játszmák hozzáadása létezõ fájlhoz?}
translate H ExportComments {Megjegyzések exportálása?}
translate H ExportVariations {Változatok exportálása?}
translate H IndentComments {Megjegyzések igazítása?}
translate H IndentVariations {Változatok igazítása?}
# ====== AI translated ======
translate H InsertNewlines {Sortörés beszúrása 80 karakterenként?}
translate H ExportColumnStyle {Oszlop stílusa (soronként egy lépés)?}
translate H ExportSymbolStyle {Szimbólumok stílusa:}
translate H ExportStripMarks {Kivegye a megjegyzésekbõl a mezõ- és nyílmegjelöléseket?}
# ====== AI translated ======
translate H ExportFlags {Scid-jelzõk exportálása}

# Goto game/move dialogs:
translate H LoadGameNumber {A betöltendõ játszma sorszáma:}
translate H GotoMoveNumber {Ugrás a következõ lépéshez:}

# Copy games dialog:
translate H CopyGames {Játszmák másolása}
translate H CopyConfirm {
 Tényleg át akarod másolni
 a [::utils::thousands $nGamesToCopy] szûrt játszmát
 a "$fromName" adatbázisból
 a "$targetName" adatbázisba?
}
translate H CopyErr {Nem tudom átmásolni a játszmákat.}
translate H CopyErrSource {forrás}
translate H CopyErrTarget {cél}
translate H CopyErrNoGames {szûrõjében nincsenek játszmák.}
translate H CopyErrReadOnly {kizárólag olvasható.}
translate H CopyErrNotOpen {nincs megnyitva.}

# Colors:
translate H LightSquares {Világos mezõk}
translate H DarkSquares {Sötét mezõk}
translate H SelectedSquares {Kiválasztott mezõk}
# ====== AI translated ======
translate H SelectedOutline {Kijelölt keret}
# ====== AI translated ======
translate H SuggestedSquares {Javasolt}
# todo
translate H Grid {Grid}
translate H Previous {Korábbi}
translate H WhitePieces {Világos figurák}
translate H BlackPieces {Sötét figurák}
translate H WhiteBorder {Világos körvonal}
translate H BlackBorder {Sötét körvonal}
translate H ArrowMain   {Arrow}
translate H ArrowVar    {Var Arrows}
# ====== AI translated ======
translate H ShowArrows {Nyilak mutatása}

# Novelty window:
translate H FindNovelty {Újítás keresése}
translate H Novelty {Újítás}
translate H NoveltyInterrupt {Újításkeresés leállítva}
translate H NoveltyNone {Ebben a játszmában nem találtam újítást.}
translate H NoveltyHelp {
SCID megkeresi az aktuális játszma elsõ olyan lépését, amely nem szerepel sem a kiválasztott adatbázisban, sem az ECO megnyitástárban.
}

# Sounds configuration:
translate H SoundsFolder {Hangfájlok könyvtára}
translate H SoundsAnnounceOptions {Lépésbemondások beállításai}
translate H SoundsAnnounceNew {Új lépés bemondása amint megtesszük}
translate H SoundsAnnounceForward {Lépés bemondása amikor egy lépést elõre lépünk}
translate H SoundsAnnounceBack {Lépés bemondása amikor visszaveszünk vagy egy lépést hátra lépünk}

# Upgrading databases:
translate H Upgrading {Felújítás}
translate H ConfirmOpenNew {
Ez régi formátumú (SCID 2) adatbázis, amelyet SCID 3 nem tud megnyitni, de már létrehozott egy új formátumú (SCID 3) verziót.

Szeretnéd megnyitni az adatbázis új formátumú verzióját?
}
translate H ConfirmUpgrade {
Ez régi formátumú (SCID 2) adatbázis. Új formátumú verziót kell létrehozni belõle, hogy SCID 3 használni tudja.

A felújítás új verziót hoz létre az adatbázisból. Az eredeti fájlok sértetlenül megmaradnak.

Az eljárás eltarthat egy darabig, de csak egyszer kell elvégezni. Megszakíthatod, ha túl sokáig tart.

Szeretnéd most felújítani ezt az adatbázist?
}

# Recent files options:
translate H RecentFilesMenu {Az aktuális fájlok száma a Fájl menüben}
translate H RecentFilesExtra {Az aktuális fájlok száma a kiegészítõ almenüben}

# My Player Names options:
translate H MyPlayerNamesDescription {
Add meg az általad kedvelt játékosok nevét, soronként egyet. Helyettesítõ karaktereket (pl. "?" tetszõleges karakter helyett, "*" tetszõleges karaktersorozat helyett) is használhatsz.

Amikor betöltöd egy a listán szereplõ játékos játszmáját, a fõablak sakktáblája szükség esetén elfordul, hogy a játszmát annak a játékosnak a szemszögébõl mutassa.
}
# ====== AI translated ======
translate H showblunderexists {a Phalanx hibájának mutatása}
# ====== AI translated ======
translate H showblundervalue {a hiba értékének mutatása}
# ====== AI translated ======
translate H showscore {értékelés mutatása}
# ====== AI translated ======
translate H coachgame {edzõjátszma}
# ====== AI translated ======
translate H configurecoachgame {Taktikai játszma beállítása}
# ====== AI translated ======
translate H configuregame {UCI-játszma beállítása}
# ====== AI translated ======
translate H Phalanxengine {Phalanx-motor}
# ====== AI translated ======
translate H Coachengine {Edzõmotor}
# ====== AI translated ======
translate H difficulty {nehézség}
# ====== AI translated ======
translate H hard {nehéz}
# ====== AI translated ======
translate H easy {könnyû}
# ====== AI translated ======
translate H Playwith {Játék ezzel}
# ====== AI translated ======
translate H white {világos}
# ====== AI translated ======
translate H black {sötét}
# ====== AI translated ======
translate H both {mindkettõ}
# ====== AI translated ======
translate H Play {Játék}
# ====== AI translated ======
translate H Noblunder {Nincs hiba}
# ====== AI translated ======
translate H blunder {durva hiba}
# ====== AI translated ======
translate H Noinfo {-- Nincs adat --}
# ====== AI translated ======
translate H moveblunderthreshold {a lépés durva hiba, ha a veszteség nagyobb, mint}
# ====== AI translated ======
translate H limitanalysis {Az edzõ elemzési ideje}
# ====== AI translated ======
translate H seconds {másodperc}
# ====== AI translated ======
translate H Abort {Megszakítás}
# ====== AI translated ======
translate H Quit {Kilépés}
# ====== AI translated ======
translate H Resume {Folytatás}
# ====== AI translated ======
translate H Restart {Újrakezdés}
# ====== AI translated ======
translate H OutOfOpening {Vége a megnyitásnak}
# ====== AI translated ======
translate H NotFollowedLine {Nem a változatot követte}
# ====== AI translated ======
translate H DoYouWantContinue {Folytatja?}
# ====== AI translated ======
translate H CoachIsWatching {Az edzõ figyel}
# ====== AI translated ======
translate H Ponder {Gondolkodás az ellenfél idején}
# ====== AI translated ======
translate H LimitELO {Élõ-erõ korlátozása}
# ====== AI translated ======
translate H DubiousMovePlayedTakeBack {Kétes lépés, visszaveszi?}
# ====== AI translated ======
translate H WeakMovePlayedTakeBack {Gyenge lépés, visszaveszi?}
# ====== AI translated ======
translate H BadMovePlayedTakeBack {Rossz lépés, visszaveszi?}
# ====== AI translated ======
translate H Iresign {Feladom}
# ====== AI translated ======
translate H yourmoveisnotgood {A lépése nem jó}
# ====== AI translated ======
translate H EndOfVar {A változat vége}
# ====== AI translated ======
translate H Openingtrainer {Megnyitásedzõ}
# ====== AI translated ======
translate H DisplayCM {Jelölt lépések mutatása}
# ====== AI translated ======
translate H DisplayCMValue {A jelölt lépések értékének mutatása}
# ====== AI translated ======
translate H DisplayOpeningStats {Statisztika mutatása}
# ====== AI translated ======
translate H ShowReport {Jelentés mutatása}
# ====== AI translated ======
translate H NumberOfGoodMovesPlayed {jó lépés}
# ====== AI translated ======
translate H NumberOfDubiousMovesPlayed {kétes lépés}
# ====== AI translated ======
translate H NumberOfTimesPositionEncountered {alkalommal fordult elõ az állás}
# ====== AI translated ======
translate H PlayerBestMove {Csak a legjobb lépések engedélyezése}
# ====== AI translated ======
translate H OpponentBestMove {Az ellenfél a legjobbat lépi}
# ====== AI translated ======
translate H RemoveGames {Ne ismételjen játszmát}
# ====== AI translated ======
translate H OnlyFlaggedLines {Csak megjelölt változatok}
# ====== AI translated ======
translate H resetStats {Statisztika nullázása}
# ====== AI translated ======
translate H Movesloaded {Lépések betöltve}
# ====== AI translated ======
translate H PositionsNotPlayed {Nem játszott állások}
# ====== AI translated ======
translate H PositionsPlayed {Játszott állások}
# ====== AI translated ======
translate H Success {Siker}
# ====== AI translated ======
translate H DubiousMoves {Kétes lépések}
# ====== AI translated ======
translate H NumberOfMovesPlayedNotInRepertoire {repertoáron kívüli lépés}
# ====== AI translated ======
translate H Repertoiretrainingconfiguration {Megnyitásedzés beállításai}
# ====== AI translated ======
translate H Loadingrepertoire {Repertoár betöltése}
# ====== AI translated ======
translate H Repertoirenotfound {A repertoár nem található}
# ====== AI translated ======
translate H NoRepertoireFound {Nem található repertoár-adatbázis}
# ====== AI translated ======
translate H Movenotinrepertoire {A lépés nincs a repertoárban}
# ====== AI translated ======
translate H PositionsInRepertoire {Állások a repertoárban}
# ====== AI translated ======
translate H OutOfRepertoire {Repertoáron kívül}
# ====== AI translated ======
translate H NextGame {Következõ játszma}
# ====== AI translated ======
# ====== AI translated ======
translate H ResetScores {Pontok nullázása}
# ====== AI translated ======
translate H YourRating {Az Ön értékszáma}
# ====== AI translated ======
translate H LichessPuzzles {Lichess-feladványok}
# ====== AI translated ======
translate H PuzzleEasier {Könnyebb}
# ====== AI translated ======
translate H PuzzleNormal {Normál}
# ====== AI translated ======
translate H PuzzleHarder {Nehezebb}
# ====== AI translated ======
translate H PuzzleHistory {Elõzmények}
# ====== AI translated ======
translate H PuzzleTheme {Téma}
# ====== AI translated ======
translate H PuzzleTries {Próbálkozások}
# ====== AI translated ======
translate H PuzzleSolved {Feladvány megoldva}
# ====== AI translated ======
translate H WrongMove {Rossz lépés, próbálja újra}
# ====== AI translated ======
translate H LoadingBase {Adatbázis betöltése}
# ====== AI translated ======
translate H Tactics {Taktika}
# ====== AI translated ======
translate H ShowSolution {Megoldás mutatása}
# ====== AI translated ======
translate H Next {Következõ}
# ====== AI translated ======
translate H ResettingScore {Pontok nullázása}
# ====== AI translated ======
translate H LoadingGame {Játszma betöltése}
# ====== AI translated ======
translate H MateFound {Matt megtalálva}
# ====== AI translated ======
translate H BestSolutionNotFound {A legjobb megoldás nem található.}
# ====== AI translated ======
translate H MateNotFound {Matt nem található}
# ====== AI translated ======
translate H ShorterMateExists {Van rövidebb matt}
# ====== AI translated ======
translate H ScorePlayed {A lépés értékelése}
# ====== AI translated ======
translate H Expected {várt}
# ====== AI translated ======
translate H ChooseTrainingBase {Edzõ-adatbázis kiválasztása}
# ====== AI translated ======
translate H Thinking {Gondolkodik}
# ====== AI translated ======
translate H AnalyzeDone {Elemzés kész}
# ====== AI translated ======
translate H WinWonGame {Gyakorlatok végigjátszása}
# ====== AI translated ======
translate H Lines {Változatok}
# ====== AI translated ======
translate H ConfigureUCIengine {Motor beállítása}
# ====== AI translated ======
translate H SpecificOpening {Adott megnyitás}
# ====== AI translated ======
translate H ImportECO {ECO importálása}
# ====== AI translated ======
translate H StartNewGame {Új játszma}
# ====== AI translated ======
translate H FixedLevel {Rögzített szint}
# ====== AI translated ======
translate H Opening {Megnyitás}
# ====== AI translated ======
translate H RandomLevel {Véletlen szint}
# ====== AI translated ======
translate H StartFromCurrentPosition {Indítás az aktuális állásból}
# ====== AI translated ======
translate H FixedDepth {Rögzített mélység}
# ====== AI translated ======
translate H Nodes {Csomópontok}
# ====== AI translated ======
translate H Depth {Mélység}
# ====== AI translated ======
translate H Time {Idõ}
# ====== AI translated ======
translate H Auto {Automatikus}
# ====== AI translated ======
translate H Score {Értékelés}
# ====== TODO To be translated ======
translate H {Score Combo} {Score Combo}
# ====== TODO To be translated ======
translate H {Time Combo} {Time Combo}
# ====== TODO To be translated ======
translate H {Time Score} {Time and Score}
# ====== AI translated ======
translate H SecondsPerMove {Másodperc lépésenként}
# ====== AI translated ======
translate H DepthPerMove {Mélység lépésenként}
# ====== AI translated ======
translate H MoveControl {Lépésellenõrzés}
# ====== AI translated ======
translate H TimeLabel {Idõ lépésenként}
# ====== AI translated ======
translate H AddVars {Változatok hozzáadása}
# ====== AI translated ======
translate H AddScores {Értékelés hozzáadása}
# ====== AI translated ======
translate H Engine {Motor}
# ====== AI translated ======
translate H TimeMode {Idõmód}
# ====== AI translated ======
translate H TimeBonus {Idõ + bónusz}
# ====== AI translated ======
translate H TimeMin {perc}
# ====== AI translated ======
translate H TimeSec {mp}
# ====== AI translated ======
translate H AllExercisesDone {Minden gyakorlat kész}
# ====== AI translated ======
translate H MoveOutOfBook {A lépés nincs a könyvben}
# ====== AI translated ======
translate H LastBookMove {Utolsó könyvlépés}
# ====== AI translated ======
translate H AnnotateSeveralGames {Tömeges kommentálás}
# ====== AI translated ======
translate H FindOpeningErrors {Csak megnyitási hibák}
# ====== AI translated ======
translate H MarkTacticalExercises {Taktikai feladatok megjelölése}
# ====== AI translated ======
translate H UseBook {Könyv használata}
# ====== AI translated ======
translate H MultiPV {Több változat}
# ====== AI translated ======
translate H Hash {Hash-memória}
# ====== AI translated ======
translate H OwnBook {A motor könyvének használata}
# ====== AI translated ======
translate H BookFile {Megnyitáskönyv}
# ====== AI translated ======
translate H AnnotateVariations {Változatok feldolgozása}
# ====== AI translated ======
translate H AnnotateBackward {Elemzés visszafelé}
# ====== AI translated ======
translate H AnnotateQuickPasses {Jobb kattintás: gyors értékelési grafikon}
# ====== AI translated ======
translate H ShortAnnotations {Rövid megjegyzések}
# ====== AI translated ======
translate H addAnnotatorTag {Kommentátor-címke hozzáadása}
# ====== AI translated ======
translate H addAccuracyTags {Pontossági címkék hozzáadása}
# ====== AI translated ======
translate H AddScoreToShortAnnotations {Értékelés hozzáadása a megjegyzésekhez}
# ====== AI translated ======
translate H Export {Exportálás}
# ====== AI translated ======
translate H BookPartiallyLoaded {A könyv részben betöltve}
# ====== AI translated ======
translate H AddLine {Vonal hozzáadása}
# ====== AI translated ======
translate H RemLine {Vonal eltávolítása}
# ====== AI translated ======
translate H Calvar {Változatszámítás}
# ====== AI translated ======
translate H ConfigureCalvar {Beállítás}
# ====== AI translated ======
translate H Reti {Réti-megnyitás}
# ====== AI translated ======
translate H English {Angol megnyitás}
# ====== AI translated ======
translate H d4Nf6Miscellaneous {1.d4 Hf6 egyéb}
# ====== AI translated ======
translate H Trompowsky {Trompowsky-támadás}
# ====== AI translated ======
translate H Budapest {Budapesti csel}
# ====== AI translated ======
translate H OldIndian {Óindiai védelem}
# ====== AI translated ======
translate H BenkoGambit {Benkõ-csel}
# ====== AI translated ======
translate H ModernBenoni {Modern Benoni}
# ====== AI translated ======
translate H DutchDefence {Holland védelem}
# ====== AI translated ======
translate H Scandinavian {Skandináv védelem}
# ====== AI translated ======
translate H AlekhineDefence {Aljechin-védelem}
# ====== AI translated ======
translate H Pirc {Pirc-védelem}
# ====== AI translated ======
translate H CaroKann {Caro-Kann}
# ====== AI translated ======
translate H CaroKannAdvance {Caro-Kann, elõretolt változat}
# ====== AI translated ======
translate H Sicilian {Szicíliai védelem}
# ====== AI translated ======
translate H SicilianAlapin {Szicíliai, Alapin-változat}
# ====== AI translated ======
translate H SicilianClosed {Szicíliai, zárt}
# ====== AI translated ======
translate H SicilianRauzer {Szicíliai, Rauzer-támadás}
# ====== AI translated ======
translate H SicilianDragon {Szicíliai, sárkányváltozat}
# ====== AI translated ======
translate H SicilianScheveningen {Szicíliai, scheveningeni}
# ====== AI translated ======
translate H SicilianNajdorf {Szicíliai, Najdorf-változat}
# ====== AI translated ======
translate H OpenGame {Nyílt játékok}
# ====== AI translated ======
translate H Vienna {Bécsi játék}
# ====== AI translated ======
translate H KingsGambit {Királycsel}
# ====== AI translated ======
translate H RussianGame {Orosz védelem}
# ====== AI translated ======
translate H ItalianTwoKnights {Olasz játék/kettõs huszárjáték}
# ====== AI translated ======
translate H Spanish {Spanyol megnyitás}
# ====== AI translated ======
translate H SpanishExchange {Spanyol, cserés változat}
# ====== AI translated ======
translate H SpanishOpen {Spanyol, nyílt változat}
# ====== AI translated ======
translate H SpanishClosed {Spanyol, zárt változat}
# ====== AI translated ======
translate H FrenchDefence {Francia védelem}
# ====== AI translated ======
translate H FrenchAdvance {Francia, elõretolt változat}
# ====== AI translated ======
translate H FrenchTarrasch {Francia, Tarrasch-változat}
# ====== AI translated ======
translate H FrenchWinawer {Francia, Winawer-változat}
# ====== AI translated ======
translate H FrenchExchange {Francia, cserés változat}
# ====== AI translated ======
translate H QueensPawn {Vezérgyalog-megnyitások}
# ====== AI translated ======
translate H Slav {Szláv védelem}
# ====== AI translated ======
translate H QGA {Elfogadott vezércsel}
# ====== AI translated ======
translate H QGD {Elhárított vezércsel}
# ====== AI translated ======
translate H QGDExchange {Elhárított vezércsel, cserés változat}
# ====== AI translated ======
translate H SemiSlav {Félszláv védelem}
# ====== AI translated ======
translate H QGDwithBg5 {Elhárított vezércsel Fg5-tel}
# ====== AI translated ======
translate H QGDOrthodox {Elhárított vezércsel, ortodox védelem}
# ====== AI translated ======
translate H Grunfeld {Grünfeld-védelem}
# ====== AI translated ======
translate H GrunfeldExchange {Grünfeld, cserés változat}
# ====== AI translated ======
translate H GrunfeldRussian {Grünfeld, orosz változat}
# ====== AI translated ======
translate H Catalan {Katalán megnyitás}
# ====== AI translated ======
translate H CatalanOpen {Katalán, nyílt}
# ====== AI translated ======
translate H CatalanClosed {Katalán, zárt}
# ====== AI translated ======
translate H QueensIndian {Vezérindiai védelem}
# ====== AI translated ======
translate H NimzoIndian {Nimzoindiai védelem}
# ====== AI translated ======
translate H NimzoIndianClassical {Nimzoindiai, klasszikus változat}
# ====== AI translated ======
translate H NimzoIndianRubinstein {Nimzoindiai, Rubinstein-változat}
# ====== AI translated ======
translate H KingsIndian {Királyindiai védelem}
# ====== AI translated ======
translate H KingsIndianSamisch {Királyindiai, Sämisch-változat}
# ====== AI translated ======
translate H KingsIndianMainLine {Királyindiai, fõváltozat}
# ====== TODO To be translated ======

translate H ConfigureFics {FICS beállítása}
translate H FICSLogin {Belépés}
translate H FICSGuest {Belépés vendégként}
translate H FICSServerPort {Szerverport}
# ====== AI translated ======
translate H FICSServerAddress {Kiszolgáló címe}
# ====== AI translated ======
translate H FICSRefresh {Frissítés}
translate H FICSTimeseal {Idõbélyeg}
translate H FICSTimesealPort {Idõbélyegport}
translate H FICSSilence {Csend}
translate H FICSOffers {Ajánlatok}
# ====== AI translated ======
translate H FICSMakeOffer {Ajánlat tétele}
translate H FICSGames {Játszmák}
translate H FICSFindOpponent {Ellenfélkeresõ}
translate H FICSTakeback {Visszavétel}
translate H FICSTakeback2 {Visszavétel 2}
translate H FICSInitTime {Kezdeti idõ (perc)}
translate H FICSIncrement {Növekmény (másodperc)}
translate H FICSRatedGame {Éles játszma}
translate H FICSAutoColour {automatikus}
translate H FICSManualConfirm {kézi megerõsítés}
translate H FICSFilterFormula {Szûrõformula}
translate H FICSIssueSeek {Keresés}
translate H FICSAccept {elfogad}
translate H FICSDecline {elutasít}
translate H FICSColour {Szín}
translate H FICSSend {küld}
translate H FICSConnect {Csatlakozás}
# ====== AI translated ======
translate H FICSShouts {Kiáltások}
# ====== AI translated ======
translate H FICSTells {Üzenetek}
# ====== AI translated ======
translate H FICSOpponent {Ellenfél adatai}
# ====== AI translated ======
translate H FICSInfo {Infó}
# ====== AI translated ======
translate H FICSDraw {Döntetlen ajánlása}
# ====== AI translated ======
translate H FICSRematch {Visszavágó}
# ====== AI translated ======
translate H FICSQuit {Kilépés a FICS-bõl}
# ====== AI translated ======
translate H FICSCensor {Cenzúra}
# ====== AI translated ======
translate H Tournament {Verseny}
# ====== AI translated ======
translate H TourConfigure {Verseny beállítása}
# ====== AI translated ======
translate H TourEngineNum {Motorok száma}
# ====== AI translated ======
translate H TourName {A verseny neve}
# ====== AI translated ======
translate H TourRounds {Fordulók száma}
# ====== AI translated ======
translate H TourControl {Idõbeosztás ennyire}
# ====== AI translated ======
translate H TourPer {Idõ lépésenként}
# ====== AI translated ======
translate H TourPer2 {Idõ játszmánként (másodperc)}
# ====== AI translated ======
translate H TourClocks {Órák mutatása}
# ====== AI translated ======
translate H TourAnimate {Lépések animálása}
# ====== AI translated ======
translate H TourComments {A motorok értékelései megjegyzésként}
# ====== AI translated ======
translate H TourShed {Játszmabeosztás}
# ====== AI translated ======
translate H TourPause {Szünet}
# ====== AI translated ======
translate H TourEnd {Befejezés}
# ====== AI translated ======
translate H TourWinner {Gyõztes(ek)}
# ====== AI translated ======
translate H TourGame {Játszma}
# ====== AI translated ======
translate H TourMove {Lépés}
# ====== AI translated ======
translate H TourBase {Alapidõ}
# ====== AI translated ======
translate H TourInc {Növekmény}
# ====== AI translated ======
translate H TourSecs {mp}


translate H CCDlgConfigureWindowTitle {Levelezési sakk beállításai}
translate H CCDlgCGeneraloptions {Általános lehetõségek}
translate H CCDlgDefaultDB {Alapértelmezésû adatbázis:}
translate H CCDlgInbox {Bejövõ postafiók (útvonal):}
translate H CCDlgOutbox {Kimenõ postafiók (útvonal):}
translate H CCDlgXfcc {Xfcc-beállítás:}
translate H CCDlgExternalProtocol {Külsõ protokollkezelõ (pl. Xfcc)}
translate H CCDlgFetchTool {Bekérõ eszköz:}
translate H CCDlgSendTool {Küldõ eszköz:}
translate H CCDlgEmailCommunication {eMail-kapcsolat}
translate H CCDlgMailPrg {Levelezõprogram:}
translate H CCDlgBCCAddr {(B)CC-cím:}
translate H CCDlgMailerMode {Üzemmód:}
translate H CCDlgThunderbirdEg {pl. Thunderbird, Mozilla Mail, Icedove...}
translate H CCDlgMailUrlEg {pl. Evolution}
translate H CCDlgClawsEg {pl. Sylpheed Claws}
translate H CCDlgmailxEg {pl. mailx, mutt, nail...}
translate H CCDlgAttachementPar {Mellékletparaméter:}
translate H CCDlgInternalXfcc {Belsõ Xfcc-támogatás használata}
# ====== AI translated ======
translate H CCDlgConfirmXfcc {Lépések megerõsítése}
translate H CCDlgSubjectPar {Tárgyparaméter:}
translate H CCDlgDeleteBoxes {Be/kimenõ postafiók kiürítése}
translate H CCDlgDeleteBoxesText {Tényleg ki akarod üríteni a levelezési sakk be- és kimenõ postafiókjait? Ehhez újra szinkronizálni kell, amely játszmáid utolsó állapotát mutatja.}
# ====== AI translated ======
translate H CCDlgConfirmMove {Lépés megerõsítése}
# ====== AI translated ======
translate H CCDlgConfirmMoveText {Megerõsítés után a következõ lépés és megjegyzés kerül a kiszolgálóra:}
# ====== AI translated ======
translate H CCDlgDBGameToLong {Ellentmondásos fõváltozat}
# ====== AI translated ======
translate H CCDlgDBGameToLongError {Az adatbázisban a fõváltozat hosszabb, mint a bejövõ mappában lévõ játszma. Ha a bejövõ mappa aktuális játszmákat tartalmaz, például közvetlenül szinkronizálás után, akkor tévedésbõl lépések kerültek az adatbázis fõváltozatába.\n\nEbben az esetben rövidítse a fõváltozatot (legfeljebb) eddig a lépésig:\n}
translate H CCDlgStartEmail {Start new eMail game}
translate H CCDlgYourName {Neved:}
translate H CCDlgYourMail {eMail-címed:}
translate H CCDlgOpponentName {Az ellenfél neve:}
translate H CCDlgOpponentMail {Az ellenfél eMail-címe:}
translate H CCDlgGameID {Játszmaazonosító (egyedi):}
translate H CCDlgTitNoOutbox {Scid: A levelezési sakk kimenõ postafiókja}
translate H CCDlgTitNoInbox {Scid: A levelezési sakk bejövõ postafiókja}
translate H CCDlgTitNoGames {Scid: Nincsenek levelezési játszmák.}
translate H CCErrInboxDir {A levelezési sakk bejövõ postafiókjának könyvtára:}
translate H CCErrOutboxDir {A levelezési sakk kimenõ postafiókjának könyvtára:}
translate H CCErrDirNotUsable {nem létezik vagy nem hozzáférhetõ!\nEllenõrizd és javítsd ki a beállításokat.}
translate H CCErrNoGames {nem tartalmaz játszmát!\nElõbb kérd be õket.}
translate H CCDlgTitNoCCDB {Scid: Nincs levelezési adatbázis.}
translate H CCErrNoCCDB {Nincs megnyitva "levelezési" típusú adatbázis. Nyiss meg egyet mielõtt levelezési funkciókat akarnál használni.}
translate H CCFetchBtn {Kérj be játszmákat a szervertõl, és dolgozd fel a bejövõ postafiókot.}
translate H CCPrevBtn {Menj az elõzõ játszmához.}
translate H CCNextBtn {Menj a következõ játszmához.}
translate H CCSendBtn {Lépés elküldése}
translate H CCEmptyBtn {A postafiókok kiürítése}
translate H CCHelpBtn {Segítség ikonokhoz és állapotjelzõkhöz\nÁltalános segítségért nyomd meg F1-et!}
translate H CCDlgServerName {Szervernév:}
translate H CCDlgLoginName  {Bejelentkezõ név:}
translate H CCDlgPassword   {Jelszó:}
translate H CCDlgURL        {Xfcc-URL:}
translate H CCDlgRatingType {Értékszám típusa:}
translate H CCDlgDuplicateGame {Nem egyedi játszmaazonosító}
translate H CCDlgDuplicateGameError {Ez a játszma egynél többször fordul elõ adatbázisodban. Töröld a másolatokat, és tömörítsd játszmafájlodat (Fájl/Gondozás/Adatbázis tömörítése).}
# ====== AI translated ======
translate H CCDlgSortOption {Rendezés:}
# ====== AI translated ======
translate H CCDlgListOnlyOwnMove {Csak ahol én lépek}
# ====== AI translated ======
translate H CCOrderClassicTxt {Helyszín, verseny, forduló, eredmény, világos, sötét}
# ====== AI translated ======
translate H CCOrderMyTimeTxt {Saját óra}
# ====== AI translated ======
translate H CCOrderTimePerMoveTxt {Idõ lépésenként a következõ idõellenõrzésig}
# ====== AI translated ======
translate H CCOrderStartDate {Kezdõ dátum}
# ====== AI translated ======
translate H CCOrderOppTimeTxt {Ellenfél órája}
# ====== AI translated ======
translate H CCDlgConfigRelay {Játszmák követése}
# ====== AI translated ======
translate H CCDlgConfigRelayHelp {Nyissa meg a játszmák oldalát a http://www.iccf-webchess.com címen, és jelenítse meg a követendõ játszmát. Ha látja a táblát, másolja a böngészõbõl az URL-t az alábbi listába. Soronként csak egy URL!\nPélda: http://www.iccf-webchess.com/MakeAMove.aspx?id=266452}

# ====== AI translated ======
translate H ExtHWConfigConnection {Külsõ hardver beállítása}
# ====== AI translated ======
translate H ExtHWPort {Port}
# ====== AI translated ======
translate H ExtHWEngineCmd {Motorparancs}
# ====== AI translated ======
translate H ExtHWEngineParam {Motorparaméterek}
# ====== AI translated ======
translate H ExtHWShowButton {Gomb mutatása a fõablakban}
# ====== AI translated ======
translate H ExtHWHardware {Hardver}
# ====== AI translated ======
translate H ExtHWNovag {Novag Citrine}
# ====== AI translated ======
translate H ExtHWInputEngine {Input Engine}
# ====== AI translated ======
translate H ExtHWNoBoard {Nincs tábla}
# ====== AI translated ======
translate H IEConsole {Input Engine konzol}
# ====== AI translated ======
translate H IESending {Elküldött lépések:}
# ====== AI translated ======
translate H IESynchronise {Szinkronizálás}
# ====== AI translated ======
translate H IERotate {Forgatás}
# ====== AI translated ======
translate H IEUnableToStart {Az Input Engine nem indítható:}
# ====== AI translated ======
translate H DoneWithPosition {Az állás kész}
translate H Board {Sakktábla}
translate H showGameInfo {A játszma adatai}
translate H autoResizeBoard {A sakktábla automatikus átméretezése}
translate H DockTop {Mozgatás felülre}
translate H DockBottom {Mozgatás alulra}
translate H DockLeft {Mozgatás balra}
translate H DockRight {Mozgatás jobbra}
translate H Undock {Feloldás}
# ====== AI translated ======
translate H ChangeIcon {Ikon módosítása}
# ====== AI translated ======
translate H More {Több}

# Drag & Drop
# ====== AI translated ======
translate H CannotOpenUri {A következõ URI nem nyitható meg:}
# ====== AI translated ======
translate H InvalidUri {A behúzott tartalom nem érvényes URI-lista.}
# ====== AI translated ======
translate H UriRejected {A következõ fájlok elutasítva:}
# ====== AI translated ======
translate H UriRejectedDetail {Csak a felsorolt fájltípusok kezelhetõk:}
# ====== AI translated ======
translate H EmptyUriList {A behúzott tartalom üres.}
# ====== AI translated ======
translate H SelectionOwnerDidntRespond {Idõtúllépés a behúzáskor: a kijelölés tulajdonosa nem válaszolt.}
# ====== AI translated ======
translate H PasteAnal {Elemzés beillesztése}
# ====== AI translated ======
translate H SortOpcodes {Mûveletkódok rendezése}
# ====== AI translated ======
translate H AddPosition {Állás hozzáadása}
# ====== AI translated ======
translate H FindPos {A játszma legmélyebb állásának keresése}
# ====== AI translated ======
translate H AnalPosition {Állások elemzése}
# ====== AI translated ======
translate H StripOpcodes {Mûveletkódok eltávolítása}
# ====== AI translated ======
translate H NoMoves {Ebbõl az állásból nincs lépés}
# ====== AI translated ======
translate H CountBestMoves {Legjobb lépések számlálása}


### Formerly hard coded strings
# ====== Machine translated (AI), please check ======
# tcl/edit.tcl
translate H SetupBoard {Állás felállítása}
translate H LeftButtonPaste {Bal gomb: beillesztés,}
translate H MiddleSelect {középsõ: kijelölés,}
translate H RightButtonClear {jobb: törlés}
translate H SwapColours {Színcsere}
# tcl/end.tcl
translate H UpMove {Lépésen    }
translate H SetFileExportText {Exportszöveg a(z) %s fájlokhoz}
translate H LaTeXSystemOptions {LaTeX rendszerbeállítások}
translate H CommandForS {Parancs ehhez: %s}
translate H ResetDefault {Alapértékek visszaállítása}
translate H ConvertNullMovesComments {Nulllépések átalakítása megjegyzéssé}
translate H CharacterEncoding {Karakterkódolás}
translate H PGNFile {egy PGN-fájl}
translate H HTMLFile {egy HTML-fájl}
translate H LaTeXFile {egy LaTeX-fájl}
translate H AddGames {Játszmák hozzáadása ehhez: %s}
translate H CreateS {%s létrehozása}
translate H SaveGameList {Játszmalista mentése}
translate H Default {Alapérték}
translate H SetGameInformation {Játszmaadatok}
translate H ECOCode2 {ECO-kód}
translate H AsLastGame {Utolsó játszmaként}
translate H TextAtStart {Szöveg a(z) %s fájl elején}
translate H TextAtEnd {Szöveg a(z) %s fájl végén}
# tcl/file.tcl
translate H OpeningReadOnly {%s megnyitása csak olvasásra\n}
# tcl/file/bookmark.tcl
translate H NestFolders {Mappák egymásba ágyazása}
# tcl/file/epd.tcl
translate H EPDFile {EPD-fájl: %s}
translate H EPDFileHasBeen {Ez az EPD-fájl megváltozott.\nMenti?}
translate H AnalyzeEPD {EPD elemzése}
translate H AnalyzingWithSecsMove {Elemzés: %s (%s mp/lépés)}
translate H StripEPDOpcode {EPD-mûveletkód eltávolítása}
translate H EPDOpcodeRemovedFrom {Eltávolítandó EPD-mûveletkód innen: %s}
translate H StripEPDField {EPD-mezõ eltávolítása}
# tcl/file/finder.tcl
translate H ScidRename {Scid: átnevezés}
translate H NewName {Új név}
# tcl/file/maint.tcl
translate H AllocateRatings {Értékszámok hozzárendelése}
translate H StrippingCannotUndone {A(z) %s eltávolítása nem vonható vissza.}
translate H EnterTagNameValue {Adja meg a címke nevét és értékét}
translate H ScidAddedEloRatings {   A Scid %s Élõ-pontszámot adott hozzá %s játszmához.\n}
translate H NameFileAlreadyCompacted {   A névfájl már tömörítve van.\n}
translate H DoneN {   Kész.\n}
translate H GameFileAlreadyCompacted {   A játszmafájl már tömörítve van.\n}
translate H Done {Kész.}
translate H ReadWrite {%s (olvasás/írás)}
# tcl/file/recent.tcl
translate H NumberGamesGameHistory {Játszmák száma az elõzményekben}
translate H NumberPlayersHistory {Játékosok száma az elõzményekben}
# tcl/file/spellchk.tcl
translate H ScidSpellcheckTitle {Scid: helyesírás %s}
# tcl/game.tcl
translate H ThereNoGameEmpty {  Ebben az irányban nincs játszma: az adatbázis üres.}
translate H ThereNoGameCurrent {  A szûrõben ebben az irányban nincs több játszma.}
translate H GameAlreadyLoaded {  A(z) %s. játszma már be van töltve.}
# tcl/main.tcl
translate H Promotion {Átváltozás}
translate H MoveDelay {Lépések közti késleltetés}
translate H FicsWarningBoardDoesn {FICS: figyelem, a tábla nem az aktuális játszma állását mutatja}
# tcl/menus.tcl
translate H SelectUpTablebaseDirectories {Válasszon legfeljebb 4 végjátéktábla-mappát:}
translate H OptionsSaved {Beállítások mentve ide: %s}
translate H DefaultBasesCleared {Alapértelmezett adatbázisok törölve}
translate H DefaultBasesNow {Alapértelmezett adatbázisok: %s}
# tcl/search/board.tcl
translate H CheckTest {Sakkteszt}
# tcl/search/header.tcl
translate H FIDETitle {FIDE-cím %s}
translate H ResultS {Eredmény: %s}
translate H ChooseECORange {ECO-tartomány választása}
translate H GameEndAny {Bármely}
translate H GameEndCheckmate {Matt}
translate H GameEndStalemate {Patt}
# tcl/search/material.tcl
translate H QRBP {(%s = %s - %s; V=9 B=5 F=3 H=3 gy=1)}
# tcl/tools/analysis.tcl
translate H SeqCount {Lépések száma}
translate H MainPVVisualisationLength {A fõváltozat sorozatként mutatott lépései}
translate H ColourBar {Színsáv}
translate H HotKey {Gyorsbillentyû}
translate H MateInS {Matt %s lépésben}
translate H MateInS2 {Matt %s lépésben...}
translate H EngineThinkingTime {A motor gondolkodási ideje}
translate H Mainboard {Fõtábla}
translate H ScidExeDir {A scid.exe mappája}
translate H MiddleClickSeeMoves {\n\n\n     Középsõ kattintás: lépések mutatása\n}
translate H LoadS {CPU-terhelés: %s }
translate H TBHits {TB-találatok: %s }
translate H EngineInitWait {Várjon néhány másodpercet, amíg a motor elkészül.\n(Ha nem jelenik meg elemzés, lépjen egyet elõre vagy hátra.)}
translate H ConfigureEngine {Motor beállítása}
translate H BoardArrows {Nyilak}
translate H BoardSequential {Lépéssor}
translate H BoardPosition {Végállás}
translate H EngineLogTitle {%s naplója}
# tcl/tools/calvar.tcl
translate H InitialThinkingTime {Kezdeti gondolkodási idõ}
translate H VariationThinkingTime {Gondolkodási idõ változatonként}
# tcl/tools/comp.tcl
translate H STournament {%s verseny}
translate H SSGames {%s: %s játszma}
translate H SGames {%s játszma}
translate H VResult {%s - %s eredmény: %s}
# tcl/tools/correspondence.tcl
translate H CorrespondenceChessOptionsWere {A levelezési sakk beállításai mentve ide: %s}
# tcl/tools/email.tcl
translate H ScidEmailManager {Scid: e-mail-kezelõ}
translate H OpponentList {Ellenfelek listája}
translate H Edit2 {Szerkesztés...}
translate H Delete2 {Törlés...}
translate H LoadGame2 {Játszma betöltése}
translate H SendEmail {E-mail küldése...}
translate H ReceivedToday {Ma érkezett}
translate H SentToday {Ma elküldve}
translate H Settings {Beállítások}
translate H SendEmailUsing {Küldés ezzel:}
translate H SMTPServer {SMTP-kiszolgáló:}
translate H SendmailProcess {Sendmail-folyamat:}
translate H EmailAddressFields {E-mail-cím mezõk:}
translate H From {Feladó:}
translate H EmailTimes {E-mail-idõk: %s}
translate H From2 {Feladó: }
translate H To {Címzett: }
translate H Subject {Tárgy: }
translate H EmailMessageWasSent {Az e-mail elküldve; egy másolat hozzáadva ehhez: %s}
translate H AddOpponentDetails {Ellenfél hozzáadása}
translate H EditOpponentDetails {Ellenfél szerkesztése}
translate H EmailAddress {E-mail-cím: }
translate H GameNumbers {Játszmaszámok: }
translate H Signature {Aláírás: }
translate H ScidEmailTimes {Scid: e-mail-idõk}
translate H SendEmail2 {E-mail küldése neki: %s}
# tcl/tools/fics.tcl
translate H ConfigureFics2 {FICS beállítása}
translate H ScidOffersGraphDisabled {Scid: az ajánlatgrafikon játszma közben ki van kapcsolva}
translate H ScidSmovesDisabledWhile {Scid: az smoves játszma közben ki van kapcsolva}
translate H ScidFollowDisabledWhile {Scid: a follow+ játszma közben ki van kapcsolva}
translate H ScidFollowNeedsPlayer {Scid: a follow+ játékosnevet igényel}
translate H OffersDraw {%s döntetlent ajánl}
translate H FicsOffers {FICS-ajánlatok}
translate H SForS {%s: %s}
translate H ExaminingGame {%s: %s - %s (a(z) %s. játszma vizsgálata)}
translate H NowExaminingGame {A(z) %s. játszma vizsgálata}
translate H SSSGame {%s: %s - %s (játszma %s: %s)}
translate H AwaitingOffer {Ajánlatra vár}
translate H SSSecs {%s (%s mp)}
translate H NoOffers {Nincs ajánlat}
# tcl/tools/graphs.tcl
translate H StartYear {Kezdõ év}
translate H SinceS {%s óta}
translate H StartELO {Kezdõ Élõ}
translate H ScoreGraph {Értékelési grafikon}
translate H TimeGraphSeconds {Idõgrafikon (másodperc)}
# tcl/tools/import.tcl
translate H ScidImportPGNGame {Scid: PGN-játszma importálása}
translate H ScidImportingPGNFile {Scid: PGN-fájl importálása}
translate H ImportingFile {A(z) %s fájl importálása\n}
translate H Successfully { sikeresen.}
translate H Undo {Visszavonás}
translate H Redo {Újra}
translate H SelectAll {Összes kijelölése}
translate H NImportedGame {\nImportált játszmák: %s}
translate H NImportedGames {\nImportált játszmák: %s}
# tcl/tools/inputengine.tcl
translate H ExternalHardwareOptionsWere {A külsõ hardver beállításai mentve ide: %s}
translate H StoreClock {Óra mentése}
translate H Setup {Beállítás}
# tcl/tools/optable.tcl
translate H GeneratingReport {Jelentés készítése}
translate H AddOpeningReportFavorite {Megnyitásjelentés hozzáadása a kedvencekhez}
translate H EnterNamePosition {Adjon nevet ennek az állásnak}
translate H ExistingFavoriteReportNames {Meglévõ kedvenc jelentések}
translate H GenerateReports {Jelentések készítése...}
translate H SelectReportType2 {Válassza ki a jelentés típusát:}
translate H Full {Teljes}
translate H CompactNoTheoryTable {Tömör (elmélettáblázat nélkül)}
translate H TheoryTableOnly {Csak elmélettáblázat}
translate H SelectReportFileFormat {Válassza ki a fájlformátumot:}
translate H SaveReportsFolder {Jelentések mentése a mappába}
translate H GeneratingReports {Jelentések készítése}
translate H GeneratingReportsPleaseWait {Jelentések készítése. Kis türelmet...}
translate H None2 {nincs}
# tcl/tools/preport.tcl
translate H GeneratePlayerReport {Játékosjelentés készítése}
translate H Player2 {Játékos:}
translate H Color {Szín:}
translate H StartPosition {Kezdõállás:}
translate H GameStart2 {A játszma kezdete}
translate H CurrentPosition {Jelenlegi állás}
translate H GeneratingReportInformation {Jelentésadatok készítése}
translate H PlayerReportHelp {Súgó a játékosjelentéshez}
# tcl/tools/sergame.tcl
translate H SWins {%s nyer}
# tcl/tools/tablebase.tcl
translate H NNoSummaryTablebase {\nEhhez a végjátéktáblához nincs összegzés.}
translate H UGamesPerMillion {    %5u játszma milliónként\n\n}
translate H SideLongest {Fél     Leghosszabb %    %     %\n}
translate H MoveMateWinDraw {lépésen   matt   Nyer Döntet. Veszt\n}
translate H White2 {Világos   }
translate H Black2 {Sötét     }
translate H MutualZugzwangs {Kölcsönös lépéskényszer: }
translate H BlackDrawsWhiteLoses { Sötét döntetlen, világos veszít: }
translate H WhoeverMovesLoses { Aki lép, veszít:          }
translate H DN {%5d\n}
translate H TrainingModeResultsHidden {\n (Edzésmód; eredmények rejtve)}
translate H OnlineNoResult {Online: nincs eredmény}
translate H NSelectedZugzwangPositions {\nKiválasztott lépéskényszer-állások:}
translate H WonSN {Nyer    %s\n}
translate H DrawnSN {Döntetlen %s\n}
translate H LossSN {Veszít  %s\n}
translate H OnlineResultNotFound {Online: nincs találat\nÉrvénytelen FEN a Shredder számára\nVilágos bábok %s Sötét bábok %s\n}
translate H OnlineResultNotFound2 {Online: nincs találat\n}
translate H CursedWin {Nyer (50 lépéses döntetlen) %s\n}
translate H BlessedLoss {Veszít (50 lépéses döntetlen) %s\n}
translate H TBNoResult {Nincs eredmény}
# ====== AI translated ======
# ====== AI translated ======
translate H CloudChessdbTip {Minden ismert lépés a nyerési esélyekkel a chessdb.cn-rõl (kb. 71 milliárd állás)}
# ====== AI translated ======
translate H CloudLichessTip {Legfeljebb 5 motorváltozat a Lichess felhõértékeléseibõl (kb. 320 millió állás)}
# ====== AI translated ======
# ====== AI translated ======
translate H CloudCacheUsed {Felhasznált gyorsítótár}
# ====== AI translated ======
translate H CloudOff {Offline, nincs a gyorsítótárban}
# ====== AI translated ======
translate H CloudArrow {Nyíl az egér alatt}
# ====== AI translated ======
translate H CloudMaxAge {Gyorsítótár frissítése ennyi után:}
# ====== AI translated ======
translate H CloudDay {1 nap}
# ====== AI translated ======
translate H CloudDays {%d nap}
# ====== AI translated ======
translate H CloudArrowColour {Nyíl színe...}
# ====== AI translated ======
translate H CloudEval {Érték}
# ====== AI translated ======
translate H CloudLine {Változat}
# ====== AI translated ======
translate H CloudMove {Lépés}
# ====== AI translated ======
translate H CloudScore {Eredm}
# ====== AI translated ======
translate H CloudClear {Gyorsítótár ürítése}
# ====== AI translated ======
translate H CloudClearAsk {Törli a kiszolgálóktól kapott összes állást?\nA Scid-del érkezett állások megmaradnak.}
# ====== AI translated ======
translate H CloudOnlineTip {A gyorsítótárban nem lévõ állások lekérése a kiszolgálótól}
# ====== AI translated ======
translate H CloudOnline {Online}
# ====== AI translated ======
translate H CloudCache {Gyorsítótár}
# ====== AI translated ======
translate H CloudOffline {Offline/gyorsítótár}
# ====== AI translated ======
translate H CloudWait {Kapcsolódás a kiszolgálóhoz}
# ====== AI translated ======
translate H CloudNoConnection {Nincs kapcsolat}
# ====== AI translated ======
translate H CloudUnknown {Ismeretlen állás}
# ====== TODO To be translated ======
translate H CloudTraining {Training: play for the side to move}
# ====== TODO To be translated ======
translate H CloudTrainingMode {Training with Lichess Masters/Games}
# ====== TODO To be translated ======
translate H CloudTrainingMost {Most frequent move}
# ====== TODO To be translated ======
translate H CloudTrainingRandom {Random, as often as played}
# ====== TODO To be translated ======
translate H CloudOutOfBook {Out of book}
# ====== TODO To be translated ======
translate H CloudBlocked {Too many requests, Lichess asks to wait a minute}
# ====== TODO To be translated ======
translate H CloudFilter {Lichess Games filter...}
# ====== TODO To be translated ======
translate H CloudDownload {Download Lichess games}
# ====== TODO To be translated ======
translate H CloudDownloadUser {Lichess user name:}
# ====== TODO To be translated ======
translate H CloudDownloadMax {Newest games (empty: all):}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate H CloudDownloadStart {Download}
# ====== TODO To be translated ======
translate H CloudDownloading {Downloading: %d KB}
# ====== TODO To be translated ======
translate H CloudDownloadNoUser {Lichess user not found}
# ====== TODO To be translated ======
translate H CloudBroadcast {Lichess broadcasts}
# ====== TODO To be translated ======
translate H CloudBroadcastMonths {Monthly databases: all official Lichess broadcasts since 2020}
# ====== TODO To be translated ======
translate H CloudBroadcastFrom {From}
# ====== TODO To be translated ======
translate H CloudBroadcastTo {to}
# ====== TODO To be translated ======
translate H CloudBroadcastTours {Tournaments}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate H CloudBroadcastName {Tournament}
# ====== TODO To be translated ======
translate H CloudBroadcastPlayers {Top players}
# ====== TODO To be translated ======
translate H CloudBroadcastGet {Download selected}
# ====== TODO To be translated ======
translate H CloudBroadcastTotal {Total: %s MB, %s games}
# ====== TODO To be translated ======
translate H CloudBroadcastSelected {Selected tournaments: %d, games: %s}
# ====== TODO To be translated ======
translate H CloudBroadcastPreview {Players}
# ====== TODO To be translated ======
translate H CloudBroadcastAllPlayers {All players}
# ====== TODO To be translated ======
translate H CloudBroadcastPerf {Performance}
# ====== TODO To be translated ======
translate H CloudBroadcastHead {# Ti Name Elo Fed Pts Perf +/-}
# ====== TODO To be translated ======
translate H CloudBroadcastAge {%d years}
# ====== TODO To be translated ======
translate H CloudBroadcastRank {Rank}
# ====== TODO To be translated ======
translate H CloudBroadcastPoints {Points}
# ====== TODO To be translated ======
translate H CloudBroadcastGamesHead {# Col Res Moves Ti Opponent Elo Fed +/-}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate H CloudBroadcastOngoing {Ongoing}
# ====== TODO To be translated ======
translate H CloudBroadcastPast {Finished}
# ====== TODO To be translated ======
translate H CloudBroadcastStandings {Standings}
# ====== TODO To be translated ======
translate H CloudBroadcastStandingsTip {The official standings of the tournament in the web browser}
# ====== TODO To be translated ======
translate H CloudBroadcastGroup {No players yet: this part has no games yet. It belongs to "%s":}
# ====== TODO To be translated ======
translate H CloudBroadcastLive {live}
# ====== TODO To be translated ======
translate H CloudBroadcastNoPlayers {Lichess has no list of players for this tournament.}
# ====== TODO To be translated ======
translate H CloudBroadcastFound {%d tournaments from Lichess}
# ====== TODO To be translated ======
translate H CloudBroadcastImport {importing}
# ====== TODO To be translated ======
translate H CloudBroadcastDone {Download finished}
# ====== TODO To be translated ======
translate H CloudBroadcastSkipped {Chess960 games left out: %d}
# ====== TODO To be translated ======
translate H CloudBroadcastZstd {The program zstd is needed to unpack the monthly databases.\nPlease install it (on Linux the package "zstd").}
# ====== TODO To be translated ======
translate H CloudDownloadReadOnly {The current database is read-only or not open.}
# ====== TODO To be translated ======
translate H CloudSpeeds {Time control}
# ====== TODO To be translated ======
translate H CloudRatings {Average rating}
# ====== TODO To be translated ======
translate H CloudRapid {Rapid}
# ====== TODO To be translated ======
translate H CloudClassical {Classical}
# ====== TODO To be translated ======
translate H CloudCorrespondence {Correspondence}
# ====== TODO To be translated ======
translate H CloudToken {Lichess token...}
# ====== TODO To be translated ======
translate H CloudNoToken {Lichess token missing}
# ====== TODO To be translated ======
translate H CloudTokenBad {Lichess token not accepted}
# ====== TODO To be translated ======
translate H CloudTokenNeeded {The Lichess opening explorer needs a free personal token. Click here to enter it.}
# ====== TODO To be translated ======
translate H CloudTokenHelp {The Lichess opening explorer only answers with a personal token.\n\n"Create token" opens the Lichess page for it (log in first).\nDo not tick any of the boxes there, just click the button at the bottom.\nThen copy the token (it starts with lip_) into this field.\n\nWithout ticked boxes, the token can only read public data.\n\nThe token also makes "Download Lichess Games" faster:\n30 instead of 20 games a second, 60 for your own games.}
# ====== TODO To be translated ======
translate H CloudTokenCreate {Create token...}
translate H WhiteDrawsBlackLoses { Világos döntetlen, sötét veszít: }
# tcl/tools/tacgame.tcl
translate H FischerChess {Fischer-sakk}
translate H RandomPawns {Véletlen gyalogok}
translate H PhalanxRandomPawns {Phalanx (véletlen gyalogok %s)}
# tcl/tools/uci.tcl
translate H UCIConfigure {UCI-beállítások %s}
# tcl/utils/date.tcl
translate H ScidChooseDate {Scid: dátum választása}
# tcl/utils/font.tcl
translate H ScidFont {Scid: %s betûtípus}
translate H Sample {Minta}
translate H FontStyle {Betûstílus}
# tcl/utils/selectcolor.tcl
translate H PickFromScreen {Felvétel a képernyõrõl}
translate H BaseColours {Alapszínek}
translate H UserColours {Saját színek}
translate H ColourSelectors {Színválasztók}
# tcl/utils/sound.tcl
translate H ScidSoundOptions {Scid: hangbeállítások}
translate H ScidCouldNotFind {A Scid induláskor nem találta a Snack hangcsomagot. A hang ki van kapcsolva.}
translate H PlayTickTockSound {Tiktakolás a lépés helyett}
translate H SoundSystem {Hangrendszer}
translate H SnackSoundDevice {Snack hangeszköz}
translate H SoundCommand {Lejátszási parancs}
translate H SoundNone {Nincs}
translate H SoundUseCommand {Parancs}
# tcl/windows/book.tcl
translate H STuning {%s hangolása}
translate H MovesOtherBookPositions {Más könyvállásokhoz vezetõ lépések}
# tcl/windows/eco.tcl
translate H GamesClassified {%s / %s játszma besorolva}
# tcl/windows/gamelist.tcl
translate H ScidMoveGame {Scid: ugrás az N. játszmára}
translate H MoveGame {Ugrás az N. játszmára}
translate H AddColumn {Oszlop hozzáadása}
translate H RemoveColumn {Oszlop eltávolítása}
# tcl/windows/switcher.tcl
translate H SwitcherColour {Az adatbázisváltó színe}
translate H CurrentGameColour {Az aktuális játszma színe}
translate H ChooseDatabaseType {Adatbázistípus választása}
translate H BaseTypeNames {{Ismeretlen} {Ideiglenes adatbázis} {Vágólap} {PGN-fájl} {Saját játszmák} {Nagy adatbázis} {Levelezési sakk} {Számítógépes sakk} {Játszmamutató} {Játékos gyûjteménye} {Verseny} {Internet} {Nagymesteri játszmák} {Nemzetközi mesteri játszmák} {Villámjátszmák} {Taktika} {Végjátékok} {Megnyitások világossal} {Megnyitások sötéttel} {Megnyitások mindkét színnel} {Elmélet: 1.c4} {Elmélet: 1.d4} {Elmélet: 1.d4 d5} {Elmélet: elhárított vezércsel} {Elmélet: szláv} {Elmélet: 1.d4 Hf6} {Elmélet: 1.e4} {Elmélet: szicíliai} {Elmélet: szicíliai 1.e4 c5 2.Hf3 d6 3.d4} {Elmélet: Caro-Kann} {Elmélet: francia} {Elmélet: nyílt játékok}}
# tcl/windows/tree.tcl
translate H MoveComment {Lépés megjegyzése}
translate H PositionComment {Állás megjegyzése}

}

# Tips of the day in Hungarian

set tips(H) {
  {
    Scid-ben több mint 30 oldalnyi <a Index>segítség</a> van, és a legtöbb Scid-ablakban
    az <b>F1</b> billentyû megnyomására elõbukkan egy arra az ablakra vonatkozó
    segítõ szöveg.
  }
  {
    Egyes Scid-ablakoknak (pl. a játszmainformációs terület, az
    <a Switcher>adatbázisváltó</a>) jobbegérgombos menüjük van.
    Nyomd meg a jobb egérgombot az egyes ablakokban, és meglátod,
    hogy ott is van-e, és milyen lehetõségeket kínál.
  }
  {
    Scid több lehetõséget is kínál lépések bevitelére, amelyek
    közül kedved szerint választhatsz. Használhatod az egeret
    (lépésjavaslattal vagy anélkül) vagy a billentyûzetet
    (lépéskiegészítéssel vagy anélkül). Olvasd el a részleteket a
    <a Moves>Lépések bevitele</a> címû segítõlapon.
  }
  {
    Ha bizonyos adatbázisokat gyakran használsz, jelöld meg õket egy-egy
    <a Bookmarks>könyvjelzõ</a> segítségével, s ezután a könyvjelzõmenü
    útján gyorsabban tudod megnyitni õket.
  }
  {
    A <a PGN>PGN-ablak</a> révén az aktuális játszma összes
    lépését láthatod (elágazásokkal és megjegyzésekkel).
    A PGN-ablakban bármelyik lépéshez elugorhatsz, ha rákattintasz a bal
    egérgombbal; a középsõ vagy a jobb egérgomb használatával pedig
    a lépéshez tartozó állást tekintheted meg.
  }
  {
    A bal egérgomb révén áthúzással egyik adatbázisból a másikba
    másolhatsz játszmákat az <a Switcher>adatbázisváltó</a> ablakban.
  }
  {
    Ha egy nagy adatbázist gyakran használsz a <a Tree>faszerkezet</a>-ablakkal,
    érdemes a <b>Cache-fájl feltöltése</b> pontot választani a faszerkezet-ablak
    Fájl menüjébõl. Ez megjegyzi sok gyakori megnyitás faszerkezet-adatait,
    miáltal gyorsabb lesz a hozzáférés az adatbázishoz.
  }
  {
    A <a Tree>faszerkezet</a>-ablak megmutatja az összes lépést, amelyet
    az adott állásban tettek, de ha az összes lépéssorrendet látni akarod,
    amely ehhez az álláshoz vezetett, <a OpReport>megnyitási összefoglaló</a>
    létrehozásával megkaphatod.
  }
  {
    A <a GameList>játszmák listája</a> ablakban egy oszlop fejlécére
    kattintva módosíthatod az oszlop szélességét.
  }
  {
    A <a PInfo>játékosinformáció</a>-ablak segítségével (kinyitásához
    egyszerûen kattints valamelyik játékos nevére a fõablak sakktáblája alatt
    található játszmainformációs területen) könnyedén beállítható úgy
    a <a Searches Filter>szûrõ</a>, hogy bizonyos játékos bizonyos eredménnyel
    végzõdött összes játszmáját tartalmazza. Ehhez csak a <red>piros színû</red>
    értékek valamelyikére kell kattintani.
  }
  {
    Megnyitás tanulmányozásakor egy fontos állásban nagyon hasznos lehet a
    <a Searches Board>pozíciókeresés</a> <b>Gyalogok</b> vagy
    <b>Oszlopok</b> beállítással, mert ez megmutathatja,
    hogy még mely megnyitások vezetnek ugyanehhez a gyalogszerkezethez.
  }
  {
    Ha a játszmainformációs területen (a sakktábla alatt) megnyomod
    a jobb egérgombot, elõbukkan egy menü, amellyel testre szabható. 
    Például megkérheted Scidet, hogy rejtse el a következõ lépést, ami
    edzésnél hasznos, ha egy játszma lépéseit ki akarod találni.
  }
  {
    Ha gyakran végzel <a Maintenance>gondozás</a>t nagy adatbázison,
    egyszerre hajthatsz végre több gondozási feladatot a
    <a Maintenance Cleaner>takarító</a> segítségével.
  }
  {
    Ha nagy adatbázisod van, amelyben a legtöbb játszmánál az esemény ideje
    is fel van tüntetve, és a játszmákat idõ szerint szeretnéd rendezni, végezd
    a <a Sorting>rendezés</a>t az esemény ideje majd esemény szerint,
    s ne fordítva. Így ugyanannak a versenynek a különbözõ keltezésû játszmái
    együtt fognak maradni (természetesen csak akkor, ha mindegyiknél azonos
    az esemény keltezése).
  }
  {
    <a Maintenance Twins>Ikerjátszmák törlése</a> elõtt célszerû
    <a Maintenance Spellcheck>helyesírásellenõrzés</a> alá vetni
    az adatbázist, mert így Scid több ikret tud megtalálni és törlésre kijelölni.
  }
  {
    <a Flags>Megjelölések</a> révén az adatbázis játszmáinak olyan
    jellegzetességeit lehet kiemelni, amelyek alapján késõbb keresést
    akarsz végezni (gyalogszerkezet, taktikai motívum stb.).
    Megjelölésekre <a Searches Header>keresés fejléc alapján</a> lehet
    keresni.
  }
  {
    Ha egy játszmát tanulmányozva szeretnél kipróbálni lépéseket
    a játszma megváltoztatása nélkül, egyszerûen kapcsold be a
    Változat kipróbálása üzemmódot (a <b>Ctrl+space</b>
    billentyûkombinációval vagy az eszköztár ikonjával), majd kapcsold ki,
    ha végeztél, és vissza akarsz térni az eredeti játszmához.
  }
  {
    Ha meg akarod keresni egy adott álláshoz vezetõ legkiemelkedõbb
    játszmákat (nagy értékszámú ellenfelek között), nyisd ki a
    <a Tree>faszerkezet</a>-ablakot, majd onnan nyisd ki a legjobb
    játszmák listáját. Még ezt a listát is szûkítheted, hogy csak
    meghatározott eredménnyel végzõdõ játszmákat mutasson.
  }
  {
    Remekül lehet megnyitást tanulmányozni nagy adatbázisra
    támaszkodva oly módon, hogy a <a Tree>faszerkezet</a>-ablakban
    bekapcsolod az edzést, majd az adatbázis ellen játszva megnézheted,
    mely elágazások fordulnak elõ gyakran.
  }
  {
    Ha két adatbázisod van nyitva, és látni szeretnéd az elsõ adatbázis
    <a Tree>faszerkezet</a>-adatait, miközben a másiknak egyik
    játszmáját tanulmányozod, a <b>Rögzítés</b> gomb megnyomásával
    rögzítsd a fát az elsõ adatbázishoz, majd válts át a másikra.
  }
  {
    A <a Tmt>versenykeresõ</a> nemcsak arra való, hogy megkeress
    vele egy versenyt. Arra is használható, hogy megnézd, hogy egy játékos
    mely versenyeken indult mostanában, vagy végignézd egy adott országban
    rendezett legkiemelkedõbb versenyeket.
  }
  {
    Az <a Searches Material>Anyag/szerkezet</a> keresõablakban
    megtalálható néhány gyakran elõforduló állásszerkezet, amely
    hasznos lehet megnyitás vagy középjáték tanulmányozásakor.
  }
  {
    Ha meghatározott anyagi helyzetre keresel az
    <a Searches Material>Anyag/szerkezet</a> keresõablakban, sokszor célszerû
    a keresést olyan játszmákra korlátozni, amelyek több lépésen keresztül
    megfelelnek a feltételeknek. Ily módon ki lehet zárni azokat a játszmákat,
    amelyekben a keresett helyzet csak rövid ideig állt fenn.
  }
  {
    Ha egy fontos adatbázist nem szeretnél véletlenül megváltoztatni,
    megnyitása után válaszd az <b>Írásvédelem...</b> pontot a
    <b>Fájl</b> menübõl, vagy állítsd át attribútumát csak olvashatóra.
  }
  {
    Ha XBoardot vagy WinBoardot használod (vagy más olyan sakkprogramot,
    amely egy sakkállást szabványos FEN-jelöléssel a vágólapra tud másolni),
    és át akarod másolni a rajta lévõ állást Scidbe, ennek leggyorsabb és
    legegyszerûbb módja az, hogy XBoard/WinBoard File menüjébõl
    <b>Copy Position</b> révén, majd Scid Szerkesztés menüjébõl
    <b>Kezdõállás beillesztése</b> útján átemeled az állást.
  }
  {
    <a Searches Header>Keresés fejléc alapján</a> esetében a
    játékos-, esemény-, helyszín- és fordulónevek nem érzékenyek
    kis- vagy nagybetû szempontjából, és az egyezés név belsejében is lehet.
    Ehelyett végeztethetsz kis- vagy nagybetû szempontjából érzékeny
    dzsókerkeresést is (ahol "?" = bármilyen karakter, "*" = esetleges
    további karakterek), ha a keresendõ szöveget "idézõjelben" adod meg.
    Például írj "*BEL"-t (idézõjelekkel) a helyszínmezõbe, ha meg akarod találni
    a Belgiumban játszott játszmákat, de a Belgrádban játszottakat nem.
  }
  {
    Ha egy játszmában helyesbíteni akarsz egy lépést, de nem szeretnéd,
    ha az õt követõ lépések elvesznének, nyisd ki az <a Import>Import</a>
    ablakot, nyomd meg a <b>Beilleszti az aktuális játszmát.</b> gombot,
    javítsd ki a téves lépést, majd nyomd meg az <b>Import</b> gombot.
  }
  {
    Ha van betöltve ECO-osztályozó fájlod, a <b>Játszma</b> menübõl
    <b>Megnyitás azonosítása</b> útján (gyorsbillentyû: Ctrl+Shift+D)
    elugorhatsz az aktuális játszmában elõforduló legmélyebb osztályozott álláshoz.
    .
  }
  {
    Ha meg akarod nézni egy fájl méretét vagy utolsó módosításának
    idõpontját, mielõtt megnyitnád, használd megnyitására a
    <a Finder>fájlkeresõ</a>t.
  }
  {
    A <a OpReport>megnyitási összefoglaló</a> nagyszerû lehetõséget nyújt
    egy állás megismerésére. Megnézheted, mennyire eredményes,
    gyakran vezet-e rövid döntetlenre, megmutatja a gyakran elõforduló
    pozíciós témákat.
  }
  {
    A leghasználatosabb értékelõ jeleket (!, !?, += stb.) a
    <a Comment>megjegyzésszerkesztõ<a> használata nélkül,
    billentyûzéssel is hozzá lehet fûzni az aktuális lépéshez vagy álláshoz.
    Például "!", majd Enter leütésével be tudod szúrni a "!" jelet.
    Bõvebb ismertetést a <a Moves>Lépések bevitele</a> címû segítõlap
    nyújt.
  }
  {
    Ha egy adatbázis megnyitásai között <a Tree>faszerkezet</a> segítségével
    böngészel, hasznos összefoglalót kaphatsz arról, hogy a vizsgált megnyitás
    milyen eredményes volt az utóbbi idõben erõs játékosok között. Ehhez nyisd ki
    a Statisztika ablakot (gyorsbillentyû: Ctrl+I).
  }
  {
    Megváltoztathatod a fõablak sakktáblájának méretét, ha a <b>Ctrl</b>
    és a <b>Shift</b> billentyûk nyomva tartása mellett megnyomod a
    <b>bal</b> vagy a <b>jobb</b> nyilat.
  }
  {
    <a Searches>Keresés</a> után könnyûszerrel végignézheted a talált
    játszmákat. Tartsd nyomva a <b>Ctrl</b> billentyût, és nyomd meg a
    <b>fel</b> vagy a <b>le</b> nyilat az elõzõ vagy a következõ
    <a Searches Filter>szûrõ</a>játszma betöltéséhez.
  }
}

# end of hungary.tcl
