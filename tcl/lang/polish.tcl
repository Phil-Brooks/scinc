
### Polish menus for Scid.
# Contributed by Michal Rudolf and Adam Umiastowski.

addLanguage P Polish 0 utf-8

proc setLanguage_P {} {

menuText P File "Plik" 0
menuText P FileNew "Nowy..." 0 {Twórz nową bazę Scid}
menuText P FileOpen "Otwórz..." 0 {Otwórz istniejącą bazę Scid}
menuText P FileClose "Zamknij" 0 {Zamknij aktywną bazę Scid}
menuText P FileFinder "Poszukiwacz plików" 0 {Otwórz okno poszukiwacza plików}
menuText P FileSavePgn "Zapisz PGN" 0 {Zapisz bazę w formacie PGN}
menuText P FileOpenBaseAsTree "Otwórz bazę jako drzewo" 0   {Otwórz bazę i użyj jej jako drzewa}
menuText P FileOpenRecentBaseAsTree "Otwórz ostatnio otwieraną bazę jako drzewo" 0   {Otwórz ostatnio otwieraną bazę i użyj jej jako drzewa}
menuText P FileBookmarks "Zakładki" 2 {Menu zakładek (klawisz: Ctrl+B)}
menuText P FileBookmarksAdd "Dodaj zakładkę" 0 \
  {Dodaj zakładkę do aktualnej bazy i pozycji}
menuText P FileBookmarksFile "Wstaw zakładkę" 0 \
  {Wstaw do wybranego katalogu zakładkę do aktualnej bazy i pozycji}
menuText P FileBookmarksEdit "Edycja zakładek..." 0 \
  {Edytuj menu zakładek}
menuText P FileBookmarksList "Wyświetlaj katalogi jako listę" 0 \
  {Wyświetlaj katalogi zakładek jako listę, nie jako zagnieżdżone menu}
menuText P FileBookmarksSub "Wyświetl katalogi jako menu" 0 \
  {Wyświetlaj katalogi zakładek jako zagnieżdżone menu, nie jako listę}

menuText P FileReadOnly "Tylko do odczytu..." 0 \
  {Zabezpiecz bazę przed zapisem}
menuText P FileSwitch "Przełącz bazę" 1 \
  {Przełącz na inną otwartą bazę} 
menuText P FileExit "Koniec" 0 {Zamknij Scida}

menuText P Edit "Edytuj" 0
menuText P EditAdd "Dodaj wariant" 0 {Dodaj wariant do ruchu w partii}
menuText P EditPasteVar "Wklej wariant" 0
menuText P EditDelete "Usuń wariant" 0 {Usuń wariant dla tego posunięcia}
# ====== AI translated ======
menuText P EditDeleteComment "Usuń komentarz" 5
menuText P EditFirst "Twórz pierwszy wariant" 0 \
  {Przesuń wariant na pierwsze miejsce na liście}
menuText P EditMain "Zmień wariant na tekst partii" 0 \
   {Zamień wariant i tekst partii}
menuText P EditTrial "Sprawdź wariant" 0 \
  {Włącz/wyłącz tryb sprawdzania wariantów}
menuText P EditStrip "Usuń" 2 \
  {Usuń komentatarze i warianty}
menuText P EditUndo "Undo" 0 {Cofnij zmianę w ostatniej partii}
menuText P EditRedo "Redo" 0
menuText P EditStripComments "Komentarze" 0 \
  {Usuń wszystkie komentarze z aktualnej partii}
menuText P EditStripVars "Warianty" 0 \
  {Usuń wszystkie warianty z aktualnej partii}
menuText P EditStripBegin "Poprzednie posunięcia" 0 \
  {Usuń wszystkie posunięcia do bieżącej pozycji}
menuText P EditStripEnd "Następne posunięcia" 0 \
  {Usuń wszystkie posunięcia od bieżącej pozycji do końca partii}
menuText P EditReset "Opróżnij schowek" 0 \
  {Opróżnij schowek bazy}
menuText P EditCopy "Kopiuj partię do schowka" 0 \
  {Kopiuj partię do schowka}
menuText P EditPaste "Wklej aktywną partię ze schowka" 0 \
  {Wklej aktywną partię ze schowka}
menuText P EditPastePGN "Wklej tekst ze schowka jako partię PGN..." 10 \
  {Zinterpretuj zawartość schowka jako partię w formacie PGN i wklej ją tutaj}
menuText P EditSetup "Ustaw pozycję początkową..." 6 \
  {Ustaw pozycję początkową partii}
menuText P EditCopyBoard "Kopiuj pozycję" 7 \
  {Kopiuj aktualną pozycję w notacji FEN do schowka}
menuText P EditCopyPGN "Kopiuj PGN" 0 {}
menuText P EditPasteBoard "Ustaw pozycję ze schowka" 3 \
  {Ustaw pozycję ze schowka}

menuText P Game "Partia" 1
menuText P GameNew "Opuść partię" 0 \
  {Opuść partię, rezygnując z wszelkich zmian}
menuText P GameFirst "Pierwsza partia" 2 {Wczytaj pierwszą partię z filtra}
menuText P GamePrev "Pokaż poprzedniż partię" 0 \
  {Wczytaj poprzednią wyszukaną partię}
menuText P GameReload "Wczytaj ponownie aktualną partię"  10 \
  {Wczytaj partię ponownie, rezygnując z wszelkich zmian}
menuText P GameNext "Następna partia" 0 \
  {Wczytaj następną wyszukaną partię}
menuText P GameLast "Ostatnia partia" 5 {Wczytaj ostatnią partię z filtra}
menuText P GameRandom "Losowa partia z filtra" 8 {Wczytaj losową partię z filtra}
menuText P GameNumber "Wczytaj partię numer..." 17 \
  {Wczytaj partię wprowadzając jej numer}
menuText P GameReplace "Zapisz: zastąp partię..." 3 \
  {Zapisz partię, zastąp poprzednią wersję}
menuText P GameAdd "Zapisz: dodaj nową partię..." 8 \
  {Zapisz tę partię jako nowa partię w bazie}
menuText P GameInfo "Ustaw informacje o partii" 0
menuText P GameBrowse "Przeglądaj partie" 0
menuText P GameList "Lista partii" 0
menuText P GameDelete "Usuń partię" 0
menuText P GameDeepest "Rozpoznaj debiut" 0 \
  {Przejdź do najdłuższego wariantu z książki debiutowej}
menuText P GameGotoMove "Przejdź do posunięcia nr..." 13 \
  {Przejdź do posunięcia o podanym numerze}
menuText P GameNovelty "Znajdź nowinkę..." 7 \
  {Znajdź pierwsze posunięcie partii niegrane wcześniej}
menuText P Search "Szukaj" 0
menuText P SearchReset "Resetuj filtr" 0 \
  {Wstaw wszystkie partie do filtra}
menuText P SearchNegate "Odwróć filtr" 0 {Zamień partie w filtrze i poza nim}
menuText P SearchEnd "Przejdź do ostatniego filtra" 0
menuText P SearchCurrent "Aktualna pozycja..." 0 \
  {Szukaj aktualnej pozycji}
menuText P SearchHeader "Nagłówek..." 0 \
  {Szukaj informacji o nagłówkach (nazwiska, nazwy turnieju itp.)}
menuText P SearchMaterial "Materiał/wzorzec..." 0 \
  {Szukaj według materiału lub wzorca}
menuText P SearchMoves {Posunięcia} 0 {}
menuText P SearchUsing "Stosuj plik poszukiwania..." 0 \
  {Szukaj stosując plik z opcjami poszukiwania}
# ====== TODO To be translated ======
menuText P Cloud "Cloud" 0
# ====== TODO To be translated ======
menuText P CloudMenuDownload "Download Lichess Games..." 0 {Download the newest games of a Lichess player into the current database}
# ====== TODO To be translated ======
menuText P CloudMenuBroadcast "Lichess Broadcasts..." 8 {Download the games of tournaments that Lichess broadcasts, into the current database}
# ====== TODO To be translated ======
menuText P CloudMenuToken "Lichess Token..." 8 {Enter the personal Lichess token for the opening explorer and faster game downloads}
# ====== TODO To be translated ======
menuText P CloudMenuCacheInfo "Cache Info" 6 {How many positions are in the Cloud Database cache}
# ====== TODO To be translated ======
menuText P CloudMenuClear "Clear Cache" 0 {Delete all positions received from the servers}
# ====== TODO To be translated ======
menuText P CloudMenuHelp "Help" 0 {Help for the Cloud Database window}

menuText P Windows "Okna" 1
menuText P WindowsGameinfo {Pokaż informacje o partii} 0 {Otwórz/zamknij okno informacji o partii}
menuText P WindowsComment "Edytor komentarzy" 0 \
  {Otwórz/zamknij edytor komentarzy}
menuText P WindowsGList "Lista partii" 0 {Otwórz/zamknij listę partii}
menuText P WindowsPGN "Okno PGN" 0 {Otwórz/zamknij (zapis partii) PGN }
menuText P WindowsCross "Tabela turniejowa" 0 {Pokaż tabelę turniejową dla aktualnej partii}
menuText P WindowsPList "Zawodnicy" 2 {Otwórz/zamknij przeglądarkę zawodników}
menuText P WindowsTmt "Turnieje" 0 {Otwórz/zamknij przeglądarkę turniejów}
menuText P WindowsSwitcher "Przełącznik baz" 12 \
  {Otwórz/zamknij przełącznik baz}
menuText P WindowsMaint "Zarządzanie bazą" 0 \
  {Otwórz/zamknij okno zarządzania bazą}
menuText P WindowsECO "Przeglądarka kodów debiutowych" 0 \
  {Otwórz/zamknij przeglądarkę kodów debiutowych}
menuText P WindowsStats "Statystyka" 0 \
  {Otwórz/zamknij statystykę}
menuText P WindowsTree "Drzewo wariantów" 0 {Otwórz/zamknij drzewo wariantów}
menuText P WindowsTB "Tablica końcówek" 8 \
  {Otwórz/zamknij okno tablicy końcówek}
menuText P WindowsBook "Książka debiutowa" 0 {Otwórz/zamknij książkę debiutową}
# ====== AI translated ======
menuText P WindowsCloud "Baza w chmurze" 7 {Otwórz/zamknij okno bazy w chmurze (chessdb.cn)}
menuText P WindowsCorrChess "Gra korespondencyjna" 0 {Otwórz/zamknij okno gry korespondencyjnej}

menuText P Tools "Narzędzia" 0
menuText P ToolsAnalysis "Program analizujący..." 8 \
  {Uruchom/zatrzymaj program analizujący}
menuText P ToolsEmail "Zarządzanie pocztą e-mail" 0 \
  {Otwórz/zamknij zarządzanie adresami e-mail}
menuText P ToolsFilterGraph "Uśredniony wykres filtra" 7 \
  {Otwórz/zamknij wykres filtra w przeliczeniu na 1000 partii}
menuText P ToolsAbsFilterGraph "Wykres filtra" 7 {Otwórz/zamknij wykres filtra}
menuText P ToolsOpReport "Raport debiutowy" 0 \
  {Utwórz raport debiutowy dla aktualnej pozycji}
menuText P ToolsTracker "Śledzenie figur"  1 {Otwórz/zamknij okno śledzenia figur} 
menuText P ToolsTraining "Trening"  0 {Narzędzia do treningu taktyki i debiutów}
menuText P ToolsComp "Turniej komputerowy" 2 {Turniej programów komputerowych}
menuText P ToolsTacticalGame "Partia taktyczna"  0 {Rozegraj partię z taktyką}
menuText P ToolsSeriousGame "Partia turniejowa"  1 {Rozegraj partię turniejową}
menuText P ToolsTrainTactics "Taktyka"  0 {Rozwiązuj zadania taktyczne}
# ====== AI translated ======
menuText P ToolsTrainOpening "Trening debiutów" 8 {Trening repertuaru}
menuText P ToolsTrainCalvar "Liczenie wariantów"  0 {Ćwicz liczenie wariantów}
menuText P ToolsTrainFindBestMove "Znajdź najlepszy ruch"  0 {Znajdź najlepszy ruch}
menuText P ToolsTrainFics "Internet"  0 {Graj w szachy na freechess.org}
menuText P ToolsBookTuning "Konfiguracja książki debiutowej" 0 {Konfiguruj książkę debiutową}

menuText P ToolsMaint "Obsługa" 1 {Narzędzia obsługi bazy Scid}
menuText P ToolsMaintWin "Obsługa" 0 \
  {Otwórz/zamknij obsługę bazy Scid}
# ====== AI translated ======
menuText P ToolsMaintExtra "Dodatkowe znaczniki" 0 {Dodatkowe znaczniki}
menuText P ToolsMaintCompact "Porządkuj bazę..." 0 \
  {Porządkuj bazę, usuwając skasowane partie i nieużywane nazwiska}
menuText P ToolsMaintClass "Klasyfikacja debiutowa partii..." 0 \
  {Przelicz klasyfikację debiutowa wszystkich partii}
menuText P ToolsMaintSort "Sortuj bazę..." 0 \
  {Sortuj wszystkie partie w bazie}
menuText P ToolsMaintDelete "Usuń podwójne partie..." 0 \
  {Szukaj podwójnych partii i oznacz je do skasowania}
menuText P ToolsMaintTwin "Wyszukiwanie podwójnych partii" 0 \
  {Otwórz/uaktualnij wyszukiwanie podwójnych partii}
menuText P ToolsMaintNameEditor "Edytor nazwisk" 0 \
  {Otwórz/zamknij edytor nazwisk}
menuText P ToolsMaintNamePlayer "Sprawdź pisownię nazwisk..." 17 \
  {Sprawdź pisownię nazwisk przy pomocy pliku nazwisk}
menuText P ToolsMaintNameEvent "Sprawdź pisownię nazw zawodów..." 22 \
  {Sprawdź pisownię nazw zawodów przy pomocy pliku turniejów}
menuText P ToolsMaintNameSite "Sprawdź pisownię nazw miejscowości..." 22 \
  {Sprawdź pisownię nazw miejscowości przy pomocy pliku miejscowości}
menuText P ToolsMaintNameRound "Sprawdź numery rund..." 15 \
  {Sprawdź numery rund przy pomocy pliku}
# ====== AI translated ======
menuText P ToolsMaintFixBase "Napraw bazę" 0 {Spróbuj naprawić uszkodzoną bazę}

menuText P ToolsConnectHardware "Podłącz urządzenie" 0 {Podłącz zewnętrzne urządzenie}
menuText P ToolsConnectHardwareConfigure "Konfiguruj..." 0 {Konfiguruj zewnętrzne urządzenie i połączenie}
menuText P ToolsConnectHardwareNovagCitrineConnect "Podłącz Novag Citrine" 0 {Podłącz Novag Citrine}
menuText P ToolsConnectHardwareInputEngineConnect "Podłącz urządzenie wejściowe" 0 {Podłącz urządzenie wejściowe, na przykład DGT}
menuText P ToolsPInfo "Informacje o zawodniku"  0 \
  {Otwórz/odśwież okno informacji o zawodniku}
menuText P ToolsPlayerReport "Raport o graczu" 9 \
  {Utwórz raport o graczu} 
menuText P ToolsRating "Wykres rankingu" 0 \
  {Wykres historii rankingu grających partię}
menuText P ToolsScore "Wykres wyników" 1 {Pokaż wykres wyników}
menuText P ToolsExpCurrent "Eksportuj partię" 0 \
  {Zapisz partię do pliku tekstowego}
menuText P ToolsExpCurrentPGN "Do pliku PGN..." 9 \
  {Zapisz partię do pliku PGN}
menuText P ToolsExpCurrentHTML "Do pliku HTML..." 9 \
  {Zapisz partię do pliku HTML}
menuText P ToolsExpCurrentHTMLJS "Eksportuj partię do HTML z JavaScriptem..." 15 {Zapisz aktualną partię do pliku HTML z JavaScriptem}  
menuText P ToolsExpCurrentLaTeX "Do pliku LaTeX-a..." 9 \
  {Zapisz partię do pliku LaTeX-a}
# ====== AI translated ======
menuText P ToolsExpFilter "Eksportuj wszystkie partie z filtra" 10 {Zapisz wszystkie partie z filtra do pliku tekstowego}
menuText P ToolsExpFilterPGN "Do pliku PGN..." 9 \
  {Zapisz wyszukane partie do pliku PGN}
menuText P ToolsExpFilterHTML "Do pliku HTML..." 9 \
  {Zapisz wyszukane partie do pliku HTML}
menuText P ToolsExpFilterHTMLJS "Eksportuj filtr do HTML z Javascriptem..." 17 {Zapisz wszystkie partie w filtrze do pliku HTML z Javascriptem}  
menuText P ToolsExpFilterLaTeX "Do pliku LaTeX..." 9 \
  {Zapisz wyszukane partie do pliku LaTeX}
# ====== AI translated ======
menuText P ToolsExpFilterEPD "Eksportuj filtr do EPD/FEN" 19 {Zapisz wszystkie partie z filtra do pliku EPD}
# ====== AI translated ======
menuText P ToolsExpFilterGames "Eksportuj listę partii do tekstu" 26 {Wydrukuj sformatowaną listę partii.}
menuText P ToolsImportOne "Wklej partię w formacie PGN..." 0 \
  {Pobierz partię z pliku PGN}
menuText P ToolsImportFile "Importuj plik PGN..." 2 \
  {Pobierz partie z pliku PGN}
menuText P ToolsStartEngine1 "Uruchom program 1" 0  {Uruchom program 1}
menuText P ToolsStartEngine2 "Uruchom program 2" 0  {Uruchom program 2}
menuText P ToolsScreenshot "Zrzut ekranu" 0

menuText P Play "Gra" 0
menuText P CorrespondenceChess "Szachy korespondencyjne" 0 {Funkcje do gry korespondencyjnej przez e-mail i Xfcc}
menuText P CCConfigure "Konfiguruj..." 0 {Konfiguruj ustawienia i narzędzia zewnętrzne}
menuText P CCConfigRelay "Konfiguruj obserwowane..." 1 {Konfiguruj obserwowane partie}
menuText P CCOpenDB "Otwórz bazę..." 0 {Otwórz domyślną bazę korespondencyjną}
menuText P CCRetrieve "Pobierz partie" 0 {Pobierz partie zewnętrznym narzędziem Xfcc}
menuText P CCInbox "Przetwórz skrzynkę wejściową" 0 {Przetwórz wszystkie pliki w skrzynce wejściowej}
menuText P CCSend "Wyślij posunięcie" 0 {Wyślij posunięcie przez e-mail lub zewnętrzne narzędzie Xfcc}
menuText P CCResign "Poddaj się" 0 {Poddaj się (nie przez e-mail)}
menuText P CCClaimDraw "Reklamuj remis" 0 {Wyślij posunięcie i reklamuj remis (nie przez e-mail)}
menuText P CCOfferDraw "Zaproponuj remis" 0 {Wyślij posunięcie i zaproponuj remis (nie przez e-mail)}
menuText P CCAcceptDraw "Przyjmij remis" 0 {Przyjmij propozycję remisu (nie przez e-mail)}
menuText P CCNewMailGame "Nowa partia e-mail..." 0 {Rozpocznij nową partię e-mail}
menuText P CCMailMove "Wyślij posunięcie przez e-mail..." 0 {Wyślij posunięcie przez e-mail}
menuText P CCGamePage "Strona partii..." 0 {Otwórz stronę partii w przeglądarce}
menuText P CCEditCopy "Kopiuj listę partii do schowka" 0 {Skopiuj listę partii w formacie CSV do schowka}

menuText P Options "Opcje" 0
menuText P OptionsBoard "Szachownica" 0 {Konfiguracja wyglądu szachownicy}
menuText P OptionsColour "Kolor tła" 0 {Domyślny kolor tła}
# ====== AI translated ======
menuText P OptionsBackColour "Tło" 0 {Domyślny kolor tła elementów tekstowych}
# ====== AI translated ======
menuText P OptionsBackColourGlobal "Globalny" 0 {Globalny kolor tła}
# ====== AI translated ======
menuText P OptionsMainLineColour "Kolor linii głównej" 6 {Strzałki linii głównej}
# ====== AI translated ======
menuText P OptionsVarLineColour "Kolor wariantu" 6 {Strzałki wariantów}
# ====== AI translated ======
menuText P OptionsEngineLineColour "Kolor silnika" 6 {Strzałki silnika}
# ====== AI translated ======
menuText P OptionsArrows "Strzałki" 0 {Opcje strzałek}
# ====== AI translated ======
menuText P OptionsArrowsWidth "Szerokość" 0 {Grubość strzałek na szachownicy}
# ====== AI translated ======
menuText P OptionsArrowsLength "Długość" 0 {Długość strzałek na szachownicy}
# ====== AI translated ======
menuText P OptionsArrowsEngineColour "Strzałki silnika" 9 {Opcje strzałek silnika}
# ====== AI translated ======
menuText P OptionsArrowsEngineFixed "Zwykły kolor" 0 {Najlepsza strzałka w kolorze silnika, pozostałe szare}
# ====== AI translated ======
menuText P OptionsArrowsEngineRelative "Sygnalizator (względny)" 14 {Koloruj strzałki według straty oceny względem najlepszego wariantu: zielony, żółty, pomarańczowy, czerwony}
# ====== AI translated ======
menuText P OptionsArrowsEngineAbsolute "Sygnalizator (bezwzględny)" 14 {Koloruj strzałki według bezwzględnej oceny, jak pasek kolorów MultiPV}
# ====== AI translated ======
menuText P OptionsArrowsEngineChange "Zmień kolor..." 6 {Wybierz kolor strzałek silnika}
# ====== AI translated ======
menuText P OptionsArrowsEngineLabelsOff "Opisy: brak" 7 {Bez liczb na strzałkach silnika}
# ====== AI translated ======
menuText P OptionsArrowsEngineLabelsPV "Opisy: miejsce" 7 {Pokaż miejsce wariantu MultiPV na każdej strzałce}
# ====== AI translated ======
menuText P OptionsArrowsEngineLabelsDiff "Opisy: różnica" 7 {Pokaż różnicę oceny względem najlepszego wariantu na każdej strzałce}
# ====== AI translated ======
menuText P OptionsArrowsEngineLabelsScore "Opisy: ocena" 7 {Pokaż ocenę silnika w dziesiątych częściach piona na każdej strzałce}
# ====== AI translated ======
menuText P OptionsArrowsEngineThick "Grubsze strzałki dla lepszych wariantów" 0 {Rysuj lepsze warianty grubszymi strzałkami}
# ====== TODO To be translated ======
# ====== AI translated ======
menuText P OptionsRowColour "Wiersze" 0 {Domyślny kolor wierszy drzewa/książki}
# ====== AI translated ======
menuText P OptionsHighlightColour "Wyróżnienie" 0 {Domyślny kolor wyróżnienia tekstu}
# ====== AI translated ======
menuText P OptionsSwitcherColour "Przełącznik baz" 0 {Domyślny kolor przełącznika baz}
# ====== AI translated ======
menuText P OptionsProgressColour "Pasek postępu" 6 {Domyślny kolor paska postępu}
# ====== AI translated ======
menuText P OptionsScoreColour "Kolor wykresu oceny" 14
# ====== AI translated ======
menuText P OptionsScoreBarColour "Bieżące posunięcie na wykresie" 0
menuText P OptionsNames "Moje nazwiska" 0 {Modyfikuj listę moich graczy}
menuText P OptionsExport "Eksport" 0 {Zmień opcje eksportu tekstu}
menuText P OptionsFonts "Czcionka" 0 {Zmień czcionkę}
menuText P OptionsFontsRegular "Podstawowa" 0 {Zmień podstawową czcionkę}
menuText P OptionsFontsMenu "Menu" 0 {Zmień czcionkę menu} 
menuText P OptionsFontsSmall "Mała" 0 {Zmień małą czcionkę}
menuText P OptionsFontsFixed "Stała" 0 {Zmień czcionkę stałej szerokości}
# ====== AI translated ======
menuText P OptionsEvalbar "Pasek oceny" 6 {Opcje paska oceny}
menuText P OptionsGInfo "Informacje o partii" 0 {Sposób wyświetlania informacji o partii}
menuText P OptionsFics "FICS" 0
menuText P OptionsFicsAuto "Autopromote Królowa" 0
# ====== AI translated ======
menuText P OptionsFicsClk "Zapisuj czasy zegara" 8
menuText P OptionsFicsColour "Kolor tekstu" 0
# ====== AI translated ======
menuText P OptionsFicsSize "Rozmiar szachownicy" 0
# ====== AI translated ======
menuText P OptionsFicsButtons "Przyciski użytkownika" 10
# ====== AI translated ======
menuText P OptionsFicsCommands "Polecenia startowe" 10
menuText P OptionsFicsNoRes "Bez rezultatu" 0
menuText P OptionsFicsNoReq "Bez wyzwania" 0
# ====== AI translated ======
menuText P OptionsFicsPremove "Zezwól na premove" 10
# ====== AI translated ======
menuText P OptionsEvalMain "Główna szachownica" 0
# ====== AI translated ======
menuText P OptionsEvalBrowser "Przeglądarki partii" 0
# ====== AI translated ======
menuText P OptionsEvalFics "Szachownice FICS" 12
# ====== AI translated ======
menuText P OptionsEvalTime "Czas oceny" 0 {Czas szybkiej analizy}
# ====== AI translated ======
menuText P OptionsEvalScale "Skala" 1 {Skala paska oceny}
# ====== AI translated ======
menuText P OptionsEvalTicks "Pokaż podziałkę" 6
# ====== AI translated ======
menuText P OptionsEvalLog "Ocena logarytmiczna" 6
menuText P OptionsLanguage "Język" 0 {Wybierz język}
menuText P OptionsMovesTranslatePieces "Tłumacz oznaczenia figur" 0 {Tłumacz pierwsze litery figur}
menuText P OptionsMovesHighlightLastMove "Podświetl ostatnie posunięcie" 0 {Podświetl ostatnie posunięcie}
menuText P OptionsMovesHighlightLastMoveDisplay "Pokaż" 0 {Pokaż ostatnie posunięcie}
menuText P OptionsMovesHighlightLastMoveWidth "Grubość" 0 {Grubość linii}
menuText P OptionsMovesHighlightLastMoveColor "Kolor" 0 {Kolor linii}
# ====== AI translated ======
menuText P OptionsMovesColorSelected "Kolor wybranego pola" 16 {Kolor posunięcia}
menuText P OptionsMoves "Posunięcia" 0 {Wprowadzanie posunięć}
menuText P OptionsMovesAsk "Zapytaj przed zastąpieniem posunięć" 0 \
  {Zapytaj przed zastąpieniem aktualnych posunięć}
menuText P OptionsMovesAnimate "Szybkość animacji" 1 \
  {Ustaw czas przeznaczony na animację jednego posunięcia} 
menuText P OptionsMovesDelay "Automatyczne przeglądanie..." 0 \
  {Ustaw opóźnienie przy automatycznym przeglądaniu partii}
menuText P OptionsMovesCoord "Posunięcia w formacie \"g1f3\"" 0 \
  {Akceptuj posunięcia wprowadzone w formacie "g1f3"}
# ====== AI translated ======
menuText P OptionsMovesSuggest "Pokaż podpowiedzi posunięć" 6 {Włącz/wyłącz podpowiedź posunięcia}
menuText P OptionsShowVarPopup "Pokaż okno wariantów" 0 {Włącz/wyłącz wyświetlanie okna wariantów}  
menuText P OptionsMovesSpace "Dodaj spację po numerze posunięcia" 0 {Dodawaj spację po numerze posunięcia}  
menuText P OptionsMovesKey "Automatyczne dopełnianie posunięć" 1 \
  {Wącz/wyłącz automatyczne dopełnianie posunięć wprowadzanych z klawiatury}
menuText P OptionsMovesShowVarArrows "Pokaż strzałki wariantów" 0 {Włącz/wyłącz strzałki pokazujące ruchy wariantów}
menuText P OptionsNumbers "Format zapisu liczb" 0 {Wybierz format zapisu liczb}
menuText P OptionsStartup "Start" 0 {Wybierz okna, które mają być widoczne po uruchomieniu programu}
menuText P OptionsTheme "Theme" 0 {Zmień wygląd interfejsu}
menuText P OptionsWindows "Okna" 0 {Opcje okien}
menuText P OptionsWindowsIconify "Minimalizuj wszystkie okna" 0 \
  {Schowaj wszystkie okna przy minimalizacji głównego okna}
menuText P OptionsWindowsRaise "Automatyczne uaktywnianie" 0 \
  {Automatycznie uaktywniaj niektóre okna (np. pasek postępu), gdy są zasłonięte}
menuText P OptionsSounds "Dźwięki..." 0 {Konfiguruj dźwięki zapowiadające ruchy}
menuText P OptionsWindowsDock "Zadokuj okna" 0 {Zadokuj okna}
menuText P OptionsWindowsSaveLayout "Zapamiętaj wygląd" 0 {Zapamiętaj wygląd}
menuText P OptionsWindowsRestoreLayout "Przywróć wygląd" 0 {Przywróć wygląd}
menuText P OptionsWindowsShowGameInfo "Pokaż informacje o partii" 0 {Pokaż informacje o partii}
menuText P OptionsWindowsAutoLoadLayout "Automatycznie ładuj pierwszy wygląd na starcie" 0 {Automatycznie ładuj pierwszy wygląd na starcie}
menuText P OptionsWindowsAutoResize "Automatycznie zmień rozmiar szachownicy" 0 {Automatycznie zmień rozmiar szachownicy}
menuText P OptionsWindowsFullScreen "Pełny ekran" 0 {Przełącz pełny ekran}
menuText P OptionsToolbar "Pasek narzędziowy" 6 \
  {Schowaj/pokaż pasek narzędziowy}
menuText P OptionsECO "Wczytaj książkę debiutową..." 16 \
  {Wczytaj plik z klasyfikacją debiutów}
menuText P OptionsSpell "Wczytaj plik sprawdzania pisowni..." 13 \
  {Wczytaj plik do sprawdzania pisowni nazwisk i nazw}
menuText P OptionsTable "Katalog z bazą końcówek..." 10 \
  {Wybierz bazę końcówek; użyte zostaną wszystkie bazy z tego katalogu}
menuText P OptionsRecent "Ostatnie pliki..." 0 \
  {Zmień liczbę ostatnio otwartych plików, wyświetlanych w menu Plik} 

menuText P OptionsBooksDir "Katalog książek debiutowych..." 0 {Ustaw katalog książek debiutowych}
menuText P OptionsTacticsBasesDir "Katalog baz..." 0 {Ustaw katalog baz treningowych}
menuText P OptionsInformant "Konfiguruj oceny Informatora" 0
menuText P OptionsSave "Zapamiętaj opcje" 0 \
  "Zapamiętaj wszystkie ustawienia w pliku $::optionsFile"
# ====== AI translated ======
menuText P OptionsSaveBases "Zapisz bazy jako domyślne" 17
menuText P OptionsAutoSave "Automatycznie zapisuj opcje" 0 \
  {Automatycznie zapisz opcje przy zamykaniu programu}

menuText P Help "Pomoc" 2
menuText P HelpContents "Spis treści" 0 {Pokaż spis treści pomocy} 
menuText P HelpIndex "Spis treści" 0 {Pokaż indeks pomocy}
menuText P HelpGuide "Krótki przewodnik" 0 {Pokaż krótki przewodnik}
menuText P HelpHints "Podpowiedzi" 0 {Pokaż podpowiedzi}
menuText P HelpContact "Informacja o autorze" 0 \
  {Pokaż informację o autorze i stronie Scid-a}
menuText P HelpTip "Porada dnia" 0 {Pokaż poradę Scida}
menuText P HelpStartup "Okno powitalne" 2 {Pokazuj okno startowe}
menuText P HelpAbout "O programie" 0 {Informacje o programie Scid}

# Game info box popup menu:
menuText P GInfoHideNext "Ukryj następne posunięcie" 0
menuText P GInfoShow "Strona na posunięciu" 0
menuText P GInfoCoords "Przełącz koordynaty" 0
menuText P GInfoMaterial "Pokaż materiał" 0
menuText P GInfoFEN "Pokaż pozycję w formacie FEN" 16
menuText P GInfoMarks "Pokazuj kolorowe pola i strzałki" 5 
menuText P GInfoWrap "Zawijaj długie linie" 0
menuText P GInfoFullComment "Pokaż cały komentarz" 6
menuText P GInfoPhotos "Pokaż zdjęcia" 5
menuText P GInfoTBNothing "Tablica końcówek: nic" 0
menuText P GInfoTBResult "Tablica końcówek: tylko wynik" 18
menuText P GInfoTBAll "Tablica końcówek: wszystko" 18
menuText P GInfoDelete "Usuń/przywróć tę partię" 0
menuText P GInfoMark "Włącz/wyłącz zaznaczenie tej partii" 0
# ====== AI translated ======
menuText P GInfoMenuBar "Pasek menu" 6
# ====== AI translated ======
menuText P GInfoToolBar "Pasek narzędzi" 6
# ====== AI translated ======
menuText P GInfoButtonBar "Pasek przycisków" 6
# ====== AI translated ======
menuText P GInfoStatusBar "Pasek stanu" 6
# ====== AI translated ======
menuText P GInfoEvalBar "Pasek oceny" 6
# ====== AI translated ======
translate P FlipBoard {Obróć szachownicę}
# ====== AI translated ======
translate P RaiseWindows {Przywołaj okna}
# ====== AI translated ======
translate P AutoPlay {Autoodtwarzanie}
# ====== AI translated ======
translate P TrialMode {Tryb próbny}
# ====== AI translated ======
translate P KeepOpen {Nie zamykaj po starcie}
# ====== AI translated ======
translate P BigIcons {Duże ikony}

# General buttons:
translate P Apply {Zastosuj}
translate P Back {Z powrotem}
translate P Browse {Przeglądaj}
translate P Cancel {Anuluj}
translate P Continue {Kontynuuj}
translate P Clear {Wyczyść}
translate P Close {Zamknij}
translate P Contents {Spis treści}
translate P Defaults {Domyślne}
translate P Delete {Usuń}
translate P Graph {Wykres}
translate P Help {Pomoc}
translate P Import {Pobierz}
translate P Index {Indeks}
translate P LoadGame {Wczytaj partię}
translate P BrowseGame {Przeglądaj partię}
translate P MergeGame {Dołącz partię}
translate P MergeGames {Połącz wszytkie partie}
translate P Preview {Podgląd}
translate P Revert {Odwróć}
translate P Save {Zapisz}
# ====== AI translated ======
translate P DontSave {Nie zapisuj}
translate P Search {Szukaj}
translate P Stop {Stop}
translate P Store {Zapamiętaj}
translate P Update {Uaktualnij}
translate P ChangeOrient {Zmień położenie okna}
translate P ShowIcons {Pokaż ikony}
# ====== AI translated ======
translate P ConfirmCopy {Potwierdź kopiowanie}
translate P None {Brak}
translate P First {Pierwsza}
translate P Current {Aktualną}
translate P Last {Ostatnią}
# ====== AI translated ======
translate P Font {Czcionka}
translate P Change {Zmień}
translate P Random {Losowo}

# General messages:
translate P game {partia}
translate P games {partie}
translate P move {posunięcie}
translate P moves {pos.}
translate P all {wszystkie}
translate P Yes {Tak}
translate P No {Nie}
translate P Both {Oba}
translate P King {Król}
translate P Queen {Hetman}
translate P Rook {Wieża}
translate P Bishop {Goniec}
translate P Knight {Skoczek}
translate P Pawn {Pion}
translate P White {Białe}
translate P Black {Czarne}
translate P Player {Gracz}
translate P Rating {Ranking}
translate P RatingDiff {Różnica rankingów}
translate P AverageRating {Średni ranking}
translate P Event {Turniej}
translate P Site {Miejsce}
translate P Country {Kraj}
translate P IgnoreColors {Ignoruj kolory}
# ====== AI translated ======
translate P MatchEnd {Tylko pozycja końcowa}
translate P Date {Data}
translate P EventDate {Turniej data}
translate P Decade {Dekada} 
translate P Year {Rok}
translate P Month {Miesiąc}
translate P Months {Styczeń Luty Marzec Kwiecień Maj Czerwiec Lipiec Sierpień Wrzesień Październik Listopad Grudzień}
translate P Days {N Pn Wt Śr Cz Pt So}
translate P YearToToday {Ostatni rok}
translate P Result {Wynik}
translate P Round {Runda}
translate P Length {Długość}
translate P ECOCode {Kod ECO}
translate P ECO {ECO}
translate P Deleted {Usunięta}
translate P SearchResults {Wyniki wyszukiwania}
translate P OpeningTheDatabase {Otwieranie bazy}
translate P Database {Bazy}
translate P Filter {Filtr}
translate P Reset {Przeładuj}
translate P IgnoreCase {Ignorować wielkość}
translate P noGames {brak partii}
translate P allGames {wszystkie partie}
translate P empty {brak}
translate P clipbase {schowek}
translate P score {punkty}
translate P Start {Pozycja}
translate P StartPos {Pozycja początkowa}
translate P Total {Razem}
translate P readonly {tylko do odczytu}
translate P altered {porzucone}
# ====== AI translated ======
translate P tagsDescript {Dodatkowe znaczniki (np.: Annotator "Anand")}
# ====== AI translated ======
translate P prevTags {Użyj poprzednich}
# ====== AI translated ======
translate P value {Wartość}

# Standard error messages:
translate P ErrNotOpen {To nie jest otwarta baza.} 
translate P ErrReadOnly {Ta baza jest tylko do odczytu; nie można jej zmienić.}
translate P ErrSearchInterrupted {Wyszukiwanie zostało przerwane. Wyniki będą niepełne.}

# Game information:
translate P twin {powtórzona}
translate P deleted {usunięta}
translate P comment {komentarz}
translate P hidden {ukryte}
translate P LastMove {Poprzednie}
translate P NextMove {następne}
translate P GameStart {Początek partii}
translate P LineStart {Początek wariantu}
translate P GameEnd {Koniec partii}
translate P LineEnd {Koniec wariantu}

# Player information:
translate P PInfoAll {wszystkie partie}
translate P PInfoFilter {partie z filtra}
translate P PInfoAgainst {Wyniki - }
translate P PInfoMostWhite {Najczęstsze debiuty białymi}
translate P PInfoMostBlack {Najczęstsze debiuty czarnymi}
translate P PInfoRating {Historia rankingu}
translate P PInfoBio {Biografia}
translate P PInfoEditRatings {Modyfikuj rankingi} 
translate P PinfoEditName {Edytuj Nazwisko}
translate P PinfoLookupName {Wyszukaj Nazwisko}

# Tablebase information:
translate P Draw {remis}
translate P stalemate {pat}
# ====== AI translated ======
translate P checkmate {mat}
translate P withAllMoves {po dowolnym posunięciu}
translate P withAllButOneMove {po dowolnym posunięciu oprócz}
translate P with {po}
translate P only {tylko}
translate P lose {przegrywają}
translate P loses {przegrywa}
translate P allOthersLose {inne posunięcia przegrywają}
translate P matesIn {matują w}
translate P longest {najlepsze}
translate P WinningMoves {Wygrywające posunięcia}
translate P DrawingMoves {Remisujące posunięcia} 
translate P LosingMoves {Przegrywające posunięcia} 
translate P UnknownMoves {Posunięcia o nieznanej ocenie} 

# Tip of the day:
translate P Tip {Porada}
translate P TipAtStartup {Pokaż poradę przy starcie}

# Tree window menus:
menuText P TreeFile "Plik" 0
menuText P TreeFileFillWithBase "Wypełnij bufor bazą" 0 {Wypełnij plik bufora wszystkimi partiami w aktualnej bazie}
menuText P TreeFileFillWithGame "Wypełnij bufor partią" 0 {Wypełnij plik bufora aktualną partią}
menuText P TreeFileCacheInfo "Informacje o buforze" 0 {Wyświetl informacje o wykorzystaniu bufora}
menuText P TreeFileSave "Zapisz bufor" 7 {Zapisz plik bufora (.stc)}
menuText P TreeFileFill "Twórz standardowy plik cache" 0 {Wstaw typowe pozycje debiutowe do bufora}
menuText P TreeFileBest "Najlepsze partie" 0 {Pokaż listę najlepszych partii}
menuText P TreeFileGraph "Pokaż wykres" 0 {Pokaż wykres dla tej gałęzi drzewa}
menuText P TreeFileCopy "Kopiuj drzewo do schowka" 0 \
  {Skopiuj drzewo ze statystykami do schowka}
menuText P TreeFileClose "Zamknij" 0 {Zamknij okno drzewa}
menuText P TreeMask "Maska" 0
menuText P TreeMaskNew "Nowa" 0 {Nowa maska}
menuText P TreeMaskOpen "Otwórz" 0 {Otwórz maskę}
menuText P TreeMaskOpenRecent "Otwórz ostatnią maskę" 0 {Otwórz ostatnią maskę}
menuText P TreeMaskSave "Zapisz" 0 {Zapisz maskę}
menuText P TreeMaskClose "Zamknij" 0 {Zamknij maskę}
# ====== AI translated ======
menuText P TreeMaskFillWithLine "Wypełnij linią" 0 {Wypełnij maskę wszystkimi poprzednimi posunięciami}
menuText P TreeMaskFillWithGame "Wypełnij maskę partią" 0 {Wypełnij maskę partią}
menuText P TreeMaskFillWithBase "Wypełnij maskę bazą" 0 {Wypełnij maskę wszystkimi partiami w bazie}
menuText P TreeMaskInfo "Informacje" 0 {Pokaż statystykę aktualnej maski}
menuText P TreeMaskDisplay "Pokaż mapę maski" 0 {Pokaż dane maski jako drzewo}
menuText P TreeMaskSearch "Znajdź" 0 {Znajdź w aktualnej masce}
menuText P TreeSort "Sortowanie" 0
menuText P TreeSortAlpha "Alfabetycznie" 0
menuText P TreeSortECO "Kod ECO" 0
menuText P TreeSortFreq "Częstość" 0
menuText P TreeSortScore "Punkty" 0
menuText P TreeOpt "Opcje" 0
menuText P TreeOptSlowmode "Tryb dokładny" 0 {Wolne uaktualnianie (duża dokładność)}
menuText P TreeOptFastmode "Tryb szybki" 0 {Tryb szybki (bez transpozycji)}
menuText P TreeOptFastAndSlowmode "Tryb mieszany" 0 {Tryb szybki, a potem dokładne uaktualnienie}
# ====== AI translated ======
menuText P TreeOptMultiCore "Użyj wielu rdzeni" 11 {Licz drzewo na wielu rdzeniach procesora}
menuText P TreeOptStartStop "Automatyczne odświeżanie" 0 {Włącz/wyłącz automatyczne odświeżanie drzewa}
menuText P TreeOptLock "Blokada" 0 {Zablokuj/odblokuj drzewo na aktualnej bazie}
menuText P TreeOptTraining "Trening" 0 {Włącz/wyłącz tryb treningowy}
# ====== AI translated ======
menuText P TreeOptShort "Krótki widok" 0 {Nie pokazuj Elo}
menuText P TreeOptAutosave "Automatyczny zapis bufora" 0 \
  {Automatycznie zapisz plik bufora przy wyjściu}
# ====== AI translated ======
menuText P TreeOptAutomask "Automatycznie wczytuj maskę" 0 {Wczytuj ostatnią maskę przy otwartym drzewie.}
menuText P TreeOptCacheSize "Wielkość bufora" 0 {Ustaw wielkość bufora}
# ====== AI translated ======
menuText P TreeOptShowBar "Pokaż pasek postępu" 12 {Pokaż pasek postępu drzewa.}
# ====== AI translated ======
menuText P TreeOptShowFrame "Pokaż pasek przycisków" 12 {Pokaż pasek przycisków drzewa.}
# ====== AI translated ======
menuText P TreeOptSmallFont "Własna czcionka" 7 {Użyj font_Small dla listy partii.}
# ====== AI translated ======
menuText P TreeOptSortBest "Sortuj najlepsze partie" 0 {Sortuj najlepsze partie według Elo.}
menuText P TreeHelp "Pomoc" 2
menuText P TreeHelpTree "Drzewo" 0
menuText P TreeHelpIndex "Spis treści" 0

translate P Training {Trening}
translate P LockTree {Blokada}
translate P TreeLocked {zablokowane}
translate P TreeBest {Najlepsze}
translate P TreeBestGames {Najlepsze partie}
translate P TreeAdjust {Ustaw filtr}
# Note: the next message is the tree window title row. After editing it,
# check the tree window to make sure it lines up with the actual columns.
translate P TreeTitleRow {    Pos.        Częstość   Wynik Remis  Rav Rperf Rok   ECO}
translate P TreeTitleRowShort {    Pos.        Częstość   Wynik Remis}
translate P TreeTotal: {RAZEM:}
translate P DoYouWantToSaveFirst {Zapisać najpierw}
translate P AddToMask {Dodaj do maski}
translate P RemoveFromMask {Usuń z maski}
translate P AddThisMoveToMask {Dodaj posunięcie do maski}
translate P SearchMask {Szukaj wedłu maski}
translate P DisplayMask {Wyświetl maskę}
# ====== AI translated ======
translate P MaskShowMarkers {Pokaż znaczniki}
# ====== AI translated ======
translate P MaskShowToolTips {Pokaż podpowiedzi}
translate P Nag {Kod NAG}
translate P Marker {Znacznik}
translate P Include {Dołącz}
translate P Exclude {Wyklucz}
translate P MainLine {Wariant główny}
translate P Bookmark {Zakładka}
translate P NewLine {Nowy wariant}
translate P ToBeVerified {Do sprawdzenia}
translate P ToTrain {Do przećwiczenia}
translate P Dubious {Wątpliwe}
translate P ToRemove {Do usunięcia}
translate P NoMarker {Bez znacznika}
translate P ColorMarker {Kolor}
translate P WhiteMark {Biały}
translate P GreenMark {Zielony}
translate P YellowMark {Żółty}
translate P BlueMark {Niebieski}
translate P RedMark {Czerwony}
translate P CommentMove {Komentuj posunięcie}
translate P CommentPosition {Komentuj pozycję}
translate P AddMoveToMaskFirst {Najpierw dodaj posunięcie do maski}
translate P OpenAMaskFileFirst {Najpierw otwórz plik maski}
# ====== AI translated ======
translate P positions {pozycji}
translate P Moves {Posunięcia}

# Finder window:
menuText P FinderFile "Plik" 0
menuText P FinderFileSubdirs "Przeszukuj podkatalogi" 0
menuText P FinderFileClose "Zamknij wyszukiwacza plików" 0
menuText P FinderSort "Sortowanie" 0
menuText P FinderSortType "Typ" 0
menuText P FinderSortSize "Rozmiar" 0
menuText P FinderSortMod "Zmieniony" 0
menuText P FinderSortName "Nazwa" 0
menuText P FinderSortPath "Ścieżka" 0
menuText P FinderTypes "Typy" 0
menuText P FinderTypesScid "Bazy Scid-a" 0
menuText P FinderTypesOld "Bazy Scid-a (stary format)" 1
menuText P FinderTypesPGN "Pliki PGN" 0
menuText P FinderTypesEPD "Książki debiutowe EPD" 0
menuText P FinderHelp "Pomoc" 2
menuText P FinderHelpFinder "Pomoc poszukiwacza plików" 1
menuText P FinderHelpIndex "Spis treści" 0
translate P FileFinder {Poszukiwacz plików}
translate P FinderDir {Katalog}
translate P FinderDirs {Katalogi}
translate P FinderFiles {Pliki}
translate P FinderUpDir {wyżej}
translate P FinderCtxOpen {Otwórz}
translate P FinderCtxBackup {Utwórz kopię}
translate P FinderCtxCopy {Kopiuj}
translate P FinderCtxMove {Przenieś}
translate P FinderCtxDelete {Usuń}
# ====== AI translated ======
translate P FinderCtxRename {Zmień nazwę}
# ====== AI translated ======
translate P FinderDirOpen {Otwórz folder}

# Player finder:
menuText P PListFile "Plik" 0
menuText P PListFileUpdate "Uaktualnij" 0
menuText P PListFileClose "Zamknij przeglądarkę zawodników" 0
menuText P PListSort "Sortowanie" 0
menuText P PListSortName "Nazwisko" 0
menuText P PListSortElo "Elo" 0
menuText P PListSortGames "Partie" 0
menuText P PListSortOldest "Najstarsza" 0
menuText P PListSortNewest "Najnowsza" 0
# ====== AI translated ======
menuText P PListSortCountry "Kraj" 0

# Tournament finder:
menuText P TmtFile "Plik" 0
menuText P TmtFileUpdate "Uaktualnij" 0
menuText P TmtFileClose "Zamknij turnieje" 0
menuText P TmtSort "Sortowanie" 0
menuText P TmtSortDate "Data" 0
menuText P TmtSortPlayers "Zawodnicy" 0
menuText P TmtSortGames "Partie" 0
menuText P TmtSortElo "Elo" 0
menuText P TmtSortSite "Miejsce" 0
menuText P TmtSortEvent "Turniej" 0
menuText P TmtSortWinner "Zwycięzca" 0
translate P TmtLimit "Wielkość listy"
translate P TmtMeanElo "Min. średnie ELO"
translate P TmtNone "Nie znaleziono turniejów."

# Graph windows:
menuText P GraphFile "Plik" 0
menuText P GraphFileColor "Zapisz jako kolorowy PostScript" 12
menuText P GraphFileGrey "Zapisz jako zwykły PostScript..." 0
# ====== AI translated ======
menuText P GraphFilePreview "Dodaj oceny z podglądu do partii" 0
menuText P GraphFileClose "Zamknij okno" 6
menuText P GraphOptions "Opcje" 0
menuText P GraphOptionsWhite "Białe" 0
menuText P GraphOptionsBlack "Czarne" 0
# ====== AI translated ======
menuText P GraphOptionsDots "Pokaż punkty" 6
# ====== AI translated ======
menuText P GraphOptionsSpelling "Rankingi z pliku pisowni" 0
# ====== AI translated ======
menuText P GraphOptionsBar "Wyróżnij bieżące posunięcie" 0
# ====== AI translated ======
menuText P GraphOptionsLine "Oceń bieżące posunięcie" 0
menuText P GraphOptionsBoth "Oba kolory" 1
menuText P GraphOptionsPInfo "Gracz z Informacji o graczu" 0
translate P GraphFilterTitle "Filtr: częstość na 1000 partii" 
translate P GraphAbsFilterTitle "Wykres filtra: częstość partii"
translate P ConfigureFilter {Konfiguruj oś X: rok, ranking i posunięcia}
translate P FilterEstimate "Oszacuj"
translate P TitleFilterGraph "Scid: wykres filtra"

# Analysis window:
translate P AddVariation {Dodaj wariant}
translate P AddAllVariations {Dodaj wszystkie warianty}
translate P AddMove {Dodaj posunięcie}
translate P Annotate {Komentuj}
translate P ShowAnalysisBoard {Pokaż pozycję końcową}
translate P ShowInfo {Pokaż informacje o programie}
translate P FinishGame {Zakończ partię}
translate P StopEngine {Zatrzymaj program}
translate P StartEngine {Uruchom program}
# ====== AI translated ======
translate P ExcludeMove {Wyklucz posunięcie}
translate P LockEngine {Zablokuj program na analizie aktualnej pozycji}
translate P AnalysisCommand {Program do analizy}
translate P PreviousChoices {Poprzednie programy}
translate P AnnotateTime {Czas między ruchami (w sekundach)}
translate P AnnotateWhich {Dodaj warianty}
translate P AnnotateAll {Dla obu stron}
translate P AnnotateAllMoves {Wszystkie}
translate P AnnotateWhite {Dla białych}
translate P AnnotateBlack {Dla czarnych}
translate P AnnotateNotBest {Tylko posunięcia lepsze niż w partii}
translate P AnnotateBlundersOnly {Tylko oczywiste błędy}
# ====== AI translated ======
translate P BlundersNotBest {Podstawki/nie najlepsze}
translate P AnnotateTitle {Konfiguracja komentarza}
# ====== AI translated ======
translate P AnnotateMissedMates {Przeoczone/krótsze maty}
# ====== AI translated ======
translate P AnnotateEnd {Na końcu partii}
translate P BlundersThreshold {Granica błędu}
# ====== AI translated ======
translate P ScoreFormat {Format oceny}
translate P CutOff {Odcięcie}
translate P LowPriority {Niski priorytet CPU} 
translate P LogEngines {Loguj enginy}
translate P LogName {Dodaj Nazwisko}
# ====== AI translated ======
translate P MaxPly {Maks. półruchów}
translate P ClickHereToSeeMoves {Kliknij, by zobaczyć posunięcia}
translate P ConfigureInformant {Konfiguruj oceny Informatora}
translate P Informant!? {Ciekawe posunięcie}
translate P Informant? {Błąd}
translate P Informant?? {Poważny błąd}
translate P Informant?! {Wątpliwe posunięcie}
translate P Informant+= {Niewielka przewaga}
translate P Informant+/- {Wyraźna przewaga}
translate P Informant+- {Rozstrzygająca przewaga}
translate P Informant++- {Wygrana}
translate P Book {Książka debiutowa}
# ====== AI translated ======
translate P OtherBook {Inne posunięcia}
# ====== AI translated ======
translate P Alphabetical {Alfabetycznie}
# ====== AI translated ======
translate P TwoBooks {Dwie książki}

# Analysis Engine open dialog:
translate P EngineList {Programy szachowe}
# ====== AI translated ======
translate P EngineKey {Klawisz}
# ====== AI translated ======
translate P EngineType {Typ}
translate P EngineName {Nazwa}
translate P EngineCmd {Polecenie}
translate P EngineArgs {Parametry} 
translate P EngineDir {Katalog}
translate P EngineElo {Elo}
translate P EngineTime {Data}
translate P EngineNew {Dodaj}
translate P EngineEdit {Edytuj}
translate P EngineRequired {Pola wytłuszczone są konieczne; reszta opcjonalna} 

# Stats window menus:
menuText P StatsFile "Plik" 0
menuText P StatsFilePrint "Zapisz do pliku..." 7
menuText P StatsFileClose "Zamknij" 0
menuText P StatsOpt "Opcje" 0

# PGN window menus:
menuText P PgnFile "Plik" 0
menuText P PgnFileCopy "Kopiuj partię do schowka" 0
menuText P PgnFilePrint "Zapisz do pliku..." 7
menuText P PgnFileClose "Zamknij" 0
menuText P PgnOpt "Wygląd" 0
menuText P PgnOptColor "Wyświetlanie w kolorach" 0
menuText P PgnOptShort "Krótki (3-wierszowy) nagłówek" 0
menuText P PgnOptSymbols "Symbole Informatora" 0
menuText P PgnOptIndentC "Wcinaj komentarze" 7
menuText P PgnOptIndentV "Wcinaj warianty" 7
menuText P PgnOptColumn "Kolumny (jedno posunięcie w wierszu)" 0
menuText P PgnOptSpace "Spacja po numerze ruchu" 0
menuText P PgnOptStripMarks "Usuń kody kolorowych pól i strzałek" 0
menuText P PgnOptCenter "Bieżący ruch na środku" 0
menuText P PgnOptChess "Użyj czcionki szachowej" 0
menuText P PgnOptScrollbar "Pasek przewijania" 0
menuText P PgnOptBoldMainLine "Wytłuść tekst partii" 2
menuText P PgnColor "Kolory" 0
menuText P PgnColorHeader "Nagłówek..." 0
menuText P PgnColorAnno "Uwagi..." 3
menuText P PgnColorComments "Komentarze..." 0
menuText P PgnColorVars "Warianty..." 0
menuText P PgnColorBackground "Tło..." 0
menuText P PgnColorMain "Główny wariant..." 0
menuText P PgnColorCurrent "Tło aktualnego posunięcia..." 1
menuText P PgnColorNextMove "Tło następnego posunięcia..." 0
menuText P PgnHelp "Pomoc" 2
menuText P PgnHelpPgn "PGN" 0
menuText P PgnHelpIndex "Spis treści" 0
translate P PgnWindowTitle {Tekst partii - partia  %u}

# Crosstable window menus:
menuText P CrosstabFile "Plik" 0
menuText P CrosstabFileText "Zapisz w pliku tekstowym..." 15
menuText P CrosstabFileHtml "Zapisz w pliku HTML..." 15
menuText P CrosstabFileLaTeX "Zapisz w pliku LaTeX-a..." 15
menuText P CrosstabFileClose "Zamknij" 0
menuText P CrosstabEdit "Edytuj" 0
menuText P CrosstabEditEvent "Turniej" 0
menuText P CrosstabEditSite "Miejsce" 0
menuText P CrosstabEditDate "Data" 0
menuText P CrosstabOpt "Wyświetlanie" 0
menuText P CrosstabOptColorPlain "Zwykły tekst" 0
menuText P CrosstabOptColorHyper "Hipertekst" 0
# ====== AI translated ======
menuText P CrosstabOptTieWin "Dogrywka według wygranych" 16
# ====== AI translated ======
menuText P CrosstabOptTieHead "Dogrywka według wyniku bezpośredniego" 16
menuText P CrosstabOptThreeWin "3 punkty za wygraną" 1
menuText P CrosstabOptAges "Wiek" 0
menuText P CrosstabOptNats "Narodowość" 0
menuText P CrosstabOptTallies "Zwycięstwo/Przegrana/Remis" 0
menuText P CrosstabOptRatings "Ranking" 0
menuText P CrosstabOptTitles "Tytuł" 0
menuText P CrosstabOptBreaks "Punkty pomocnicze" 1
menuText P CrosstabOptDeleted "Uwzględniaj usunięte partie" 0
menuText P CrosstabOptColors "Kolory (tylko szwajcar)" 0
# ====== AI translated ======
menuText P CrosstabOptColorRows "Kolorowe wiersze" 0
# ====== AI translated ======
menuText P CrosstabOptRowsColor "Kolor wierszy" 6 {Domyślny kolor wierszy tabeli turniejowej}
menuText P CrosstabOptColumnNumbers "Numerowane kolumny (tylko turniej kołowy)" 0
menuText P CrosstabOptGroup "Grupuj po liczbie punktów" 0
menuText P CrosstabSort "Sortowanie" 0
menuText P CrosstabSortName "Nazwisko" 0
menuText P CrosstabSortRating "Ranking" 0
menuText P CrosstabSortScore "Punkty" 0
menuText P CrosstabSortCountry "Kraj" 0
# todo
menuText P CrosstabType "Format" 0
menuText P CrosstabTypeAll "Turniej kołowy" 0
menuText P CrosstabTypeSwiss "Szwajcar" 0
menuText P CrosstabTypeKnockout "Knockout" 0
menuText P CrosstabTypeAuto "Automatycznie" 0
menuText P CrosstabHelp "Pomoc" 2
menuText P CrosstabHelpCross "Tabela turniejowa" 0
menuText P CrosstabHelpIndex "Spis treści" 0
translate P SetFilter {Ustaw filtr}
translate P AddToFilter {Dodaj do filtra}
translate P Swiss {Szwajcar}
translate P Category {Kategoria} 

# Opening report window menus:
menuText P OprepFile "Plik" 0
menuText P OprepFileText "Zapisz w pliku tekstowym..." 15
menuText P OprepFileHtml "Zapisz w pliku HTML..." 15
menuText P OprepFileLaTeX "Zapisz w pliku LaTeX-a..." 15
menuText P OprepFileOptions "Opcje" 2
menuText P OprepFileClose "Zamknij okno raportu" 0
menuText P OprepFavorites "Ulubione" 1 
menuText P OprepFavoritesAdd "Dodaj raport..." 0 
menuText P OprepFavoritesEdit "Modyfikuj ulubione..." 0
menuText P OprepFavoritesGenerate "Twórz raporty..." 0 
menuText P OprepHelp "Pomoc" 2
menuText P OprepHelpReport "Pomoc raportu debiutowego" 0
menuText P OprepHelpIndex "Spis treści" 0
menuText P EnableWheelmouse {Włącz kółko myszy } 0

# Header search:
translate P HeaderSearch {Wyszukiwanie wg nagłówka}
translate P EndSideToMove {Strona na posunięciu po zakończeniu partii}
translate P GamesWithNoECO {Partie bez ECO?}
translate P GameLength {Długość}
translate P FindGamesWith {Znajdź partie}
translate P StdStart {cała partia}
translate P Promotions {z promocją}
# ====== AI translated ======
translate P UnderPromo {Słab. prom.}
translate P Comments {Komentarze}
translate P Variations {Warianty}
translate P Annotations {Uwagi}
translate P DeleteFlag {Usuwanie}
translate P WhiteOpFlag {Debiut - białe}
translate P BlackOpFlag {Debiut - czarne}
translate P MiddlegameFlag {Gra środkowa}
translate P EndgameFlag {Końcówka}
translate P NoveltyFlag {Nowinka}
translate P PawnFlag {Struktura pionowa}
translate P TacticsFlag {Taktyka}
translate P QsideFlag {Gra na skrzydle hetmańskim}
translate P KsideFlag {Gra na skrzydle królewskim}
translate P BrilliancyFlag {Nagroda za piękność}
translate P BlunderFlag {Podstawka}
translate P UserFlag {Inne}
translate P PgnContains {PGN zawiera tekst}
# ====== AI translated ======
translate P PreComment {Komentarz przed partią}
# ====== AI translated ======
translate P PostComment {Komentarz końcowy}

# Game list window:
translate P GlistNumber {Numer}
translate P GlistWhite {Białe}
translate P GlistBlack {Czarne}
translate P GlistWElo {B-Elo}
translate P GlistBElo {C-Elo}
translate P GlistEvent {Turniej}
translate P GlistSite {Miejsce}
translate P GlistRound {Runda}
translate P GlistDate {Data}
translate P GlistYear {Rok}
translate P GlistEventDate {Turniej-Data}
translate P GlistResult {Wynik}
translate P GlistLength {Długość}
translate P GlistCountry {Kraj}
translate P GlistECO {ECO}
translate P GlistOpening {Posunięcia}
translate P GlistEndMaterial {Materiał}
translate P GlistDeleted {Usunięta}
translate P GlistFlags {Oznaczenie}
translate P GlistVariations {Warianty}
translate P GlistComments {Komentarze}
translate P GlistAnnos {Uwagi}
translate P GlistStart {Pozycja początkowa}
translate P GlistGameNumber {Numer partii}
translate P GlistFindText {Znajdź tekst}
translate P GlistMoveField {Przesuń}
translate P GlistEditField {Konfiguruj}
translate P GlistAddField {Dodaj}
translate P GlistDeleteField {Usuń}
translate P GlistColor {Kolor}
# ====== AI translated ======
translate P GlistSort {Sortuj bazę}
translate P GlistRemoveThisGameFromFilter  {Usuń}
translate P GlistRemoveGameAndAboveFromFilter  {Usuń tę i poprzednie partie}
translate P GlistRemoveGameAndBelowFromFilter  {Usuń tę i następne partie}
translate P GlistDeleteGame {Usuń/przywróć tę partię} 
translate P GlistDeleteAllGames {Usuń wszystkie partie z filtra} 
translate P GlistUndeleteAllGames {Przywróć wszystkie partie z filtra} 
# ====== AI translated ======
translate P GlistAlignL {Do lewej}
# ====== AI translated ======
translate P GlistAlignR {Do prawej}
# ====== AI translated ======
translate P GlistAlignC {Do środka}
# ====== AI translated ======
translate P GlistMoveFieldUp {Przesuń w górę}
# ====== AI translated ======
translate P GlistMoveFieldDown {Przesuń w dół}
# ====== AI translated ======
translate P GlistMoveFieldFirst {Przesuń na początek}
# ====== AI translated ======
translate P GlistMoveFieldLast {Przesuń na koniec}
# ====== AI translated ======
translate P GlistMoveFieldN {Przesuń na miejsce N}

# Maintenance window:
translate P DatabaseName {Nazwa bazy:}
translate P TypeIcon {Ikona}
translate P NumOfGames {Liczba partii:}
translate P NumDeletedGames {Liczba usuniętych partii:}
translate P NumFilterGames {Liczba partii w filtrze:}
translate P YearRange {Data:}
translate P RatingRange {Ranking:}
translate P Description {Opis} 
translate P Flag {Oznaczenie:}
translate P CustomFlags {Flagi użytkownika}
translate P DeleteCurrent {Usuń aktualną partię}
translate P DeleteFilter {Usuń partie z filtra}
translate P DeleteAll {Usuń wszystkie partie}
translate P UndeleteCurrent {Odzyskaj aktualną partię}
translate P UndeleteFilter {Odzyskaj partie z filtra}
translate P UndeleteAll {Odzyskaj wszystkie partie}
translate P DeleteTwins {Usuń powtórzone partie}
translate P MarkCurrent {Zaznacz aktualną partię}
translate P MarkFilter {Zaznacz partie z filtra}
translate P MarkAll {Zaznacz wszystkie partie z filtra}
translate P UnmarkCurrent {Usuń zaznaczenie aktualnej partii}
translate P UnmarkFilter {Usuń zaznaczenie partii z filtra}
translate P UnmarkAll {Usuń zaznaczenie wszystkich partii}
translate P Spellchecking {Pisownia}
# ====== AI translated ======
translate P MakeCorrections {Wprowadź poprawki}
# ====== AI translated ======
translate P Ambiguous {Niejednoznaczne}
# ====== AI translated ======
translate P Surnames {Nazwiska}
translate P Players {Zawodnicy}
translate P Events {Turnieje}
translate P Sites {Miejsca}
translate P Rounds {Rundy}
translate P DatabaseOps {Operacje bazodanowe}
translate P ReclassifyGames {Klasyfikacja debiutowa}
translate P CompactDatabase {Uporządkuj bazę}
translate P SortDatabase {Sortuj bazę}
translate P AddEloRatings {Dodaj rankingi ELO}
translate P AutoloadGame {Domyślna partia}
# ====== AI translated ======
translate P StripTags {Dodatkowe znaczniki}
translate P StripTag {Usuń znacznik}
# ====== AI translated ======
translate P AddTag {Dodaj znacznik}
translate P CheckGames {Sprawdź partie}
translate P Cleaner {Zestaw zadań}
translate P CleanerHelp {
Zestaw zadań pozwala wykonać od razu kilka operacji porządkowania bazy. Operacje wybrane z listy zostaną wykonane na aktualnej bazie.
Do klasyfikacji debiutowej i usuwania powtórzonych partii użyte zostaną aktualne ustawienia.
}
translate P CleanerConfirm {
Kiedy wykonanie zestawu zadań zostanie rozpoczęte, nie będzie można już go przerwać.
Na dużej bazie może to zająć dużo czasu (zależy to również od wybranego zestawu zadań i ich
ustawień).
Na pewno wykonać wybrane zadania?
}
translate P TwinCheckUndelete {Żeby przełączyć; "u" przywraca obie)}
translate P TwinCheckprevPair {Poprzednia para}
translate P TwinChecknextPair {Następna para}
translate P TwinChecker {Scid: wyszukiwarka powtórzonych partii}
translate P TwinCheckTournament {Partie w turnieju:}
translate P TwinCheckNoTwin {Bez powtórzeń  }
translate P TwinCheckNoTwinfound {Brak powtórzeń tej partii.\nŻeby zobaczyć powtórzone partie, użyj najpierw funkcji "Znajdź powtórzone partie...". }
translate P TwinCheckTag {Dziel znaczniki...}
translate P TwinCheckFound1 {Scid znalazł $result powtórzonych partii}
translate P TwinCheckFound2 { i ustawił ich flagę usunięcia}
translate P TwinCheckNoDelete {W tej bazie brak partii do usunięcia.}
translate P TwinCriteria1 { Aktualne ustawienia do wyszukiwania powtórzeń mogą spowodować\noznaczenie różnych partii o podobnym przebiegu jako powtórzeń.}
translate P TwinCriteria2 {Przy ustawieniu "Nie" dla "tych samych posunięć", zaleca się wybranie "Tak" dla koloru, turnieju, miejsca, rundy, roku i miesiąca.\nCzy kontynuować i usunąć powtórzone partie? }
translate P TwinCriteria3 {Zaleca się wybranie "Tak" przynajmniej dla dwóch z opcji: "to samo miejsce", "ta sama runda" i "ten sam rok".\nCzy kontynuować i usunąć powtórzone partie?}
translate P TwinCriteriaConfirm {Scid: potwierdź ustawienia wyszukiwania powtórzeń}
translate P TwinChangeTag "Zmień następujące znaczniki:\n\n"
translate P AllocRatingDescription "To polecenie używa aktualnego pliku do sprawdzania pisowni, żeby dodać rankingi Elo do partii w bazie. Jeśli gracz nie ma przypisanego rankingu, ale plik pisowni zawiera potrzebne informacje, ranking zostanie dodany."
translate P RatingOverride "Zastąpić istniejące rankingi?"
translate P AddRatings "Dodaj rankingi do:"
translate P AddedRatings {Scid dodał $r rankingów Elo w $g partiach.}
translate P NewSubmenu "Nowe podmenu"

# Comment editor:
translate P AnnotationSymbols  {Symbole:}
translate P Comment {Komentarz:}
translate P InsertMark {Wstaw znak}
translate P InsertMarkHelp {
Dodaj/usuń znacznik: wybierz kolor, typ i pole.
Dodaj/usuń strzałkę: kliknij prawym przyciskiem na dwóch polach.
} 

# Nag buttons in comment editor:
translate P GoodMove {Silne posunięcie}
translate P PoorMove {Słabe posunięcie}
translate P ExcellentMove {Znakomite posunięcie}
translate P Blunder {Podstawka}
translate P InterestingMove {Ciekawe posunięcie}
translate P DubiousMove {Wątpliwe posunięcie}
translate P WhiteDecisiveAdvantage {Białe mają decydującą przewagę} 
translate P BlackDecisiveAdvantage {Czarne mają decydującą przewagę} 
translate P WhiteClearAdvantage {Białe mają wyraźną przewagę} 
translate P BlackClearAdvantage {Czarne  mają wyraźną przewagę} 
translate P WhiteSlightAdvantage {Białe mają niewielką przewagę} 
translate P BlackSlightAdvantage {Czarne mają niewielką przewagę}
translate P Equality {Równowaga} 
translate P Unclear {Niejasna pozycja}
translate P Diagram {Diagram}

# Board search:
translate P BoardSearch {Wyszukiwanie wg pozycji}
translate P FilterOperation {Operacje na aktualnym filtrze:}
translate P FilterAnd {I (ogranicz filtr)}
translate P FilterOr {LUB (dodaj do filtra)}
translate P FilterIgnore {NOWY (ignoruj poprzedni filtr)}
translate P SearchType {Typ wyszukiwania:}
translate P SearchBoardExact {Identyczna pozycja (bierki na tych samych polach)}
translate P SearchBoardPawns {Pionki (ten sam materiał, pionki na tych samych polach)}
translate P SearchBoardFiles {Kolumny (ten sam materiał, pionki na tych samych kolumnach)}
translate P SearchBoardAny {Materiał (ten sam materiał, pozycja dowolna)}
translate P SearchInRefDatabase { Szukaj w bazie }
translate P LookInVars {Przeszukuj warianty}
# ====== AI translated ======
translate P CQLLabel {Skrypt CQL}
# ====== AI translated ======
translate P CQLComments {Z komentarzami}
# ====== AI translated ======
translate P CQLStrip {Usuń komentarze trafień}
# ====== AI translated ======
translate P CQLTabMates {Maty i taktyka}
# ====== AI translated ======
translate P CQLTabEndings {Końcówki i materiał}
# ====== AI translated ======
translate P CQLChecks {Szachy i promocja}
# ====== AI translated ======
translate P CQLPassed {Wolne piony}
# ====== AI translated ======
translate P CQLWeakPawns {Słabości pionowe}
# ====== AI translated ======
translate P CQLHeavy {Wieże i hetmany}
# ====== AI translated ======
translate P CQLMinor {Lekkie figury}
# ====== AI translated ======
translate P CQLKing {Król i roszada}
# ====== AI translated ======
translate P CQLEndType {Te same figury}
# ====== AI translated ======
translate P CQLMaterial {Materiał}
# ====== AI translated ======
translate P CQLSpecial {Końcówki teoretyczne}
# ====== AI translated ======
translate P CQLClear {Wyczyść}
# ====== AI translated ======
translate P CQLSearching {Szukane:}
# ====== AI translated ======
translate P CQLAnd {I}
# ====== AI translated ======
translate P CQLEmpty {Najpierw zaznacz klocek albo wpisz zapytanie CQL}
# ====== AI translated ======
translate P CQLFound {Dotąd znaleziono:}
# ====== AI translated ======
translate P CQLWhiteOnly {Tylko białe}
# ====== AI translated ======
translate P CQLOwnQuery {Własne zapytanie CQL}
# ====== AI translated ======
translate P CQLMates {Maty}
# ====== AI translated ======
translate P CQLTactics {Taktyka}
# ====== AI translated ======
translate P CQLPawns {Piony}
# ====== AI translated ======
translate P CQLPieces {Figury}
# ====== AI translated ======
translate P CQLBothColours {Oba kolory}
# ====== AI translated ======
translate P CQLMoves {Posunięcia}
# ====== AI translated ======
translate P CQLTabGame {Partia}
# ====== AI translated ======
translate P CQLResult {Wynik}
# ====== AI translated ======
translate P CQLToMove {Pozycja}
# ====== AI translated ======
translate P CQLPlayers {Zawodnicy i rok}
# ====== AI translated ======
translate P CQLMateBy {Mat przez}
# ====== AI translated ======
translate P CQLPawnFork {Widełki piona}
# ====== AI translated ======
translate P CQLPinOnQueen {Związanie hetmana}
# ====== AI translated ======
translate P CQLPromotion {Promocja}
# ====== AI translated ======
translate P CQLProtectedPassed {Chroniony wolny pion na linii}
# ====== AI translated ======
translate P CQLDoubledPawns {Zdwojone piony na kolumnie}
# ====== AI translated ======
translate P CQLBlockedIQP {Izolowany pion zablokowany (Sd5)}
# ====== AI translated ======
translate P CQLRooksOnRank {Dwie wieże na linii}
# ====== AI translated ======
translate P CQLDoubledRooks {Zdwojone wieże}
# ====== AI translated ======
translate P CQLRookOpenFile {Wieża na otwartej kolumnie}
# ====== AI translated ======
translate P CQLBishopPair {Para gońców przeciw G+S}
# ====== AI translated ======
translate P CQLKingInCentre {Król w centrum od posunięcia}
# ====== AI translated ======
translate P CQLKnightEnding {Końcówka skoczkowa (S przeciw S)}
# ====== AI translated ======
translate P CQLBishopEnding {Końcówka gońcowa (G przeciw G)}
# ====== AI translated ======
translate P CQLMaterialPlus {Przewaga materialna o}
# ====== AI translated ======
translate P CQLExchangeUp {Jakość więcej}
# ====== AI translated ======
translate P CQLQueenVsRook {Hetman przeciw wieży}
# ====== AI translated ======
translate P CQLRookPawnVsRook {Wieża + pion przeciw wieży}
# ====== AI translated ======
translate P CQLResultWin {Wygrana}
# ====== AI translated ======
translate P CQLResultDraw {Remis}
# ====== AI translated ======
translate P CQLResultLoss {Przegrana}
# ====== AI translated ======
translate P CQLWhiteToMove {Na posunięciu}
# ====== AI translated ======
translate P CQLCheck {Przeciwnik w szachu}
# ====== AI translated ======
translate P CQLEloBoth {Obaj gracze z Elo od}
# ====== AI translated ======
translate P CQLBlockadedPassed {Zablokowany wolny pion na linii poziomej}
# ====== AI translated ======
translate P CQLRookBehindPassed {Wieża za wolnym pionem na linii}
# ====== AI translated ======
translate P CQLDoubledIsolated {Izolowane zdwojone piony na kolumnie}
# ====== AI translated ======
translate P CQLCarlsbad {Struktura karlsbadzka}
# ====== AI translated ======
translate P CQLHedgehog {Jeż}
# ====== AI translated ======
translate P CQLMaroczy {Kleszcze Maroczego}
# ====== AI translated ======
translate P CQLStonewall {Stonewall}
# ====== AI translated ======
translate P CQLFrenchChain {Francuska, wariant z e5 (d4 e5)}
# ====== AI translated ======
translate P CQLRookHalfOpen {Wieża na półotwartej kolumnie}
# ====== AI translated ======
translate P CQLRookOn7King {Wieża na 7., król na 8.}
# ====== AI translated ======
translate P CQLBishopVsKnight {1 goniec przeciw 1 skoczkowi}
# ====== AI translated ======
translate P CQLFianchetto {Fianchetto (Gg2, po roszadzie)}
# ====== AI translated ======
translate P CQLKingExposed {Król po roszadzie bez piona g/h}
# ====== AI translated ======
translate P CQLLongCastling {Długa roszada}
# ====== AI translated ======
translate P CQLTwoRooksVsQueen {Dwie wieże przeciw hetmanowi}
# ====== AI translated ======
translate P CQLRookBishopVsRook {Wieża + goniec przeciw wieży}
# ====== AI translated ======
translate P CQLBishopVsKnightEnd {1 goniec przeciw 1 skoczkowi}
# ====== AI translated ======
translate P CQLRookVsPawns {Wieża przeciw pionom}
# ====== AI translated ======
translate P CQLQueenVsPawn7 {Hetman przeciw pionowi na 7.}
# ====== AI translated ======
translate P CQLOpposition {Królowie w opozycji}
# ====== AI translated ======
translate P CQLEloSide {Elo od}
# ====== AI translated ======
translate P CQLEloSideBelow {Elo do}
# ====== AI translated ======
translate P CQLEloOpponent {Przeciwnik z Elo od}
# ====== AI translated ======
translate P CQLYearFrom {Rok od}
# ====== AI translated ======
translate P CQLYearTo {Rok do}
# ====== AI translated ======
translate P CQLTabStructures {Struktury pionowe}
# ====== AI translated ======
translate P CQLQueenPawn {Debiuty piona hetmańskiego}
# ====== AI translated ======
translate P CQLFrenchCaro {Francuska, Caro, Hiszpańska}
# ====== AI translated ======
translate P CQLSicilian {Sycylijska}
# ====== AI translated ======
translate P CQLIndianCentre {Indyjskie i centrum}
# ====== AI translated ======
translate P CQLSlav {Słowiańska (c4 d4/c6 d5)}
# ====== AI translated ======
translate P CQLExchangeSlav {Słowiańska, wariant wymienny}
# ====== AI translated ======
translate P CQLNimzoDoubled {Zdwojone piony c (c3 c4 d4)}
# ====== AI translated ======
translate P CQLBigCentre {Duże centrum (d4 e4)}
# ====== AI translated ======
translate P CQLFrenchExchange {Francuska, wariant wymienny}
# ====== AI translated ======
translate P CQLCaroAdvance {Caro-Kann, wariant z d5-e5}
# ====== AI translated ======
translate P CQLCaroClassical {Caro-Kann (d4/c6 e6)}
# ====== AI translated ======
translate P CQLClosedRuy {Hiszpańska (d4 e4/d6 e5)}
# ====== AI translated ======
translate P CQLRuyExchange {Hiszpańska, wariant wymienny}
# ====== AI translated ======
translate P CQLOpenSicilian {Otwarta sycylijska}
# ====== AI translated ======
translate P CQLScheveningen {Scheveningen (d6 e6)}
# ====== AI translated ======
translate P CQLSicilianE5 {Sycylijska (d6 e5)}
# ====== AI translated ======
translate P CQLDragon {Smok (d6 g6)}
# ====== AI translated ======
translate P CQLKIDClosed {Królewsko-indyjska zamknięta}
# ====== AI translated ======
translate P CQLModernBenoni {Nowoczesne Benoni}
# ====== AI translated ======
translate P CQLCzechBenoni {Benoni czeskie}
# ====== AI translated ======
translate P CQLOpenCentre {Otwarte centrum}
# ====== AI translated ======
translate P CQLClosedCentre {Zamknięte centrum}
# ====== AI translated ======
translate P CQLPawnPlay {Gra pionami}
# ====== AI translated ======
translate P CQLPassedOnFile {Wolny pion na kolumnie}
# ====== AI translated ======
translate P CQLPawnRoller {Trzy piony obok siebie na linii}
# ====== AI translated ======
translate P CQLPawnStorm {Atak pionowy g/h}
# ====== AI translated ======
translate P CQLQueensideMajority {Przewaga na skrzydle hetmańskim 3 na 2}
# ====== AI translated ======
translate P CQLPawnsVsPiece {Piony przeciw lekkiej figurze}
# ====== AI translated ======
translate P CQLArabianMate {Mat arabski (W+S)}
# ====== AI translated ======
translate P CQLEpauletteMate {Mat epoletowy}
# ====== AI translated ======
translate P CQLBishopsVsKnights {2 gońce przeciw 2 skoczkom}
# ====== AI translated ======
translate P CQLPawnsVsQueen {Piony przeciw hetmanowi}
# ====== AI translated ======
translate P CQLRookMinorVsQueen {Wieża + lekka figura przeciw hetmanowi}
# ====== AI translated ======
translate P CQLThreeMinorsVsQueen {3 lekkie figury przeciw hetmanowi}
# ====== AI translated ======
translate P CQLTwoMinorsVsRook {2 lekkie figury przeciw wieży}
# ====== AI translated ======
translate P CQLBishopsVsKnightsEnd {2 gońce przeciw 2 skoczkom}
# ====== AI translated ======
translate P CQLKBNvK {Goniec + skoczek przeciw królowi}
# ====== AI translated ======
translate P CQLUnequal {Różne figury}
# ====== AI translated ======
translate P CQLCheckmate {Mat}
# ====== AI translated ======
translate P CQLBackRankMate {Mat na ostatniej linii}
# ====== AI translated ======
translate P CQLSmotheredMate {Mat zduszony}
# ====== AI translated ======
translate P CQLStalemate {Pat}
# ====== AI translated ======
translate P CQLKnightFork {Widełki skoczka}
# ====== AI translated ======
translate P CQLPinDiagonal {Związanie skośne}
# ====== AI translated ======
translate P CQLPinLine {Związanie w linii}
# ====== AI translated ======
translate P CQLSkewer {Rentgen (z szachem)}
# ====== AI translated ======
translate P CQLDoubleCheck {Podwójny szach}
# ====== AI translated ======
translate P CQLUnderpromotion {Promocja słabsza}
# ====== AI translated ======
translate P CQLPassedPawn {Wolny pion na linii}
# ====== AI translated ======
translate P CQLConnectedPassed {Połączone wolne piony od linii}
# ====== AI translated ======
translate P CQLIsolatedPawn {Izolowany pion na kolumnie}
# ====== AI translated ======
translate P CQLHangingPawns {Wiszące piony na}
# ====== AI translated ======
translate P CQLTripledPawns {Potrojone piony}
# ====== AI translated ======
translate P CQLKnightOutpost {Skoczek na placówce}
# ====== AI translated ======
translate P CQLOppCastling {Roszady w przeciwne strony}
# ====== AI translated ======
translate P CQLKingWalk {Marsz króla do linii}
# ====== AI translated ======
translate P CQLPawnEnding {Końcówka pionowa}
# ====== AI translated ======
translate P CQLRookEnding {Końcówka wieżowa (W przeciw W)}
# ====== AI translated ======
translate P CQLQueenEnding {Końcówka hetmańska (H przeciw H)}
# ====== AI translated ======
translate P CQLMinorEnding {Końcówka lekkofigurowa}
# ====== AI translated ======
translate P CQLOppBishops {Gońce różnopolowe}
# ====== AI translated ======
translate P CQLRookVsMinor {Wieża przeciw lekkiej figurze}

# Material search:
translate P MaterialSearch {Wyszukiwanie wg materiału}
translate P Material {Materiał}
translate P Patterns {Wzorce}
translate P Zero {Brak}
translate P Any {Dowolny}
translate P CurrentBoard {Aktualna pozycja}
translate P CommonEndings {Typowe końcówki}
translate P CommonPatterns {Typowe wzorce}
translate P MaterialDiff {Przewaga materialna}
translate P squares {pola}
translate P SameColor {jednopolowe}
translate P OppColor {różnopolowe}
translate P Either {dowolne}
translate P MoveNumberRange {Zakres posunięć}
translate P MatchForAtLeast {Pasuje min.}
translate P HalfMoves {półruchy}

# Common endings in material search:
translate P EndingPawns {Końcówki pionowe} 
translate P EndingRookVsPawns {Wieża na pion(y)} 
translate P EndingRookPawnVsRook {Wieża i pion na wieżę}
translate P EndingRookPawnsVsRook {Wieża i pion(y) na wieżę}
translate P EndingRooks {Końcówki wieżowe}
translate P EndingRooksPassedA {Końcówki wieżowe z wolnym pionem a}
translate P EndingRooksDouble {Końcówki czterowieżowe}
translate P EndingBishops {Końcówki gońcowe}
translate P EndingBishopVsKnight {Końcówki goniec na skoczka}
translate P EndingKnights {Końcówki skoczkowe}
translate P EndingQueens {Końcówki hetmańskie}
translate P EndingQueenPawnVsQueen {Hetman i pion na hetmana}
translate P BishopPairVsKnightPair {Dwa gońce na dwa skoczki w grze środkowej}

# Common patterns in material search:
translate P PatternWhiteIQP {Izolowany pion u białych} 
translate P PatternWhiteIQPBreakE6 {Izolowowany pion u białych: przełom d4-d5 przy pionku e6}
translate P PatternWhiteIQPBreakC6 {Izolowowany pion u białych: przełom d4-d5 przy pionku c6}
translate P PatternBlackIQP {Izolowany pion u czarnych}
translate P PatternWhiteBlackIQP {Izolowane piony u obu stron}
translate P PatternCoupleC3D4 {Wiszące białe piony c3+d4}
translate P PatternHangingC5D5 {Wiszące czarne piony c5+d5}
translate P PatternMaroczy {Struktura Maroczego (piony na c4 i e4)} 
translate P PatternRookSacC3 {Ofiara wieży na c3}
translate P PatternKc1Kg8 {Różnostronne roszady (Kc1 i Kg8)}
translate P PatternKg1Kc8 {Różnostronne roszady (Kg1 i Kc8)}
translate P PatternLightFian {Białopolowe fianchetto (Gg2 i Gb7)}
translate P PatternDarkFian {Czarnopolowe fianchetto (Gb2 i Gg7)}
translate P PatternFourFian {Poczwórne fianchetto (gońce na b2, g2, b7, g7)}

# Game saving:
translate P Today {Dzisiaj}
translate P ClassifyGame {Klasyfikacja debiutowa}

# Setup position:
translate P EmptyBoard {Pusta szachownica}
translate P InitialBoard {Pozycja początkowa}
translate P SideToMove {Na posunięciu}
translate P MoveNumber {Posunięcie nr}
translate P Castling {Roszada}
translate P EnPassantFile {Bicie w przelocie}
translate P ClearFen {Kopiuj FEN}
translate P PasteFen {Wklej pozycję FEN}
# ====== AI translated ======
translate P TextCut {Wytnij}
translate P TextCopy {Kopiuj}
translate P TextPaste {Wklej}
translate P SaveAndContinue {Zapisz i kontynuuj}
translate P DiscardChangesAndContinue {Porzuć Zmiany}
translate P GoBack {Anuluj}

# Replace move dialog:
translate P ReplaceMove {Zmień posunięcie}
translate P AddNewVar {Dodaj wariant}
translate P NewMainLine {Nowy wariant główny}
translate P ReplaceMoveMessage {Posunięcie już istnieje.

Możesz je zastąpić, usuwając dalszy ciąg partii lub dodać nowy wariant.

(Można wyłączyć to ostrzeżenie, wyłączając opcję  "Zapytaj przed zastąpieniem posunięć" w menu
Opcje:Posunięcia)}

# Make database read-only dialog:
translate P ReadOnlyDialog {Jeśli zabezpieczysz tę bazę przed zapisem, zmiany będą zablokowane
żadna partia nie będzie zapisana ani zmodyfikowana, żadne flagi nie będą zmienione.
Sortowanie i klasyfikacja debiutowa będą tylko tymczasowe.

Żeby usunąć zabezpieczenie przez zapisem, wystarczy zamknąć bazę i otworzyć ją ponownie.

Na pewno zabezpieczyć bazę przed zapisem?}

# Exit dialog:
translate P ExitDialog {Na pewno zakończyć pracę z programem?}
# ====== AI translated ======
translate P ClearGameDialog {Ta partia została zmieniona.\nCzy zapisać ją?}
translate P ExitUnsaved {Następujące bazy zawierają niezapisane zmiany. Jeśli zamkniesz program teraz, zmiany zostaną utracone.} 
# ====== AI translated ======
translate P ChangeTextDialog {Włączenie koloru tekstu globalnie wymaga ponownego uruchomienia.}
# ====== AI translated ======
translate P ChangeDockDialog {Zmiana dokowania wymaga ponownego uruchomienia.}
# ====== AI translated ======
translate P FontSelectDialog "To jest przykładowy tekst\nKliknij dwukrotnie powyżej, aby zmienić czcionkę, a potem wybierz 'ok'\nAaBbCcDdEeFfGgHhIiJjKkLlMm 0123456789. +=-"
# ====== AI translated ======
translate P ExitNow {Zakończyć teraz?}

# Import window:
translate P PasteCurrentGame {Wklej aktualną partię}
translate P ImportHelp1 {Wprowadź lub wklej partię w formacie PGN w poniższą ramkę.}
translate P ImportHelp2 {Tu będą wyświetlane błędy przy importowaniu partii.}
translate P OverwriteExistingMoves {Zastąpić istniejące posunięcia?}

# ECO Browser:
translate P ECOAllSections {Wszystkie kody ECO}
translate P ECOSection {Część ECO}
translate P ECOSummary {Podsumowanie dla}
translate P ECOFrequency {Częstości kodów dla}

# Opening Report:
translate P OprepTitle {Raport debiutowy}
translate P OprepReport {Raport}
translate P OprepGenerated {Utworzony przez}
translate P OprepStatsHist {Statystyka i historia}
translate P OprepStats {Statystyka}
translate P OprepStatAll {Wszystkie partie}
translate P OprepStatBoth {Obaj zawodnicy z Elo}
translate P OprepStatSince {Od}
translate P OprepOldest {Najdawniejsze partie}
translate P OprepNewest {Ostatnie partie}
translate P OprepPopular {Popularność}
translate P OprepFreqAll {Częstość w całej bazie:         }
translate P OprepFreq1   {W ostatnim roku:                }
translate P OprepFreq5   {W ostatnich pięciu latach:      }
translate P OprepFreq10  {W ostatnich dziesięciu latach:  }
translate P OprepEvery {co %u partii}
translate P OprepUp {więcej o %u%s niż w całej bazie}
translate P OprepDown {mniej o %u%s niż w całej bazie}
translate P OprepSame {jak w całej bazie}
translate P OprepMostFrequent {Gracze najczęściej stosujący wariant}
translate P OprepMostFrequentOpponents {Przeciwnicy} 
translate P OprepRatingsPerf {Rankingi i wyniki}
translate P OprepAvgPerf {średnie rankingi i wyniki}
translate P OprepWRating {Ranking białych}
translate P OprepBRating {Ranking czarnych}
translate P OprepWPerf {Wynik białych}
translate P OprepBPerf {Wynik czarnych}
translate P OprepHighRating {Partie graczy o najwyższym średnim rankingu}
translate P OprepTrends {Wyniki}
translate P OprepResults {Długość partii i częstości}
translate P OprepLength {Długość partii}
translate P OprepFrequency {Częstość}
translate P OprepWWins {Zwycięstwa białych:  }
translate P OprepBWins {Zwycięstwa czarnych: }
translate P OprepDraws {Remisy:              }
translate P OprepWholeDB {cała baza}
translate P OprepShortest {Najkrótsze zwycięstwa}
translate P OprepMovesThemes {Posunięcia i motywy}
translate P OprepMoveOrders {Posunięcia prowadzące do badanej pozycji}
translate P OprepMoveOrdersOne \
  {Badana pozycja powstawała jedynie po posunięciach:}
translate P OprepMoveOrdersAll \
  {Badana pozycja powstawała na %u sposobów:}
translate P OprepMoveOrdersMany \
  {Badana pozycja powstawała na %u sposobów. Najczęstsze %u to:}
translate P OprepMovesFrom {Posunięcia w badanej pozycji}
translate P OprepMostFrequentEcoCodes {Najczęstsze kody ECO} 
translate P OprepThemes {Motywy pozycyjne}
translate P OprepThemeDescription {Częstość motywów w pierwszych %u posunięciach partii} 
translate P OprepThemeSameCastling {Jednostronne roszady}
translate P OprepThemeOppCastling {Różnostronne roszady}
translate P OprepThemeNoCastling {Obie strony bez roszady}
translate P OprepThemeKPawnStorm {Atak pionowy na skrzydle królewskim}
translate P OprepThemeQueenswap {Wymiana hetmanów}
translate P OprepThemeWIQP {Izolowany pion białych} 
translate P OprepThemeBIQP {Izolowany pion czarnych}
translate P OprepThemeWP567 {Biały pion na 5/6/7 linii}
translate P OprepThemeBP234 {Czarny pion na 2/3/4 linii}
translate P OprepThemeOpenCDE {Otwarta kolumna c/d/e}
translate P OprepTheme1BishopPair {Jedna ze stron ma parę gońców}
translate P OprepEndgames {Końcówki}
translate P OprepReportGames {Partie raportu}
translate P OprepAllGames {Wszystkie partie}
translate P OprepEndClass {Materiał w pozycji końcowej}
translate P OprepTheoryTable {Teoria}
translate P OprepTableComment {Utworzono z %u partii o najwyższym średnim rankingu.}
translate P OprepExtraMoves {Dodatkowe posunięcia w przypisach}
translate P OprepMaxTableGames {Maksymalna liczba partii w teorii}
# ====== AI translated ======
translate P OprepMaxGames {Maksymalna liczba partii do statystyk}
translate P OprepViewHTML {Źródło HTML} 
translate P OprepViewLaTeX {Źródło LaTeX} 

# Player Report:
translate P PReportTitle {Raport o graczu}
translate P PReportColorWhite {białymi}
translate P PReportColorBlack {czarnymi}
# ====== AI translated ======
translate P PReportBeginning {Zaczynając od}
translate P PReportMoves {po %s}
translate P PReportOpenings {Debiuty}
translate P PReportClipbase {Wyczyść schowek i skopiuj do niego wybrane partie}

# Piece Tracker window:
translate P TrackerSelectSingle {Lewy przycisk wybiera tę figurę.}
translate P TrackerSelectPair {Lewy przycisk wybiera tę figurę; prawy obie takie figury.}
translate P TrackerSelectPawn {Lewy przycisk wybiera tego piona; prawy wszystkie 8 pionów.}
translate P TrackerStat {Statystyka}
translate P TrackerGames {% partie z posunięciem na tym polu}
translate P TrackerTime {% czasu na tym polu}
translate P TrackerMoves {Posunięcia}
translate P TrackerMovesStart {Podaj numer posunięcia, od którego zacząć śledzenie.}
translate P TrackerMovesStop {Podaj numer posunięcia, na którym skończyć śledzenie.}

# Game selection dialogs:
translate P SelectAllGames {Wszystkie partie w bazie}
translate P SelectFilterGames {Partie w filtrze}
translate P SelectTournamentGames {Tylko partie z aktualnego turnieju}
translate P SelectOlderGames {Tylko wcześniejsze partie}

# Delete Twins window:
translate P TwinsNote {Partie zostaną uznane za identyczne, jeśli zostały rozegrane przez tych samych graczy i spełniają ustawione poniżej kryteria. Krótsza z partii zostanie usunięta. Uwaga: dobrze przez wyszukaniem powtórzonych partii sprawdzić pisownię nazwisk.}
translate P TwinsCriteria {Kryteria: co musi być jednakowe w obu partiach?}
translate P TwinsWhich {Przeszukiwane partie}
translate P TwinsColors {Kolory}
translate P TwinsEvent {Turniej:}
translate P TwinsSite {Miejsce:}
translate P TwinsRound {Runda:}
translate P TwinsYear {Rok:}
translate P TwinsMonth {Miesiąc:}
translate P TwinsDay {Dzień:}
translate P TwinsResult {Wynik:}
translate P TwinsECO {Kod ECO:}
translate P TwinsMoves {Posunięcia:}
translate P TwinsPlayers {Porównywanie nazwisk:}
translate P TwinsPlayersExact {Dokładne}
translate P TwinsPlayersPrefix {Tylko pierwsze 4 litery}
translate P TwinsWhen {Usuwanie znalezionych powtórzonych partii}
translate P TwinsSkipShort {Pomijać partie krótsze niż 5 posunięć?}
translate P TwinsUndelete {Odzyskać wszystkie partie przed poszukiwaniem?}
translate P TwinsSetFilter {Wstawić wszystkie usunięte partie do filtra?}
translate P TwinsComments {Zawsze zachowywać partie komentowane?}
translate P TwinsVars {Zawsze zachowywać partie z wariantami?}
translate P TwinsDeleteWhich {Którą partię usunąć:} 
translate P TwinsDeleteShorter {Krótszą} 
translate P TwinsDeleteOlder {O niższym numerze}
translate P TwinsDeleteNewer {O wyższym numerze}
translate P TwinsDelete {Usuń partie}

# Name editor window:
translate P NameEditType {Nazwa do wyboru}
translate P NameEditSelect {Partie do edycji}
translate P NameEditReplace {Zastąp}
translate P NameEditWith {przez}
translate P NameEditMatches {Pasujące: Ctrl+1 do Ctrl+9 wybiera}
# ====== AI translated ======
translate P MatchPattern {Wyrażenie regularne}

# Classify window:
translate P Classify {Przyporządkowanie ECO}
translate P ClassifyWhich {Partie do przyporządkowania ECO}
translate P ClassifyAll {Wszystkie partie (zmiana starych kodów ECO)}
translate P ClassifyYear {Wszystkie partie z ostatniego roku}
translate P ClassifyMonth {Wszystkie partie z ostatniego miesiąca}
translate P ClassifyNew {Tylko partie bez kodu ECO}
translate P ClassifyCodes {Kody ECO}
translate P ClassifyBasic {Tylko podstawowe ("B12", ...)}
translate P ClassifyExtended {Rozszerzone kody Scida ("B12j", ...)}

# Compaction:
translate P NameFile {Plik nazw}
translate P GameFile {Plik z partiami}
translate P Names {Nazwy}
translate P Unused {Nieużywane}
translate P SizeKb {Rozmiar (kb)}
translate P CurrentState {Status}
translate P AfterCompaction {Po uporządkowaniu}
translate P CompactNames {Uporządkuj nazwy}
translate P CompactGames {Uporządkuj partie}
# ====== AI translated ======
translate P CompactBoth {Kompaktuj nazwy i partie}
translate P NoUnusedNames "Brak nieużywanych nazw, plik nazw jest już uporządkowany."
translate P NoUnusedGames "Plik partii jest już uporządkowany."
translate P NameFileCompacted {Plik nazw dla bazy "[file tail [sc_base filename]]" został uporządkowany.}
translate P GameFileCompacted {Plik partii dla bazy "[file tail [sc_base filename]]" został uporządkowany.}

# Sorting:
translate P SortCriteria {Kryteria sortowania}
translate P AddCriteria {Dodaj kryteria}
translate P CommonSorts {Standardowe kryteria}
translate P Sort {Sortuj}

# Exporting:
translate P AddToExistingFile {Dodać partie do pliku?}
translate P ExportComments {Eksportować komentarze?}
translate P ExportVariations {Eksportować warianty?}
translate P IndentComments {Wcinaj komentarze?}
translate P IndentVariations {Wcinaj warianty?}
# ====== AI translated ======
translate P InsertNewlines {Wstawiać nowy wiersz co 80 znaków?}
translate P ExportColumnStyle {Kolumny (jedno posunięcie w wierszu)?}
translate P ExportSymbolStyle {Styl znaków komentarza:}
translate P ExportStripMarks {Usuwać z komentarzy kody kolorowania pól/strzałek?} 
# ====== AI translated ======
translate P ExportFlags {Eksportuj flagi Scid}

# Goto game/move dialogs:
translate P LoadGameNumber {Podaj numer partii do wczytania:}
translate P GotoMoveNumber {Idź do posunięcia nr:}

# Copy games dialog:
translate P CopyGames {Kopiuj partie}
translate P CopyConfirm {
 Czy na pewno skopiować
 [::utils::thousands $nGamesToCopy] partii z filtra
 w bazie "$fromName"
 do bazy "$targetName"?
}
translate P CopyErr {Nie można skopiować partii}
translate P CopyErrSource {baza źródłowa}
translate P CopyErrTarget {baza docelowa}
translate P CopyErrNoGames {nie ma partii w filtrze}
translate P CopyErrReadOnly {jest tylko do odczytu}
translate P CopyErrNotOpen {nie jest otwarta}

# Colors:
translate P LightSquares {Jasne pola}
translate P DarkSquares {Ciemne pola}
translate P SelectedSquares {Wybrane pola}
# ====== AI translated ======
translate P SelectedOutline {Wybrana ramka}
# ====== AI translated ======
translate P SuggestedSquares {Sugerowane}
translate P Grid {Krata}
translate P Previous {Poprzednie}
translate P WhitePieces {Białe figury}
translate P BlackPieces {Czarne figury}
translate P WhiteBorder {Kontur białych figur}
translate P BlackBorder {Kontur czarnych figur}
translate P ArrowMain   {Główna strzałka}
translate P ArrowVar    {Strzałka wariantów}
# ====== AI translated ======
translate P ShowArrows {Pokaż strzałki}

# Novelty window:
translate P FindNovelty {Znajdź nowinkę}
translate P Novelty {Nowinka}
translate P NoveltyInterrupt {Poszukiwanie nowinki przerwano}
translate P NoveltyNone {Nie znaleziono nowinki w partii}
translate P NoveltyHelp {
Scid znajdzie pierwsze posunięcie w partii, po którym powstanie pozycja niewystępująca ani w bazie, ani w książce debiutowej.
}

# Sounds configuration:
translate P SoundsFolder {Katalog plików dźwiękowych}
translate P SoundsAnnounceOptions {Ustawienia ogłaszania posunięć}
translate P SoundsAnnounceNew {Ogłaszaj nowe posunięcia}
translate P SoundsAnnounceForward {Ogłaszaj posunięcia przy przeglądaniu}
translate P SoundsAnnounceBack {Ogłaszaj posunięcia przy cofaniu}

# Upgrading databases:
translate P Upgrading {Konwersja}
translate P ConfirmOpenNew {
Ta baza jest zapisana w starym formacie (Scid 2) i nie może zostać otwarta w nowszej wersji
Scid-a. Baza została już automatycznie przekonwertowana do nowego formatu.

Czy otworzyć nową wersję bazy?
}
translate P ConfirmUpgrade {
Ta baza jest zapisana w starym formacie (Scid 2) i nie może zostać otwarta w nowszej wersji Scid-a. Żeby móc otworzyć bazę, trzeba przekonwertować ją do nowego formatu.

Konwersja utworzy nową wersję bazy - stara wersja nie zostanie zmieniona ani usunięta.

Może to zająć trochę czasu, ale jest to operacja jednorazowa. Możesz ją przerwać, jeśli potrwa za długo.

Przekonwertować bazę?
}

# Recent files options:
translate P RecentFilesMenu {Liczba ostatnich plików w menu Plik} 
translate P RecentFilesExtra {Liczba ostatnich plików w dodatkowym podmenu} 

# My Player Names options:
translate P MyPlayerNamesDescription {
Podaj listę preferowanych nazwisk graczy, po jednym w wierszu. W nazwiskach można stosować znaki specjalne (np. "?" - dowolny znak, "*" - dowolna sekwencja znaków).

Wszystkie partie grane przez jednego z graczy z listy będą wyświetlane z jego perspektywy.
}
translate P showblunderexists {pokaż błąd}
translate P showblundervalue {pokaż wagę błędu}
translate P showscore {pokaż ocenę}
translate P coachgame {partia treningowa}
translate P configurecoachgame {konfiguruj partię treningową}
translate P configuregame {Konfiguracja partii}
translate P Phalanxengine {Program Phalanx}
translate P Coachengine {Program treningowy}
translate P difficulty {poziom trudności}
translate P hard {wysoki}
translate P easy {niski}
translate P Playwith {Graj}
translate P white {białymi}
translate P black {czarnymi}
translate P both {oboma kolorami}
translate P Play {Gra}
translate P Noblunder {Bez błędów}
translate P blunder {błąd}
translate P Noinfo {-- Brak informacji --}
translate P moveblunderthreshold {posunięcie jest błędem, jeśli strata jest większa niż}
translate P limitanalysis {ogranicz czas analizy}
translate P seconds {sekund}
translate P Abort {Przerwij}
# ====== AI translated ======
translate P Quit {Zakończ}
translate P Resume {Wznów}
# TODO
translate P Restart {Restart}
translate P OutOfOpening {Po debiucie}
translate P NotFollowedLine {Nie grałeś wariantu}
translate P DoYouWantContinue {Na pewno kontynuować?}
translate P CoachIsWatching {Trener się przygląda}
translate P Ponder {Ciągłe myślenie}
translate P LimitELO {Ogranicz siłę Elo}
translate P DubiousMovePlayedTakeBack {Zagrałeś wątpliwe posunięcie, chcesz je cofnąć?}
translate P WeakMovePlayedTakeBack {Zagrałeś słabe posunięcie, chcesz je cofnąć?}
translate P BadMovePlayedTakeBack {Zagrałeś bardzo słabe posunięcie, chcesz je cofnąć?}
translate P Iresign {Poddaję się}
translate P yourmoveisnotgood {twoje posunięcie nie jest dobre}
translate P EndOfVar {Koniec wariantu}
translate P Openingtrainer {Trening debiutowy}
translate P DisplayCM {Pokaż ruchy-kandydaty}
translate P DisplayCMValue {Pokaż ocenę ruchów-kandydatów}
translate P DisplayOpeningStats {Pokaż statystykę}
translate P ShowReport {Pokaż raport}
translate P NumberOfGoodMovesPlayed {liczba dobrych posunięć}
translate P NumberOfDubiousMovesPlayed {liczba wątpliwych posunięć}
translate P NumberOfTimesPositionEncountered {liczba wystąpień pozycji}
translate P PlayerBestMove  {Tylko najlepsze posunięcia}
translate P OpponentBestMove {Przeciwnik gra najlepsze posunięcia}
# ====== AI translated ======
translate P RemoveGames {Nie powtarzaj partii}
translate P OnlyFlaggedLines {Tylko zaznaczone warianty}
translate P resetStats {Wyczyść statystykę}
translate P Movesloaded {Posunięcia wczytane}
translate P PositionsNotPlayed {Pozycje nie rozgrywane}
translate P PositionsPlayed {Pozycje rozgrywane}
translate P Success {Sukces}
translate P DubiousMoves {Wątpliwe posunięcia}
# ====== AI translated ======
translate P NumberOfMovesPlayedNotInRepertoire {posunięć spoza repertuaru}
# ====== AI translated ======
translate P Repertoiretrainingconfiguration {Ustawienia treningu debiutów}
# ====== AI translated ======
translate P Loadingrepertoire {Wczytywanie repertuaru}
# ====== AI translated ======
translate P Repertoirenotfound {Nie znaleziono repertuaru}
# ====== AI translated ======
translate P NoRepertoireFound {Nie znaleziono bazy repertuaru}
# ====== AI translated ======
translate P Movenotinrepertoire {Posunięcie spoza repertuaru}
# ====== AI translated ======
translate P PositionsInRepertoire {Pozycje w repertuarze}
# ====== AI translated ======
translate P OutOfRepertoire {Poza repertuarem}
# ====== AI translated ======
translate P NextGame {Następna partia}
translate P ResetScores {Wyczyść punkty}
# ====== AI translated ======
translate P YourRating {Twój ranking}
# ====== AI translated ======
translate P LichessPuzzles {Zadania Lichess}
# ====== AI translated ======
translate P PuzzleEasier {Łatwiejsze}
# ====== AI translated ======
translate P PuzzleNormal {Normalne}
# ====== AI translated ======
translate P PuzzleHarder {Trudniejsze}
# ====== AI translated ======
translate P PuzzleHistory {Historia}
# ====== AI translated ======
translate P PuzzleTheme {Motyw}
# ====== AI translated ======
translate P PuzzleTries {Próby}
# ====== AI translated ======
translate P PuzzleSolved {Zadanie rozwiązane}
# ====== AI translated ======
translate P WrongMove {Zły ruch, spróbuj ponownie}
translate P LoadingBase {Wczytaj bazę}
translate P Tactics {Taktyka}
translate P ShowSolution {Pokaż rozwiązanie}
translate P Next {Następne}
translate P ResettingScore {Czyszczenie punktów}
translate P LoadingGame {Wczytywanie partii}
translate P MateFound {Znaleziono mata}
translate P BestSolutionNotFound {Nie znaleziono rozwiązania!}
translate P MateNotFound {Nie znaleziono mata}
translate P ShorterMateExists {Istnieje krótsze rozwiązanie}
translate P ScorePlayed {Ocena zagranego posunięcia}
translate P Expected {oczekiwana ocena}
translate P ChooseTrainingBase {Wybierz bazę treningową}
translate P Thinking {Analiza}
translate P AnalyzeDone {Analiza zakończona}
translate P WinWonGame {Wygraj wygraną partię}
translate P Lines {Warianty}
translate P ConfigureUCIengine {Konfiguruj program UCI}
translate P SpecificOpening {Wybrany program}
# ====== AI translated ======
translate P ImportECO {Importuj ECO}
translate P StartNewGame {Rozpocznij nową partię}
translate P FixedLevel {Stały poziom}
translate P Opening {Debiut}
translate P RandomLevel {Losowy poziom}
translate P StartFromCurrentPosition {Rozpocznij od aktualnej pozycji}
translate P FixedDepth {Stała głębokość}
translate P Nodes {Pozycje} 
translate P Depth {Głębokość}
translate P Time {Czas} 
# ====== AI translated ======
translate P Auto {Automatycznie}
# ====== AI translated ======
translate P Score {Ocena}
# ====== TODO To be translated ======
translate P {Score Combo} {Score Combo}
# ====== TODO To be translated ======
translate P {Time Combo} {Time Combo}
# ====== TODO To be translated ======
translate P {Time Score} {Time and Score}
translate P SecondsPerMove {Sekundy na posunięcie}
# ====== AI translated ======
translate P DepthPerMove {Głębokość na posunięcie}
# ====== AI translated ======
translate P MoveControl {Kontrola posunięć}
# TODO
translate P TimeLabel {Czas na posunięcie}
# ====== AI translated ======
translate P AddVars {Dodaj warianty}
# ====== AI translated ======
translate P AddScores {Dodaj ocenę}
translate P Engine {Program}
translate P TimeMode {Tempo gry}
translate P TimeBonus {Czas + dodatek}
translate P TimeMin {min}
translate P TimeSec {s}
translate P AllExercisesDone {Wszystkie zadania zakończone}
translate P MoveOutOfBook {Posunięcie spoza książki debiutowej}
translate P LastBookMove {Ostatnie posunięcie w książce debiutowej}
translate P AnnotateSeveralGames {Komentuj kilka partii}
translate P FindOpeningErrors {Znajdź błędy debiutowe}
translate P MarkTacticalExercises {Oznacz zadania taktyczne}
translate P UseBook {Użyj książki debiutowej}
translate P MultiPV {Wiele wariantów}
translate P Hash {Pamięć bufora}
translate P OwnBook {Użyj książki debiutowej programu}
translate P BookFile {Książka debiutowa}
translate P AnnotateVariations {Komentuj warianty}
# ====== AI translated ======
translate P AnnotateBackward {Analizuj od końca}
# ====== AI translated ======
translate P AnnotateQuickPasses {Prawy klik: szybki wykres oceny}
translate P ShortAnnotations {Skrócone komentarze}
translate P addAnnotatorTag {Dodaj znacznik komentatora}
# ====== AI translated ======
translate P addAccuracyTags {Dodaj znaczniki dokładności}
translate P AddScoreToShortAnnotations {Dodaj ocenę do skróconych komentarzy}
translate P Export {Eksportuj}
translate P BookPartiallyLoaded {Książka częściowo wczytana}
# ====== AI translated ======
translate P AddLine {Dodaj linię}
# ====== AI translated ======
translate P RemLine {Usuń linię}
translate P Calvar {Liczenie wariantów}
translate P ConfigureCalvar {Konfiguracja}
translate P Reti {Debiut Reti}
translate P English {Partia angielska}
translate P d4Nf6Miscellaneous {1.d4 Nf6 inne}
translate P Trompowsky {Trompowsky}
translate P Budapest {Gambit budapeszteński}
translate P OldIndian {Obrona staroindyjska}
translate P BenkoGambit {Gambit wołżański}
translate P ModernBenoni {Modern Benoni}
translate P DutchDefence {Obrona holenderska}
translate P Scandinavian {Obrona skandynawska}
translate P AlekhineDefence {Obrona Alechina}
translate P Pirc {Obrona Pirca}
translate P CaroKann {Obrona Caro-Kann}
translate P CaroKannAdvance {Obrona Caro-Kann, 3.e5}
translate P Sicilian {Obrona sycylijska}
translate P SicilianAlapin {Obrona sycylijska, wariant Ałapina}
translate P SicilianClosed {Obrona sycylijska, wariant zamknięty}
translate P SicilianRauzer {Obrona sycylijska, wariant Rauzera}
translate P SicilianDragon {Obrona sycylijska, wariant smoczy}
translate P SicilianScheveningen {Obrona sycylijska, wariant Scheveningen}
translate P SicilianNajdorf {Obrona sycylijska, wariant Najdorfa}
translate P OpenGame {Debiuty otwarte}
translate P Vienna {Partia wiedeńska}
translate P KingsGambit {Gambit królewski}
translate P RussianGame {Partia rosyjska}
translate P ItalianTwoKnights {Partia włoska/obrona dwóch skoczków}
translate P Spanish {Partia hiszpańska}
translate P SpanishExchange {Partia hiszpańska, wariant wymienny}
translate P SpanishOpen {Partia hiszpańska, wariant otwarty}
translate P SpanishClosed {Partia hiszpańska, wariant zamknięty}
translate P FrenchDefence {Obrona francuska}
translate P FrenchAdvance {Obrona francuska, 3.e5}
translate P FrenchTarrasch {Obrona francuska, wariant Tarrascha}
translate P FrenchWinawer {Obrona francuska, wariant Winawera}
translate P FrenchExchange {Obrona francuska, wariant wymienny}
translate P QueensPawn {Debiut piona hetmańskiego}
translate P Slav {Obrona słowiańska}
translate P QGA {Przyjęty gambit hetmański}
translate P QGD {Nieprzyjęty gabit hetmański}
translate P QGDExchange {Gambit hetmański, wariant wymienny}
translate P SemiSlav {Obrona półsłowiańska}
translate P QGDwithBg5 {Gambit hetmański z Bg5}
translate P QGDOrthodox {Gambit hetmański, wariant ortodoksalny}
translate P Grunfeld {Obrona Grünfelda}
translate P GrunfeldExchange {Obrona Grünfeld, wariant wymienny}
translate P GrunfeldRussian {Obrona Grünfelda, wariant rosyjski}
translate P Catalan {Partia katalońska}
translate P CatalanOpen {Partia katalońska, wariant otwarty}
translate P CatalanClosed {Partia katalońska, wariant zamknięty}
translate P QueensIndian {Obrona hetmańsko-indyjska}
translate P NimzoIndian {Obrona Nimzowitscha}
translate P NimzoIndianClassical {Obrona Nimzowitscha, wariant klasyczny}
translate P NimzoIndianRubinstein {Obrona Nimzowitscha, wariant Rubinsteina}
translate P KingsIndian {Obrona królewsko-indyjska}
translate P KingsIndianSamisch {Obrona królewsko-indyjska, wariant Sämischa}
translate P KingsIndianMainLine {Obrona królewsko-indyjska, wariant główny}

# FICS todo
translate P ConfigureFics {Konfiguruj FICS}
translate P FICSLogin {Zaloguj się}
translate P FICSGuest {Zaloguj się jako gość}
translate P FICSServerPort {Port serwera}
translate P FICSServerAddress {Adres IP}
translate P FICSRefresh {Odśwież}
translate P FICSTimeseal {Timeseal}
translate P FICSTimesealPort {Port Timeseal}
translate P FICSSilence {Filtr konsoli}
translate P FICSOffers {Propozycje}
# ====== AI translated ======
translate P FICSMakeOffer {Złóż ofertę}
translate P FICSGames {Partie}
translate P FICSFindOpponent {Znajdź przeciwnika}
translate P FICSTakeback {Cofnij}
translate P FICSTakeback2 {Cofnij 2}
translate P FICSInitTime {Czas (min)}
translate P FICSIncrement {Inkrement (sec)}
translate P FICSRatedGame {Partia liczona do rankingu}
translate P FICSAutoColour {Automatycznie}
translate P FICSManualConfirm {Potwierdź ręcznie}
translate P FICSFilterFormula {Filtruj przy użyciu formuły}
translate P FICSIssueSeek {Szukaj przeciwnika}
translate P FICSAccept {Akceptuj}
translate P FICSDecline {Odrzuć}
translate P FICSColour {Kolor}
translate P FICSSend {Wyślij}
translate P FICSConnect {Połącz}
# ====== AI translated ======
translate P FICSShouts {Okrzyki}
# ====== AI translated ======
translate P FICSTells {Wiadomości}
translate P FICSOpponent {Informacja o przeciwniku}
translate P FICSInfo {Informacja}
translate P FICSDraw {Proponuj remis}
translate P FICSRematch {Rewanż}
translate P FICSQuit {Wyłącz FICS}
# ====== AI translated ======
translate P FICSCensor {Cenzor}
# ====== AI translated ======
translate P Tournament {Turniej}
# ====== AI translated ======
translate P TourConfigure {Konfiguruj turniej}
# ====== AI translated ======
translate P TourEngineNum {Liczba silników}
# ====== AI translated ======
translate P TourName {Nazwa turnieju}
# ====== AI translated ======
translate P TourRounds {Liczba rund}
# ====== AI translated ======
translate P TourControl {Tempo gry na}
# ====== AI translated ======
translate P TourPer {Czas na posunięcie}
# ====== AI translated ======
translate P TourPer2 {Czas na partię (sekundy)}
# ====== AI translated ======
translate P TourClocks {Pokaż zegary}
# ====== AI translated ======
translate P TourAnimate {Animuj posunięcia}
# ====== AI translated ======
translate P TourComments {Oceny silnika jako komentarze}
# ====== AI translated ======
translate P TourShed {Harmonogram partii}
# ====== AI translated ======
translate P TourPause {Pauza}
# ====== AI translated ======
translate P TourEnd {Zakończ}
# ====== AI translated ======
translate P TourWinner {Zwycięzca(y)}
# ====== AI translated ======
translate P TourGame {Partia}
# ====== AI translated ======
translate P TourMove {Posunięcie}
# ====== AI translated ======
translate P TourBase {Czas podstawowy}
# ====== AI translated ======
translate P TourInc {Dodatek}
# ====== AI translated ======
translate P TourSecs {s}

translate P CCDlgConfigureWindowTitle {Konfiguruj grę korespondencyjną}
translate P CCDlgCGeneraloptions {Ustawienia ogólne}
translate P CCDlgDefaultDB {Domyślna baza:}
translate P CCDlgInbox {Skrzynka odbiorcza (ścieżka):}
translate P CCDlgOutbox {Skrzynka nadawcza (ścieżka):}
translate P CCDlgXfcc {Konfiguracja Xfcx:}
translate P CCDlgExternalProtocol {Zewnętrzna obsługa protokołów (np. Xfcc)}
translate P CCDlgFetchTool {Narzędzie pobierania:}
translate P CCDlgSendTool {Narzędzie wysyłania:}
translate P CCDlgEmailCommunication {Komunikacja e-mail}
translate P CCDlgMailPrg {Program pocztowy:}
translate P CCDlgBCCAddr {Adres (U)DW:}
translate P CCDlgMailerMode {Tryb:}
translate P CCDlgThunderbirdEg {np. Thunderbird, Mozilla Mail, Icedove...}
translate P CCDlgMailUrlEg {np. Evolution}
translate P CCDlgClawsEg {np Sylpheed Claws}
translate P CCDlgmailxEg {np. mailx, mutt, nail...}
translate P CCDlgAttachementPar {Parametr załącznika:}
translate P CCDlgInternalXfcc {Użyj wbudowanej obsługi Xfcc}
translate P CCDlgConfirmXfcc {Potwierdź posunięcia}
translate P CCDlgSubjectPar {Parametr tematu:}
translate P CCDlgDeleteBoxes {Opróżnij skrzynki nadawczą i odbiorczą}
translate P CCDlgDeleteBoxesText {Na pewno opróżnić foldery nadawczy i odbiorczy dla szachów korespondencyjnych? To wymaga synchronizacji, by wyświetlić aktualny stan Twoich partii}
translate P CCDlgConfirmMove {Potwierdź posunięcie}
translate P CCDlgConfirmMoveText {Jeśli potwierdzisz, następujące posunięcie i komentarz zostaną wysłane na serwer:}
translate P CCDlgDBGameToLong {Niezgodny wariant główny}
translate P CCDlgDBGameToLongError {Wariant główny w Twojej bazie jest dłuższy niż w skrzynce odbiorczej. Jeśli skrzynka odbiorcza zawiera aktualny stan partii, posunięcia zostały błędnie dodane do głównej bazy.\nW takim wypadku proszę skrócić wariant główny co najmniej do posunięcia\n}
translate P CCDlgStartEmail {Rozpocznij nową partię e-mail}
translate P CCDlgYourName {Imię i nazwisko:}
translate P CCDlgYourMail {Adres e-mail:}
translate P CCDlgOpponentName {Imię i nazwisko przeciwnika:}
translate P CCDlgOpponentMail {Adres e-mail przeciwnika:}
translate P CCDlgGameID {Unikatowy identyfikator partii:}
translate P CCDlgTitNoOutbox {Scid: skrzynka nadawcza}
translate P CCDlgTitNoInbox {Scid: skrzynka odbiorcza}
translate P CCDlgTitNoGames {Scid: brak partii korespondencyjnych}
translate P CCErrInboxDir {Katalog odbiorczy szachów korespondencyjnych:}
translate P CCErrOutboxDir {Katalog nadawczy szachów korespondencyjnych:}
translate P CCErrDirNotUsable {nie istnieje lub jest niedostępny.\nProszę sprawdzić i poprawić ustawienia.}
translate P CCErrNoGames {nie zawiera żadnych partii!\nProszę najpierw je pobrać.}
translate P CCDlgTitNoCCDB {Scid: brak bazy korespondencyjnej}
translate P CCErrNoCCDB {Nie otwarto bazy typu 'Szachy korespondencyjne'. Proszę otworzyć ją przed użyciem funkcji do gry korespondencyjnej.}
translate P CCFetchBtn {Pobierz partie z serwera i przetwórz skrzynkę odbiorczą}
translate P CCPrevBtn {Przejdź do poprzedniej partii}
translate P CCNextBtn {Przejdź do następnej partii}
translate P CCSendBtn {Wyślij posunięcie}
translate P CCEmptyBtn {Opróżnij skrzynkę odbiorczą i nadawczą}
translate P CCHelpBtn {Pomoc dla ikon i znaczników stanu.\nProszę wcisnąć F1, by zobaczyć ogólną pomoc.}
translate P CCDlgServerName {Nazwa serwera:}
translate P CCDlgLoginName  {Nazwa użytkownika:}
translate P CCDlgPassword   {Hasło:}
translate P CCDlgURL        {Adres Xfcc:}
translate P CCDlgRatingType {Typ rankingu:}
translate P CCDlgDuplicateGame {Nieunikatowy identyfikator partii}
translate P CCDlgDuplicateGameError {Ta partia jest powtórzona w bazie danych. Proszę usunąć wszystkie powtórzenia i uporządkować plik bazy  delete (Plik/Obsługa/Uporządkuj).}
translate P CCDlgSortOption {Sortowanie:}
translate P CCDlgListOnlyOwnMove {Tylko partie, gdzie jestem na posunięciu}
translate P CCOrderClassicTxt {Miejsce, turniej, runda, wynik, białe, czarne}
translate P CCOrderMyTimeTxt {Mój czas}
translate P CCOrderTimePerMoveTxt {Czas na posunięcie do następnej kontroli}
translate P CCOrderStartDate {Data rozpoczęcia}
translate P CCOrderOppTimeTxt {Czas przeciwnika}
translate P CCDlgConfigRelay {Konfiguruj obserwowanie ICCF}
translate P CCDlgConfigRelayHelp {Przejdź na stronę partii na http://www.iccf-webchess.com i wyświetl partię do obserwowania. Jeśli widzisz szachownicę, skopiuj adres z przeglądarki do listy poniżej (jeden adres na wiersz).\nPrzykład: http://www.iccf-webchess.com/MakeAMove.aspx?id=266452}
translate P ExtHWConfigConnection {Konfiguruj urządzenie zewnątrzne}
translate P ExtHWPort {Port}
translate P ExtHWEngineCmd {Polecenie programu}
translate P ExtHWEngineParam {Parametr programu}
translate P ExtHWShowButton {Pokaż przycisk}
translate P ExtHWHardware {Sprzęt}
translate P ExtHWNovag {Novag Citrine}
translate P ExtHWInputEngine {Program wejściowy}
translate P ExtHWNoBoard {Brak szachownicy}
translate P IEConsole {Terminal programu wejściowego}
translate P IESending {Posunięcia wysłane do}
translate P IESynchronise {Synchronizuj}
translate P IERotate  {Obróć}
translate P IEUnableToStart {Nie można uruchomić programu wejściowego:}
translate P DoneWithPosition {Pozycja zakończona}
translate P Board {Szachownica}
translate P showGameInfo {Pokaż informacje o partii}
translate P autoResizeBoard {Automatycznie zmień wielkość szachownicy}
translate P DockTop {Przenieś do góry}
translate P DockBottom {Przenieś do dołu}
translate P DockLeft {Przenieś na lewo}
translate P DockRight {Przenieś na prawo}
translate P Undock {Odłącz}
translate P ChangeIcon {Zmień ikonę}
# ====== AI translated ======
translate P More {Więcej}


# Drag & Drop
translate P CannotOpenUri {Nie można otworzyć adresu URI:}
# ====== AI translated ======
translate P InvalidUri {Upuszczona zawartość nie jest prawidłową listą URI.}
translate P UriRejected	{Następujące pliki są usunięte:}
# ====== AI translated ======
translate P UriRejectedDetail {Obsługiwane są tylko wymienione typy plików:}
# ====== AI translated ======
translate P EmptyUriList {Upuszczona zawartość jest pusta.}
# ====== AI translated ======
translate P SelectionOwnerDidntRespond {Przekroczono czas upuszczania: właściciel zaznaczenia nie odpowiedział.}
# ====== AI translated ======
translate P PasteAnal {Wklej analizę}
# ====== AI translated ======
translate P SortOpcodes {Sortuj kody}
# ====== AI translated ======
translate P AddPosition {Dodaj pozycję}
# ====== AI translated ======
translate P FindPos {Znajdź najgłębszą pozycję partii}
# ====== AI translated ======
translate P AnalPosition {Analizuj pozycje}
# ====== AI translated ======
translate P StripOpcodes {Usuń kody}
# ====== AI translated ======
translate P NoMoves {Brak posunięć z tej pozycji}
# ====== AI translated ======
translate P CountBestMoves {Licz najlepsze posunięcia}


### Formerly hard coded strings
# ====== Machine translated (AI), please check ======
# tcl/edit.tcl
translate P SetupBoard {Ustaw pozycję}
translate P LeftButtonPaste {Lewy przycisk: wklej,}
translate P MiddleSelect {środkowy: zaznacz,}
translate P RightButtonClear {prawy: wyczyść}
translate P SwapColours {Zamień kolory}
# tcl/end.tcl
translate P UpMove {Na posunięciu}
translate P SetFileExportText {Tekst eksportu dla plików %s}
translate P LaTeXSystemOptions {Opcje systemu LaTeX}
translate P CommandForS {Polecenie dla %s:}
translate P ResetDefault {Przywróć domyślne}
translate P ConvertNullMovesComments {Zamień posunięcia zerowe na komentarze}
translate P CharacterEncoding {Kodowanie znaków}
translate P PGNFile {plik PGN}
translate P HTMLFile {plik HTML}
translate P LaTeXFile {plik LaTeX}
translate P AddGames {Dodaj partie do %s}
translate P CreateS {Utwórz %s}
translate P SaveGameList {Zapisz listę partii}
translate P Default {Domyślne}
translate P SetGameInformation {Dane partii}
translate P ECOCode2 {Kod ECO}
translate P AsLastGame {Jako ostatnią partię}
translate P TextAtStart {Tekst na początku pliku %s}
translate P TextAtEnd {Tekst na końcu pliku %s}
# tcl/file.tcl
translate P OpeningReadOnly {Otwieranie %s tylko do odczytu\n}
# tcl/file/bookmark.tcl
translate P NestFolders {Zagnieżdżaj foldery}
# tcl/file/epd.tcl
translate P EPDFile {Plik EPD: %s}
translate P EPDFileHasBeen {Ten plik EPD został zmieniony.\nCzy zapisać go?}
translate P AnalyzeEPD {Analizuj EPD}
translate P AnalyzingWithSecsMove {Analiza: %s (%s s/posunięcie)}
translate P StripEPDOpcode {Usuń kod EPD}
translate P EPDOpcodeRemovedFrom {Kod EPD do usunięcia z %s}
translate P StripEPDField {Usuń pole EPD}
# tcl/file/finder.tcl
translate P ScidRename {Scid: zmień nazwę}
translate P NewName {Nowa nazwa}
# tcl/file/maint.tcl
translate P AllocateRatings {Przypisz rankingi}
translate P StrippingCannotUndone {Usunięcia %s nie można cofnąć.}
translate P EnterTagNameValue {Podaj nazwę i wartość znacznika}
translate P ScidAddedEloRatings {   Scid dodał %s rankingów Elo w %s partiach.\n}
translate P NameFileAlreadyCompacted {   Plik nazw jest już skompaktowany.\n}
translate P DoneN {   Gotowe.\n}
translate P GameFileAlreadyCompacted {   Plik partii jest już skompaktowany.\n}
translate P Done {Gotowe.}
translate P ReadWrite {%s (odczyt/zapis)}
# tcl/file/recent.tcl
translate P NumberGamesGameHistory {Liczba partii w historii}
translate P NumberPlayersHistory {Liczba zawodników w historii}
# tcl/file/spellchk.tcl
translate P ScidSpellcheckTitle {Scid: pisownia %s}
# tcl/game.tcl
translate P ThereNoGameEmpty {  Brak partii w tym kierunku: baza jest pusta.}
translate P ThereNoGameCurrent {  Brak dalszych partii w tym kierunku w filtrze.}
translate P GameAlreadyLoaded {  Partia %s jest już wczytana.}
# tcl/main.tcl
translate P Promotion {Promocja}
translate P MoveDelay {Opóźnienie między posunięciami}
translate P FicsWarningBoardDoesn {FICS: uwaga, szachownica nie pokazuje pozycji bieżącej partii}
# tcl/menus.tcl
translate P SelectUpTablebaseDirectories {Wybierz do 4 folderów z bazami końcówek:}
translate P OptionsSaved {Opcje zapisano w %s}
translate P DefaultBasesCleared {Bazy domyślne wyczyszczone}
translate P DefaultBasesNow {Bazy domyślne: %s}
# tcl/search/board.tcl
translate P CheckTest {Test szacha}
# tcl/search/header.tcl
translate P FIDETitle {Tytuł FIDE %s}
translate P ResultS {Wynik: %s}
translate P ChooseECORange {Wybierz zakres ECO}
translate P GameEndAny {Dowolne}
translate P GameEndCheckmate {Mat}
translate P GameEndStalemate {Pat}
# tcl/search/material.tcl
translate P QRBP {(%s = %s - %s; H=9 W=5 G=3 S=3 P=1)}
# tcl/tools/analysis.tcl
translate P SeqCount {Liczba posunięć}
translate P MainPVVisualisationLength {Posunięcia wariantu głównego pokazywane jako sekwencja}
translate P ColourBar {Pasek kolorów}
translate P HotKey {Skrót}
translate P MateInS {Mat w %s}
translate P MateInS2 {Mat w %s...}
translate P EngineThinkingTime {Czas myślenia silnika}
translate P Mainboard {Główna szachownica}
translate P ScidExeDir {Folder scid.exe}
translate P MiddleClickSeeMoves {\n\n\n     Środkowy klik pokazuje posunięcia\n}
translate P LoadS {Obciążenie CPU: %s }
translate P TBHits {Trafienia TB: %s }
translate P EngineInitWait {Poczekaj kilka sekund, aż silnik będzie gotowy.\n(Jeśli analiza się nie pojawia, przejdź o posunięcie do przodu lub do tyłu.)}
translate P ConfigureEngine {Konfiguruj silnik}
translate P BoardArrows {Strzałki}
translate P BoardSequential {Sekwencja}
translate P BoardPosition {Pozycja końcowa}
translate P EngineLogTitle {Dziennik %s}
# tcl/tools/calvar.tcl
translate P InitialThinkingTime {Początkowy czas myślenia}
translate P VariationThinkingTime {Czas myślenia na wariant}
# tcl/tools/comp.tcl
translate P STournament {Turniej %s}
translate P SSGames {%s: %s partii}
translate P SGames {%s partii}
translate P VResult {%s - %s wynik: %s}
# tcl/tools/correspondence.tcl
translate P CorrespondenceChessOptionsWere {Opcje gry korespondencyjnej zapisano w: %s}
# tcl/tools/email.tcl
translate P ScidEmailManager {Scid: menedżer poczty}
translate P OpponentList {Lista przeciwników}
translate P Edit2 {Edytuj...}
translate P Delete2 {Usuń...}
translate P LoadGame2 {Wczytaj partię}
translate P SendEmail {Wyślij e-mail...}
translate P ReceivedToday {Odebrane dziś}
translate P SentToday {Wysłane dziś}
translate P Settings {Ustawienia}
translate P SendEmailUsing {Wysyłaj przez:}
translate P SMTPServer {Serwer SMTP:}
translate P SendmailProcess {Proces sendmail:}
translate P EmailAddressFields {Pola adresu e-mail:}
translate P From {Od:}
translate P EmailTimes {Czasy e-maili dla %s}
translate P From2 {Od: }
translate P To {Do: }
translate P Subject {Temat: }
translate P EmailMessageWasSent {E-mail został wysłany; kopię dodano do %s}
translate P AddOpponentDetails {Dodaj przeciwnika}
translate P EditOpponentDetails {Edytuj przeciwnika}
translate P EmailAddress {Adres e-mail: }
translate P GameNumbers {Numery partii: }
translate P Signature {Podpis: }
translate P ScidEmailTimes {Scid: czasy e-maili}
translate P SendEmail2 {Wyślij e-mail do %s}
# tcl/tools/fics.tcl
translate P ConfigureFics2 {Konfiguruj FICS}
translate P ScidOffersGraphDisabled {Scid: wykres ofert wyłączony podczas gry}
translate P ScidSmovesDisabledWhile {Scid: smoves wyłączone podczas gry}
translate P ScidFollowDisabledWhile {Scid: follow+ wyłączone podczas gry}
translate P ScidFollowNeedsPlayer {Scid: follow+ wymaga nazwy gracza}
translate P OffersDraw {%s proponuje remis}
translate P FicsOffers {Oferty FICS}
translate P SForS {%s dla %s}
translate P ExaminingGame {%s: %s - %s (badanie partii %s)}
translate P NowExaminingGame {Badanie partii %s}
translate P SSSGame {%s: %s - %s (partia %s: %s)}
translate P AwaitingOffer {Oczekiwanie na ofertę}
translate P SSSecs {%s (%s s)}
translate P NoOffers {Brak ofert}
# tcl/tools/graphs.tcl
translate P StartYear {Rok początkowy}
translate P SinceS {Od %s}
translate P StartELO {Początkowe Elo}
translate P ScoreGraph {Wykres oceny}
translate P TimeGraphSeconds {Wykres czasu (sekundy)}
# tcl/tools/import.tcl
translate P ScidImportPGNGame {Scid: importuj partię PGN}
translate P ScidImportingPGNFile {Scid: importowanie pliku PGN}
translate P ImportingFile {Importowanie pliku %s\n}
translate P Successfully { pomyślnie.}
translate P Undo {Cofnij}
translate P Redo {Ponów}
translate P SelectAll {Zaznacz wszystko}
translate P NImportedGame {\nZaimportowano partii: %s}
translate P NImportedGames {\nZaimportowano partii: %s}
# tcl/tools/inputengine.tcl
translate P ExternalHardwareOptionsWere {Opcje sprzętu zewnętrznego zapisano w: %s}
translate P StoreClock {Zapisz zegar}
translate P Setup {Ustawienia}
# tcl/tools/optable.tcl
translate P GeneratingReport {Tworzenie raportu}
translate P AddOpeningReportFavorite {Dodaj raport debiutowy do ulubionych}
translate P EnterNamePosition {Podaj nazwę tej pozycji}
translate P ExistingFavoriteReportNames {Istniejące ulubione raporty}
translate P GenerateReports {Utwórz raporty...}
translate P SelectReportType2 {Wybierz typ raportu:}
translate P Full {Pełny}
translate P CompactNoTheoryTable {Zwięzły (bez tabeli teorii)}
translate P TheoryTableOnly {Tylko tabela teorii}
translate P SelectReportFileFormat {Wybierz format pliku:}
translate P SaveReportsFolder {Zapisz raporty w folderze}
translate P GeneratingReports {Tworzenie raportów}
translate P GeneratingReportsPleaseWait {Tworzenie raportów. Proszę czekać...}
translate P None2 {brak}
# tcl/tools/preport.tcl
translate P GeneratePlayerReport {Utwórz raport zawodnika}
translate P Player2 {Zawodnik:}
translate P Color {Kolor:}
translate P StartPosition {Pozycja początkowa:}
translate P GameStart2 {Początek partii}
translate P CurrentPosition {Bieżąca pozycja}
translate P GeneratingReportInformation {Tworzenie danych raportu}
translate P PlayerReportHelp {Pomoc raportu zawodnika}
# tcl/tools/sergame.tcl
translate P SWins {%s wygrywa}
# tcl/tools/tablebase.tcl
translate P NNoSummaryTablebase {\nBrak podsumowania dla tej bazy końcówek.}
translate P UGamesPerMillion {    %5u partii na milion\n\n}
translate P SideLongest {Strona  Najdłuższa %     %     %\n}
translate P MoveMateWinDraw {na ruchu  mat    Wygr. Remis Przegr.\n}
translate P White2 {Białe     }
translate P Black2 {Czarne    }
translate P MutualZugzwangs {Wzajemne zugzwangi: }
translate P BlackDrawsWhiteLoses { Czarne remis, białe przegrywają: }
translate P WhoeverMovesLoses { Kto ma ruch, przegrywa:   }
translate P DN {%5d\n}
translate P TrainingModeResultsHidden {\n (Tryb treningowy; wyniki ukryte)}
translate P OnlineNoResult {Online: brak wyniku}
translate P NSelectedZugzwangPositions {\nWybrane pozycje zugzwangu:}
translate P WonSN {Wygrana  %s\n}
translate P DrawnSN {Remis    %s\n}
translate P LossSN {Przegrana %s\n}
translate P OnlineResultNotFound {Online: nie znaleziono wyniku\nNieprawidłowy FEN dla Shreddera\nBiałe bierki %s Czarne bierki %s\n}
translate P OnlineResultNotFound2 {Online: nie znaleziono wyniku\n}
translate P CursedWin {Wygrana (remis 50 posunięć) %s\n}
translate P BlessedLoss {Przegrana (remis 50 posunięć) %s\n}
translate P TBNoResult {Brak wyniku}
# ====== AI translated ======
# ====== AI translated ======
translate P CloudChessdbTip {Wszystkie znane posunięcia z szansami wygranej z chessdb.cn (około 71 miliardów pozycji)}
# ====== AI translated ======
translate P CloudLichessTip {Do 5 wariantów silnika z ocen w chmurze Lichess (około 320 milionów pozycji)}
# ====== AI translated ======
# ====== AI translated ======
translate P CloudCacheUsed {Użyta pamięć podręczna}
# ====== AI translated ======
translate P CloudOff {Offline, brak w pamięci podręcznej}
# ====== AI translated ======
translate P CloudArrow {Strzałka po najechaniu}
# ====== AI translated ======
translate P CloudMaxAge {Odśwież pamięć podręczną po}
# ====== AI translated ======
translate P CloudDay {1 dniu}
# ====== AI translated ======
translate P CloudDays {%d dniach}
# ====== AI translated ======
translate P CloudArrowColour {Kolor strzałki...}
# ====== AI translated ======
translate P CloudEval {Ocena}
# ====== AI translated ======
translate P CloudLine {Wariant}
# ====== AI translated ======
translate P CloudMove {Pos.}
# ====== AI translated ======
translate P CloudScore {Wynik}
# ====== AI translated ======
translate P CloudClear {Wyczyść pamięć podręczną}
# ====== AI translated ======
translate P CloudClearAsk {Usunąć wszystkie pozycje otrzymane z serwerów?\nPozycje dostarczone ze Scid zostaną zachowane.}
# ====== AI translated ======
translate P CloudOnlineTip {Pytaj serwer o pozycje, których nie ma w pamięci podręcznej}
# ====== AI translated ======
translate P CloudOnline {Online}
# ====== AI translated ======
translate P CloudCache {Pamięć podręczna}
# ====== AI translated ======
translate P CloudOffline {Offline/pamięć podręczna}
# ====== AI translated ======
translate P CloudWait {Łączenie z serwerem}
# ====== AI translated ======
translate P CloudNoConnection {Brak połączenia}
# ====== AI translated ======
translate P CloudUnknown {Nieznana pozycja}
# ====== TODO To be translated ======
translate P CloudTraining {Training: play for the side to move}
# ====== TODO To be translated ======
translate P CloudTrainingMode {Training with Lichess Masters/Games}
# ====== TODO To be translated ======
translate P CloudTrainingMost {Most frequent move}
# ====== TODO To be translated ======
translate P CloudTrainingRandom {Random, as often as played}
# ====== TODO To be translated ======
translate P CloudOutOfBook {Out of book}
# ====== TODO To be translated ======
translate P CloudBlocked {Too many requests, Lichess asks to wait a minute}
# ====== TODO To be translated ======
translate P CloudFilter {Lichess Games filter...}
# ====== TODO To be translated ======
translate P CloudDownload {Download Lichess games}
# ====== TODO To be translated ======
translate P CloudDownloadUser {Lichess user name:}
# ====== TODO To be translated ======
translate P CloudDownloadMax {Newest games (empty: all):}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate P CloudDownloadStart {Download}
# ====== TODO To be translated ======
translate P CloudDownloading {Downloading: %d KB}
# ====== TODO To be translated ======
translate P CloudDownloadNoUser {Lichess user not found}
# ====== TODO To be translated ======
translate P CloudBroadcast {Lichess broadcasts}
# ====== TODO To be translated ======
translate P CloudBroadcastMonths {Monthly databases: all official Lichess broadcasts since 2020}
# ====== TODO To be translated ======
translate P CloudBroadcastFrom {From}
# ====== TODO To be translated ======
translate P CloudBroadcastTo {to}
# ====== TODO To be translated ======
translate P CloudBroadcastTours {Tournaments}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate P CloudBroadcastName {Tournament}
# ====== TODO To be translated ======
translate P CloudBroadcastPlayers {Top players}
# ====== TODO To be translated ======
translate P CloudBroadcastGet {Download selected}
# ====== TODO To be translated ======
translate P CloudBroadcastTotal {Total: %s MB, %s games}
# ====== TODO To be translated ======
translate P CloudBroadcastSelected {Selected tournaments: %d, games: %s}
# ====== TODO To be translated ======
translate P CloudBroadcastPreview {Players}
# ====== TODO To be translated ======
translate P CloudBroadcastAllPlayers {All players}
# ====== TODO To be translated ======
translate P CloudBroadcastPerf {Performance}
# ====== TODO To be translated ======
translate P CloudBroadcastHead {# Ti Name Elo Fed Pts Perf +/-}
# ====== TODO To be translated ======
translate P CloudBroadcastAge {%d years}
# ====== TODO To be translated ======
translate P CloudBroadcastRank {Rank}
# ====== TODO To be translated ======
translate P CloudBroadcastPoints {Points}
# ====== TODO To be translated ======
translate P CloudBroadcastGamesHead {# Col Res Moves Ti Opponent Elo Fed +/-}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate P CloudBroadcastOngoing {Ongoing}
# ====== TODO To be translated ======
translate P CloudBroadcastPast {Finished}
# ====== TODO To be translated ======
translate P CloudBroadcastStandings {Standings}
# ====== TODO To be translated ======
translate P CloudBroadcastStandingsTip {The official standings of the tournament in the web browser}
# ====== TODO To be translated ======
translate P CloudBroadcastGroup {No players yet: this part has no games yet. It belongs to "%s":}
# ====== TODO To be translated ======
translate P CloudBroadcastLive {live}
# ====== TODO To be translated ======
translate P CloudBroadcastNoPlayers {Lichess has no list of players for this tournament.}
# ====== TODO To be translated ======
translate P CloudBroadcastFound {%d tournaments from Lichess}
# ====== TODO To be translated ======
translate P CloudBroadcastImport {importing}
# ====== TODO To be translated ======
translate P CloudBroadcastDone {Download finished}
# ====== TODO To be translated ======
translate P CloudBroadcastSkipped {Chess960 games left out: %d}
# ====== TODO To be translated ======
translate P CloudBroadcastZstd {The program zstd is needed to unpack the monthly databases.\nPlease install it (on Linux the package "zstd").}
# ====== TODO To be translated ======
translate P CloudDownloadReadOnly {The current database is read-only or not open.}
# ====== TODO To be translated ======
translate P CloudSpeeds {Time control}
# ====== TODO To be translated ======
translate P CloudRatings {Average rating}
# ====== TODO To be translated ======
translate P CloudRapid {Rapid}
# ====== TODO To be translated ======
translate P CloudClassical {Classical}
# ====== TODO To be translated ======
translate P CloudCorrespondence {Correspondence}
# ====== TODO To be translated ======
translate P CloudToken {Lichess token...}
# ====== TODO To be translated ======
translate P CloudNoToken {Lichess token missing}
# ====== TODO To be translated ======
translate P CloudTokenBad {Lichess token not accepted}
# ====== TODO To be translated ======
translate P CloudTokenNeeded {The Lichess opening explorer needs a free personal token. Click here to enter it.}
# ====== TODO To be translated ======
translate P CloudTokenHelp {The Lichess opening explorer only answers with a personal token.\n\n"Create token" opens the Lichess page for it (log in first).\nDo not tick any of the boxes there, just click the button at the bottom.\nThen copy the token (it starts with lip_) into this field.\n\nWithout ticked boxes, the token can only read public data.\n\nThe token also makes "Download Lichess Games" faster:\n30 instead of 20 games a second, 60 for your own games.}
# ====== TODO To be translated ======
translate P CloudTokenCreate {Create token...}
translate P WhiteDrawsBlackLoses { Białe remis, czarne przegrywają: }
# tcl/tools/tacgame.tcl
translate P FischerChess {Szachy Fischera}
translate P RandomPawns {Losowe pionki}
translate P PhalanxRandomPawns {Phalanx (losowe pionki %s)}
# tcl/tools/uci.tcl
translate P UCIConfigure {Konfiguracja UCI %s}
# tcl/utils/date.tcl
translate P ScidChooseDate {Scid: wybierz datę}
# tcl/utils/font.tcl
translate P ScidFont {Scid: czcionka %s}
translate P Sample {Przykład}
translate P FontStyle {Styl czcionki}
# tcl/utils/selectcolor.tcl
translate P PickFromScreen {Pobierz z ekranu}
translate P BaseColours {Kolory podstawowe}
translate P UserColours {Kolory użytkownika}
translate P ColourSelectors {Wybór kolorów}
# tcl/utils/sound.tcl
translate P ScidSoundOptions {Scid: opcje dźwięku}
translate P ScidCouldNotFind {Scid nie znalazł przy starcie pakietu audio Snack. Dźwięk jest wyłączony.}
translate P PlayTickTockSound {Graj tik-tak zamiast posunięcia}
translate P SoundSystem {System dźwięku}
translate P SnackSoundDevice {Urządzenie dźwięku Snack}
translate P SoundCommand {Polecenie odtwarzania}
translate P SoundNone {Brak dźwięku}
translate P SoundUseCommand {Polecenie}
# tcl/windows/book.tcl
translate P STuning {Strojenie %s}
translate P MovesOtherBookPositions {Posunięcia prowadzące do innych pozycji z książki}
# tcl/windows/eco.tcl
translate P GamesClassified {Sklasyfikowano %s / %s partii}
# tcl/windows/gamelist.tcl
translate P ScidMoveGame {Scid: przejdź do partii N}
translate P MoveGame {Przejdź do partii N}
translate P AddColumn {Dodaj kolumnę}
translate P RemoveColumn {Usuń kolumnę}
# tcl/windows/switcher.tcl
translate P SwitcherColour {Kolor przełącznika baz}
translate P CurrentGameColour {Kolor bieżącej partii}
translate P ChooseDatabaseType {Wybierz typ bazy}
translate P BaseTypeNames {{Nieznany} {Baza tymczasowa} {Schowek} {Plik PGN} {Moje partie} {Duża baza} {Szachy korespondencyjne} {Szachy komputerowe} {Indeks partii} {Kolekcja zawodnika} {Turniej} {Internet} {Partie arcymistrzów} {Partie mistrzów międzynarodowych} {Partie błyskawiczne} {Taktyka} {Końcówki} {Debiuty białymi} {Debiuty czarnymi} {Debiuty dla obu kolorów} {Teoria: 1.c4} {Teoria: 1.d4} {Teoria: 1.d4 d5} {Teoria: odrzucony gambit hetmański} {Teoria: obrona słowiańska} {Teoria: 1.d4 Sf6} {Teoria: 1.e4} {Teoria: obrona sycylijska} {Teoria: obrona sycylijska 1.e4 c5 2.Sf3 d6 3.d4} {Teoria: Caro-Kann} {Teoria: obrona francuska} {Teoria: debiuty otwarte}}
# tcl/windows/tree.tcl
translate P MoveComment {Komentarz do posunięcia}
translate P PositionComment {Komentarz do pozycji}

}

### Tips of the day in Polish:

set tips(P) {
  {
    Scid ma ponad 30 <a Index>stron pomocy</a> i w większości okien Scida
    naciśnięcie klawisza <b>F1</b> spowoduje wyświetlenie odpowiedniej
    strony.
  }
  {
    Niektóre okna Scida (np. informacje pod szachownicą,
    <a Switcher>przełącznik baz</a>) mają menu przywoływane prawym przyciskiem
    myszy. Spróbuj nacisnąć prawy przycisk myszy w każdym oknie, by
    sprawdzić, czy menu jest dostępne i jakie funkcje zawiera.
  }
  {
    Scid pozwala wprowadzać posunięcia na kilka różnych sposobów.
    Możesz użyć myszy (z wyświetlaniem możliwych posunięć lub bez)
    albo klawiatury (z opcjonalnym automatycznym dopełnianiem).
    Więcej informacji można znaleźć na stronie pomocy
    <a Moves>Wprowadzenie posunięć</a>.
  }
  {
    Jeśli masz kilka baz, które otwierasz często, dodaj
    <a Bookmarks>zakładkę</a> dla każdej z nich. Umożliwi to łatwe
    otwieranie baz z menu.
  }
  {
    Możesz obejrzeć wszystkie posunięcia w aktualnej partii
    (z wariantami i komentarzami lub bez) w <a PGN>Oknie PGN</a>.
    W oknie PGN możesz przejść do dowolnego posunięcia, klikając
    na nim lewym przyciskiem myszy oraz użyć środkowego lub prawego
    przycisku myszy do obejrzenia aktualnej pozycji.
  }
  {
    Możesz kopiować partie z bazy do bazy przeciągając je lewym
    przyciskiem myszy w oknie <a Switcher>Przełącznika baz</a>.
  }
  {
    Scid może otwierać pliki PGN, nawet jeśli są one skompresowane
    Gzip-em (z rozszerzeniem .gz). Pliki PGN mogą być jedynie
    czytane, więc jeśli chcesz coś zmienić, utwórz nową bazę Scida
    i skopiuj do niej partie z pliku PGN.
  }
  {
    Jeśli masz dużą bazę i często używasz okna <a Tree>Drzewa wariantów</a>,
    warto wybrać polecenie <b>Twórz standardowy plik cache/b>
    z menu Plik okna Drzewo wariantów. Statystyki dla najpopularniejszych
    pozycji debiutowych zostaną zapamiętane w pliku, co przyspieszy
    działanie drzewa.
  }
  {
    <a Tree>Drzewo wariantów</a> może pokazać wszystkie posunięcia
    z aktualnej pozycji, ale jeśli chcesz zobaczyć wszystkie kolejności
    posunięć prowadzące do aktualnej pozycji, możesz użyć
    <a OpReport>Raportu debiutowego</a>.
  }
  {
    W <a GameList>liście partii</a> kliknij lewym lub prawym przyciskiem
    myszy na nagłówku wybranej kolumny, by zmienić jej szerokość.
  }
  {
    W oknie <a PInfo>Informacja o graczu</a> (kliknij na nazwisku gracza
    w polu pod szachownicą, by je otworzyć) możesz łatwo ustawić
    <a Searches Filter>filtr</a> zawierający wszystkie partie danego
    gracza zakończeone wybranym wynikiem, klikając na dowolnej wartości
    wyświetlanej na <red>czerowono</red>.
  }
  {
    Podczas pracy nad debiutem warto użyć funkcji
    <a Searches Board>wyszukiwania pozycji</a> z opcją <b>Pionki</b> lub
    <b>Kolumny</b>. Pozowli to znaleźć inne warianty debiutowe z tą
    samą strukturą pionową.
  }
  {
    W polu informacji o partii (pod szachownicą) można użyć prawego
    przycisku myszy, by wyświetlić menu konfiguracji pola. Można
    np. ukryć następne posunięcie, co jest przydatne przy rozwiązywaniu
    zadań.
  }
  {
    Jeśli często używasz funkcji <a Maintenance>obsługi</a> na dużej
    bazie, możesz użyć okna <a Maintenance Cleaner>Zestaw zadań</a>
    do wykonania kilka funkcji naraz.
  }
  {
    Jeśli masz dużą bazę, w której większość partii ma ustawiony
    znacznik EventDate, możesz <a Sorting>posortować</a> ją
    wg tego znacznika (zamiast Daty). Dzięki temu wszystkie partie
    z jednego turnieju znajdą się koło siebie.
  }
  {
    Przed użyciem funkcji <a Maintenance Twins>usuwania podwójnych partii</a>
    dobrze jest <a Maintenance Spellcheck>sprawdzić pisownię</a>
    nazwisk w bazie, co usprawni wyszukiwanie powtórzeń.
  }
  {
    <a Flags>Flagi</a> są przydatne do oznaczania partii, które
    zawierają ważne motywy taktyczne, struktury pionowe, nowinki itd.
    Potem możesz znaleźć takie partie
    <a Searches Header>wyszukiwaniem wg nagłówka</a>.
  }
  {
    Jeśli przeglądasz partię i chcesz sprawdzić jakiś wariant nie
    zmieniając partii, możesz włączyć tryb testowania wariantu
    (klawisz <b>Ctrl+spacja</b> lub ikona na pasku narzędziowym).
    Po wyłączeniu trybu testowania powrócisz do pozycji z partii.
  }
  {
    ¯eby znaleźć najważniejsze partie (z najsilniejszymi przeciwnikami),
    w których powstała aktualna pozycja, otwórz <a Tree>Drzewo wariantów</a>
    i wybierz listę najlepszych partii. Możesz nawet wybrać tylko
    partie zakończone konkretnym wynikiem.
  }
  {
    Dobrą metodą na naukę debiutu przy użyciu dużej bazy jest
    włączenie trybu treningu w <a Tree>Drzewie wariantów</a>
    i gra z programem. Pozwala to sprawdzić, które posunięcia są
    grane najczęściej.
  }
  {
    Jeśli masz otwarte dwie bazy i chcesz obejrzeć
    <a Tree>Drzewo wariantów</a> dla pierwszej bazy, przeglądając
    partię z drugiej, kliknij przycisk <b>Blokada</b> na drzewie,
    by zablokować je na pierwszej bazie, a następnie przełącz się
    do drugiej bazy.
  }
  {
    Okno <a Tmt>Turnieje</a> jest przydatne nie tylko do znajdowania
    turniejów, ale pozwala także sprawdzić, w jakich turniejach grał
    ostatnio dany zawodnik i jakie turnieje są rozgrywane w wybranym
    kraju.
  }
  {
    Możesz użyć jednego z wielu typowych wzorców w oknie
    <a Searches Material>Wyszukiwania wg materiału</a> do znalezienia
    partii do studiowania debiutów lub gry środkowej.
  }
  {
    W oknie <a Searches Material>Wyszukiwanie wg materiału</a>, możesz
    ograniczyć liczbę znajdowanych partii przez warunek, by
    podany stosunek materiału utrzymywał się przynajmniej przez
    kilka półruchów.
  }
  {
    Jeśli masz ważną bazę, której nie chcesz przez przypadek zmienić,
    włącz <b>Tylko do odczytu...</b> w menu <b>Plik</b> po jej otwarciu
    (albo zmień prawa dostępu do pliku).
  }
  {
    Jeśli używasz XBoard-a lub WinBoard-a (albo programu szachowego,
    który pozwala na skopiowania pozycji w notacji FEN do schowka)
    i chcesz skopiować aktualną pozycję do Scid-a, wybierz
    <b>Copy position</b> w menu File programu XBoard/Winboard, a potem
    <b>Wklej aktywną partię ze schowka</b> z menu Edycja Scid-a.
  }
  {
    W oknie <a Searches Header>Wyszukiwanie wg nagłówka</a>,
    szukane nazwy graczy/turnieju/miejsca/rundy są znajdowane niezależnie
    od wielkości liter i również wewnątrz nazw.
    Zamiast tego możesz użyć poszukiwania z symbolami wieloznacznymi
    (gdzie "?" oznacza dowolny znak, zaś "*" - 0 lub więcej znaków),
    wpisując szukany tekst w cudzysłowie. Wielkość liter zostanie
    uwzględniona. Na przykład "*BEL" znajdzie wszystkie turnieje grane
    w Belgii (ale nie w Belgradzie).
  }
  {
    Jeśli chcesz poprawić posunięcie nie zmieniając następnych,
    otwórz okno <a Import>Pobierz partię</a>, wciśnij
    <b>Wklej aktualną partię</b>, zmień błędne posunięcie i wciśnij
    <b>Pobierz</b>.
  }
  {
    Jeśli plik klasyfikacji debiutowej ECO jest wczytany, możesz przejść
    do ostatniej sklasyfikowanej pozycji w partii za pomocą polecenia
    <b>Rozpoznaj debiut</b> w menu <b>Partia</b> (klawisz Ctrl+Shift+D).
  }
  {
    Jeśli chcesz sprawdzić wielkość lub datę modyfikacji pliku
    przed jego otwarciem, użyj okna <a Finder>Poszukiwacza plików</a>.
  }
  {
    <a OpReport>Raport debiutowy</a> pozwala dowiedzieć się więcej
    o konkretnej pozycji. Możesz zobaczyć wyniki, nazwiska najczęściej
    grających ją zawodników, typowe motywy pozycyjne itd.
  }
  {
    Możesz dodać większość typowych symboli (!, !?, += itd.) do
    aktualnego posunięcia lub pozycji za pomocą skrótów klawiszowych,
    bez potrzeby otwierania okna <a Comment>Edytora komentarzy</a>
    -- np. wciśnięcie "!" i Enter spowoduje dodanie symbolu "!".
    Na stronie <a Moves>Wprowadzanie posunięć</a> można znaleźć
    więcej informacji.
  }
  {
    Możesz łatwo przeglądać debiuty w bazie w oknie
    <a Tree>Drzewo wariantów</a>. W oknie Statystyka (klawisz Ctrl+I)
    można znaleźć informacje o ostatnich wynikach w wariancie oraz
    o partiach granych przez silnych graczy.
  }
  {
    Możesz zmienić wielkość szachownicy, naciskając <b>lewo</b> lub <b>prawo</b>
    przy wciśniętych klawiszach <b>Ctrl</b> i <b>Shift</b>.
  }
  {
    Po <a Searches>wyszukiwaniu</a> możesz łatwo przeglądać wszystkie
    znalezione partie, naciskając klawisz <b>góra</b> lub <b>dół</b>
    przy wciśniętym <b>Ctrl</b> by obejrzeć poprzednią/następną partię
    w filtrze.
  }
}

# end of polish.tcl
