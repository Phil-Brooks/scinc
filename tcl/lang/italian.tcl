### italian.tcl:
# Italian language support for Scid.
# Added by Giancarlo Bassi.
# Updated by Paolo Montrasi.
# Updated by Michele Rinesi on 19/02/2004.
# Untranslated messages are marked with a "***" comment.

addLanguage I Italian 0 ; # iso8859-1

proc setLanguage_I {} {

# File menu:
menuText I File "File" 0
menuText I FileNew "Nuovo..." 0 {Crea un nuovo database Scid}
menuText I FileOpen "Apri..." 0 {Apre un database Scid esistente}
menuText I FileClose "Chiudi" 0 {Chiude un database Scid attivo}
menuText I FileFinder "Finder" 0 {Apre la finestra per cercare i file}
menuText I FileSavePgn "Save Pgn..." 0 {}
menuText I FileOpenBaseAsTree "Apri come albero..." 0   {Apre un database nella finestra per l'albero}
menuText I FileOpenRecentBaseAsTree "Apri recente come albero" 0   {Apre un database recente nella finestra per l'albero}
menuText I FileBookmarks "Bookmarks" 0 {Menu' Bookmarks (chiave: Ctrl+B)}
menuText I FileBookmarksAdd "Aggiungi bookmark" 0 \
  {Memorizza la partita e la posizione del database attivo}
menuText I FileBookmarksFile "Memorizza bookmark" 0 \
  {Memorizza un bookmark per la partita e posizione corrente}
menuText I FileBookmarksEdit "Modifica bookmarks..." 0 \
  {Modifica il menu' dei bookmarks memorizzati}
menuText I FileBookmarksList "Mostra i bookmark come una lista" 0 \
  {Mostra le cartelle dei bookmarks come una lista, senza sottomenu'}
menuText I FileBookmarksSub "Mostra i bookmark come sottomenu'" 0 \
  {Mostra le cartelle dei bookmarks con sottomenu', non a lista}
menuText I FileReadOnly "Sola-lettura..." 0 \
  {Tratta il database attuale in sola lettura, prevenendo variazioni}
menuText I FileSwitch "Attiva un database" 0 \
  {Attiva uno fra i database aperti}
menuText I FileExit "Esci" 0 {Esce da Scid}

# Edit menu:
menuText I Edit "Edita" 0
menuText I EditAdd "Aggiunge una variante" 0 {Aggiunge una variante a questa mossa nella partita}
menuText I EditPasteVar "Variazione pasta" 0
menuText I EditDelete "Cancella Variante" 0 {Cancella una variante per questa mossa}
# ====== AI translated ======
menuText I EditDeleteComment "Elimina commento" 8
menuText I EditFirst "Variante principale" 5 \
  {Promuove a variante principale nella lista}
menuText I EditMain "Promuove una Variante a Linea Principale" 0 \
  {Promuove una variante a linea principale}
menuText I EditTrial "Prova una variante" 0 \
  {Attiva/disattiva la modalita' di prova di una variante, per provare idee direttamente sulla scacchiera}
menuText I EditStrip "Pulisci" 2 {Elimina commenti o varianti dalla partita corrente}
# ====== AI translated ======
menuText I EditUndo "Annulla" 0 {Annulla l'ultima modifica alla partita}
menuText I EditRedo "Redo" 0
menuText I EditStripComments "Commenti" 0 \
  {Elimina tutti i commenti e le annotazioni dalla parita corrente}
menuText I EditStripVars "Varianti" 0 {Elimina tutte le varianti dalla partita corrente}
menuText I EditStripBegin "Mosse dall'inizio" 1 \
  {Elimina le mosse dall'inizio della partita}
menuText I EditStripEnd "Mosse rimanenti" 0 \
  {Elimina le mosse rimanenti}
menuText I EditReset "Vuota la Clipbase" 0 \
  {Svuota completamente la clipbase}
menuText I EditCopy "Copia questa partita nella Clipbase" 1 \
  {Copia questa partita nella clipbase}
menuText I EditPaste "Incolla l'ultima partita nella Clipbase" 0 \
  {Incolla qui la partita della clipbase}
menuText I EditPastePGN "Paste Clipboard text as PGN game..." 10 \
  {Interpret the clipboard text as a game in PGN notation and paste it here} ;# ***
menuText I EditSetup "Posizione definita..." 10 \
  {Definisce una posizione per la partita corrente}
menuText I EditCopyBoard "Copia posizione" 6 \
  {Copia la posizione della scacchiera corrente in notazione FEN come testo (clipboard)}
menuText I EditCopyPGN "Copia PGN" 0 {}
menuText I EditPasteBoard "Incolla come posizione di partenza" 12 \
  {Imposta la posizione di partenza dalla selezione del testo corrente (clipboard)}

# Game menu:
menuText I Game "Partita" 0
menuText I GameNew "Nuova partita" 0 \
  {Torna alla posizione iniziale, rinunciando ai cambiamenti}
menuText I GameFirst "Carica la prima Partita" 13 {Carica la prima partita del filtro}
menuText I GamePrev "Carica la precedente Partita" 10 {Carica la precedente partita del filtro}
menuText I GameReload "Ricarica la Partita attuale" 0 \
  {Ricarica questa partita, eliminando ogni cambiamento eseguito}
menuText I GameNext "Carica la successiva Partita" 10 {Carica il successivo filtro di partite}
menuText I GameLast "Carica l'ultima partita" 9 {Carica l'ultima partita del filtro}
menuText I GameRandom "Carica una partica casuale" 8 {Carica una partita casuale del filtro}
menuText I GameNumber "Carica la partita numero..." 18 \
  {Carica una partita digitando il suo numero}
menuText I GameReplace "Salva: Sostituisce la partita..." 8 \
  {Salva questa partita, sostituendo la vecchia versione}
menuText I GameAdd "Save: Aggiunge la nuova partita..." 7 \
  {Salva questa partita come nuova partita nel database}
menuText I GameInfo "Informazioni del gioco insieme" 0
menuText I GameBrowse "Cerca giochi" 0
menuText I GameList "Tutti i giochi" 0
# ====== AI translated ======
menuText I GameDelete "Elimina partita" 0
menuText I GameDeepest "Identifica apertura" 0 \
  {Va' alla posizione di partita piu' profonda listata nel libro ECO}
menuText I GameGotoMove "Vai alla mossa numero..." 0 \
  {Va' al numero di mossa specificato nella partita attuale}
menuText I GameNovelty "Trova Novita'..." 7 \
  {Cerca la prima mossa mai giocata della partita corrente}

# Search Menu:
menuText I Search "Cerca" 0
menuText I SearchReset "Annulla il filtro" 0 {Annulla il filtro per includere tutte le partite}
menuText I SearchNegate "Filtro Negato" 0 {Nega il filtro per comprendere solo partite escluse}
menuText I SearchEnd "Sposta ultimo filtro" 0
menuText I SearchCurrent "Posizione attuale..." 0 {Cerca la attuale posizione}
menuText I SearchHeader "Intestazione..." 0 {Ricerca per intestazione (giocatore, evento, etc)}
menuText I SearchMaterial "Materiale/Schema..." 0 {Ricerca per materiale o schema posizionale}
menuText I SearchMoves {Moves} 0 {}
menuText I SearchUsing "Uso del file di ricerca..." 0 {Ricerca mediante un file di Opzioni}
# ====== TODO To be translated ======
menuText I Cloud "Cloud" 0
# ====== TODO To be translated ======
menuText I CloudMenuDownload "Download Lichess Games..." 0 {Download the newest games of a Lichess player into the current database}
# ====== TODO To be translated ======
menuText I CloudMenuBroadcast "Lichess Broadcasts..." 8 {Download the games of tournaments that Lichess broadcasts, into the current database}
# ====== TODO To be translated ======
menuText I CloudMenuToken "Lichess Token..." 8 {Enter the personal Lichess token for the opening explorer and faster game downloads}
# ====== TODO To be translated ======
menuText I CloudMenuCacheInfo "Cache Info" 6 {How many positions are in the Cloud Database cache}
# ====== TODO To be translated ======
menuText I CloudMenuClear "Clear Cache" 0 {Delete all positions received from the servers}
# ====== TODO To be translated ======
menuText I CloudMenuHelp "Help" 0 {Help for the Cloud Database window}

# Windows menu:
menuText I Windows "Finestre" 2
menuText I WindowsGameinfo "Game Info" 0 {Show/hide the game info panel}
menuText I WindowsComment "Editor di commenti" 10 {Apre/chiude l'editor di commenti}
menuText I WindowsGList "Lista di Partite" 0 {Apre/chiude la finestra di lista di partite}
menuText I WindowsPGN "Finestra PGN" 9 {Apre/chiude la finestra PGN (notazione di partita)}
menuText I WindowsCross "Tabella" 0 {Mostra la tabella di torneo per questa partita}
menuText I WindowsPList "Trova giocatore" 2 {Apre/chiude la finestra per la ricerca di un giocatore}
menuText I WindowsTmt "Trova torneo" 2 {Apre/chiude la finestra per la ricerca di un torneo}
menuText I WindowsSwitcher "Selezione di Database" 11 {Apre/chiude la finestra per la selezione di un Database}
menuText I WindowsMaint "Finestra di gestione" 12 {Apre/chiude la finestra per la gestione di un Database}
menuText I WindowsECO "Navigazione ECO" 12 {Apre/chiude la finestra di navigazione ECO}
menuText I WindowsStats "Finestra di statistica" 12 {Apre/chiude la finestra di filtro statistico}
menuText I WindowsTree "Finestra di albero" 12 {Apre/chiude la finestra di albero}
menuText I WindowsTB "Finestra di Tablebase di finale" 12 \
  {Apre/chiude la finestra Tablebase}
menuText I WindowsBook "Libro delle aperture" 0 {Apre/chiude la finestra del libro delle aperture}
# ====== AI translated ======
menuText I WindowsCloud "Database cloud" 9 {Apri/chiudi la finestra del database cloud (chessdb.cn)}
menuText I WindowsCorrChess "Gioco per corrispondenza" 0 {Apre/chiude la finestra per il gioco per corrispondenza}

# Tools menu:
menuText I Tools "Strumenti" 0
menuText I ToolsAnalysis "Motore di analisi..." 10 \
  {Inizia/termina il motore di analisi scacchistica}
menuText I ToolsEmail "Gestione Email" 10 \
  {Apre/chiude la finestra di gestione di partite per posta elettronica}
menuText I ToolsFilterGraph "Grafici relativi" 7 \
  {Apre/chiude la finestra dei grafici sul filtro con valori relativi}
menuText I ToolsAbsFilterGraph "Grafici assoluti" 7 {Apre/chiude la finestra dei grafici sul filtro con valori assoluti}
menuText I ToolsOpReport "Rapporto di Apertura" 0 \
  {Genera un rapporto di apertura per l'attuale posizione}
menuText I ToolsTracker "Dislocazione dei Pezzi"  0 {Apre/chiude la finestra con la traccia sulla dislocazione dei pezzi}
menuText I ToolsTraining "Allenamento"  0 {Strumenti per l'allenamento (tattica, aperture,...) }
menuText I ToolsComp "Tournament" 2 {Chess engine tournament}
menuText I ToolsTacticalGame "Partita tattica"  0 {Gioca una partita con le tattiche}
menuText I ToolsSeriousGame "Partita seria"  0 {Gioca una partita seria}
menuText I ToolsTrainTactics "Tattiche"  0 {Risolvi problemi tattici}
# ====== AI translated ======
menuText I ToolsTrainOpening "Allenamento aperture" 12 {Allenamento del repertorio}
menuText I ToolsTrainCalvar "Calcolo delle varianti"  0 {Allenati sul calcolo delle varianti}
menuText I ToolsTrainFindBestMove "Trova la mossa migliore"  0 {Trova la mossa migliore}
menuText I ToolsTrainFics "Gioca su internet"  0 {Gioca su freechess.org}
menuText I ToolsBookTuning "Raffina il libro delle aperture" 0 {Raffina il libro delle aperture}
menuText I ToolsMaint "Gestione" 0 {Strumenti di gestione di un database Scid}
menuText I ToolsMaintWin "Finestra di Gestione" 0 \
  {Apre/chiude la finestra di gestione di un database Scid}
# ====== AI translated ======
menuText I ToolsMaintExtra "Tag extra" 4 {Tag extra}
menuText I ToolsMaintCompact "Compatta database..." 0 \
  {Compatta i file di database, rimuovendo le partite cancellate e i nomi non usati}
menuText I ToolsMaintClass "Classificazione ECO di partite..." 2 \
  {Ricalcola il codice ECO di tutte le partite}
menuText I ToolsMaintSort "Ordina database..." 0 \
  {Ordina tutte le partite nel database}
menuText I ToolsMaintDelete "Cancella le partite doppie..." 20 \
  {Cerca le partite duplicate e le seleziona per cancellarle}
menuText I ToolsMaintTwin "Finestra di controllo delle doppie" 0 \
  {Apre/aggiorna la finestra del controllo dei duplicati}
menuText I ToolsMaintNameEditor "Finestra di editor dei nomi" 0 \
  {Apre/chiude la finestra di editor dei nomi}
menuText I ToolsMaintNamePlayer "Controllo di nomi dei giocatori..." 22 \
  {Controllo di nomi dei giocatori mediante il file di verifica di nomi}
menuText I ToolsMaintNameEvent "Controllo di nomi di Eventi..." 21 \
  {Controllo di nomi dei eventi mediante il file di verifica di eventi}
menuText I ToolsMaintNameSite "Controllo di nomi di siti..." 21 \
  {Controllo di nomi di siti mediante il file di verifica}
menuText I ToolsMaintNameRound "Controllo di nomi di turni..." 21 \
  {Controllo di nomi di turni mediante il file di verifica}
# ====== AI translated ======
menuText I ToolsMaintFixBase "Ripara database" 0 {Prova a riparare un database danneggiato}
# ====== AI translated ======
menuText I ToolsConnectHardware "Scacchiere elettroniche/hardware esterno" 24 {Collega hardware esterno}
# ====== AI translated ======
menuText I ToolsConnectHardwareConfigure "Configura" 0 {Configura l'hardware esterno e la connessione}
# ====== AI translated ======
menuText I ToolsConnectHardwareNovagCitrineConnect "Collega Novag Citrine" 8 {Collega Novag Citrine a Scid}
# ====== AI translated ======
menuText I ToolsConnectHardwareInputEngineConnect "Collega Input Engine" 8 {Collega Input Engine (es. scacchiera DGT) a Scid}
menuText I ToolsPInfo "Informazioni sul giocatore"  17 \
  {Apre/aggiorna la finestra di Informazione del giocatore}
menuText I ToolsPlayerReport "Report del giocatore " 3 \
  {Genera un Report del giocatore}
menuText I ToolsRating "Grafico del punteggio Elo" 24 \
  {Grafico storico del punteggio Elo dei giocatori della corrente partita}
menuText I ToolsScore "Grafico dei punti" 12 {Mostra la finestra del grafico dei punti}
menuText I ToolsExpCurrent "Esporta la partita attuale" 0 \
  {Scrive la partita attuale in un file di testo}
menuText I ToolsExpCurrentPGN "Esporta partita in un file PGN..." 15 \
  {Scrive la partita attuale in un file PGN}
menuText I ToolsExpCurrentHTML "Esporta partita in un file HTML..." 15 \
  {Scrive la partita attuale in un file HTML}
menuText I ToolsExpCurrentHTMLJS "Esporta partita in un file HTML con Javascript..." 15 {Scrive la partita attuale in un file HTML con Javascript}
menuText I ToolsExpCurrentLaTeX "Esporta partita in un file LaTeX..." 15 \
  {Scrive la partita attuale in un file LaTeX}
# ====== AI translated ======
menuText I ToolsExpFilter "Esporta tutte le partite filtrate" 8 {Scrivi tutte le partite filtrate in un file di testo}
menuText I ToolsExpFilterPGN "Esporta filtro in file PGN..." 17 \
  {Scrive tutte le partite filtrate in un file PGN}
menuText I ToolsExpFilterHTML "Esporta filtro in file HTML..." 17 \
  {Scrive tutte le partite filtrate in un file HTML}
menuText I ToolsExpFilterHTMLJS "Esporta filtro in file HTML con Javascript..." 17 {Scrive tutte le partite filtrate in un file HTML con Javascript}
menuText I ToolsExpFilterLaTeX "Esporta filtro in un file LaTeX..." 17 \
  {Scrive tutte le partite filtrate in un file LaTeX}
# ====== AI translated ======
menuText I ToolsExpFilterEPD "Esporta filtro in EPD/FEN" 18 {Scrivi tutte le partite filtrate in un file EPD}
# ====== AI translated ======
menuText I ToolsExpFilterGames "Esporta l'elenco partite come testo" 30 {Stampa un elenco partite formattato.}
menuText I ToolsImportOne "Importa una partita in formato PGN..." 0 \
  {Importa una partita da testo PGN}
menuText I ToolsImportFile "Importa il file di partite PGN..." 11 \
  {Importa le partite da un file PGN}
menuText I ToolsStartEngine1 "Avvia il motore 1" 0  {Avvia il primo motore per l'analisi della posizione}
menuText I ToolsStartEngine2 "Avvia il motore 2" 0  {Avvia il secondo motore per l'analisi della posizione}
menuText I ToolsScreenshot "Consiglio Screenshot" 0

# Play menue
menuText I Play "Gioca" 0

# --- Correspondence Chess
menuText I CorrespondenceChess "Gioco per corrispondenza" 0 {Funzioni per il gioco per corrispondenza tramite eMail e Xfcc}
menuText I CCConfigure "Configura..." 0 {Configurazione generale e degli strumenti esterni}
# ====== AI translated ======
menuText I CCConfigRelay "Osserva partite" 0 {Configura le partite da osservare}
menuText I CCOpenDB "Apri Database..." 0 {Apri il database di default per il gioco per corrispondenza}
menuText I CCRetrieve "Trova Partite" 0 {Trova le partite tramite l'aiuto esterno Xfcc}
menuText I CCInbox "Processa Posta in Arrivo" 0 {Processa tutti i file nella posta in arrivo di Scid}
menuText I CCSend "Spedisci Mossa" 0 {Spedisce la tua mossa tramite eMail o Xfcc}
menuText I CCResign "Abbandona" 0 {Abbandona la partita (non tramite eMail)}
menuText I CCClaimDraw "Richiedi Patta" 0 {Spedisce la mossa e richiede la patta (non tramite eMail)}
menuText I CCOfferDraw "Offri Patta" 0 {Spedisce la mossa e offre la patta (non tramite eMail)}
menuText I CCAcceptDraw "Accetta Patta" 0 {Accetta l'offerta di patta (non tramite eMail)}
menuText I CCNewMailGame "Nuova Partita con eMail..." 0 {Avvia una nuova partita tramite eMail}
menuText I CCMailMove "Mossa per eMail..." 0 {Spedisce la mossa all'avversariio tramite eMail}
# ====== AI translated ======
menuText I CCGamePage "Pagina della partita" 0 {Apri la partita nel browser}
# ====== AI translated ======
menuText I CCEditCopy "Copia elenco partite negli appunti" 0 {Copia le partite come elenco CSV negli appunti}

# Options menu:
menuText I Options "Opzioni" 0
menuText I OptionsBoard "Scacchiera" 0 {Opzioni di visualizzazione della scacchiera}
# ====== AI translated ======
menuText I OptionsColour "Colori" 0 {Colore predefinito dei campi di testo}
# ====== AI translated ======
menuText I OptionsBackColour "Sfondo" 0 {Colore di sfondo predefinito dei campi di testo}
# ====== AI translated ======
menuText I OptionsBackColourGlobal "Globale" 0 {Colore di sfondo globale}
# ====== AI translated ======
menuText I OptionsMainLineColour "Colore della linea principale" 13 {Frecce della linea principale}
# ====== AI translated ======
menuText I OptionsVarLineColour "Colore delle varianti" 13 {Frecce delle varianti}
# ====== AI translated ======
menuText I OptionsEngineLineColour "Colore del motore" 11 {Frecce del motore}
# ====== AI translated ======
menuText I OptionsArrows "Frecce" 0 {Opzioni delle frecce}
# ====== AI translated ======
menuText I OptionsArrowsWidth "Spessore" 0 {Spessore delle frecce sulla scacchiera}
# ====== AI translated ======
menuText I OptionsArrowsLength "Lunghezza" 0 {Lunghezza delle frecce sulla scacchiera}
# ====== AI translated ======
menuText I OptionsArrowsEngineColour "Frecce del motore" 11 {Opzioni delle frecce del motore}
# ====== AI translated ======
menuText I OptionsArrowsEngineFixed "Colore normale" 7 {Freccia migliore nel colore del motore, le altre in grigio}
# ====== AI translated ======
menuText I OptionsArrowsEngineRelative "Semaforo (relativo)" 10 {Colora le frecce in base alla perdita di valutazione rispetto alla variante migliore: verde, giallo, arancione, rosso}
# ====== AI translated ======
menuText I OptionsArrowsEngineAbsolute "Semaforo (assoluto)" 10 {Colora le frecce in base alla valutazione assoluta, come la barra colori MultiPV}
# ====== AI translated ======
menuText I OptionsArrowsEngineChange "Cambia colore..." 0 {Scegli il colore delle frecce del motore}
# ====== AI translated ======
menuText I OptionsArrowsEngineLabelsOff "Etichette: nessuna" 11 {Nessun numero sulle frecce del motore}
# ====== AI translated ======
menuText I OptionsArrowsEngineLabelsPV "Etichette: ordine" 11 {Mostra l'ordine MultiPV su ogni freccia}
# ====== AI translated ======
menuText I OptionsArrowsEngineLabelsDiff "Etichette: differenza" 11 {Mostra su ogni freccia la differenza di valutazione dalla variante migliore}
# ====== AI translated ======
menuText I OptionsArrowsEngineLabelsScore "Etichette: valutazione" 11 {Mostra su ogni freccia la valutazione del motore in decimi di pedone}
# ====== AI translated ======
menuText I OptionsArrowsEngineThick "Frecce più spesse per le varianti migliori" 11 {Disegna le varianti migliori con frecce più spesse}
# ====== TODO To be translated ======
# ====== AI translated ======
menuText I OptionsRowColour "Righe" 0 {Colore predefinito delle righe di albero/libro}
# ====== AI translated ======
menuText I OptionsHighlightColour "Evidenziazione" 0 {Colore predefinito di evidenziazione del testo}
# ====== AI translated ======
menuText I OptionsSwitcherColour "Selettore database" 0 {Colore predefinito del selettore database}
# ====== AI translated ======
menuText I OptionsProgressColour "Barra di avanzamento" 9 {Colore predefinito della barra di avanzamento}
# ====== AI translated ======
menuText I OptionsScoreColour "Colore del grafico di valutazione" 22
# ====== AI translated ======
menuText I OptionsScoreBarColour "Mossa attuale nel grafico" 6
menuText I OptionsNames "I nomi dei miei giocatori ..." 0 {Edita i nomi dei miei giocatori}
menuText I OptionsExport "Esportazione" 2 {Cambia le opzioni di importazione testo}
menuText I OptionsFonts "Fonts" 0 {Cambia fonts}
menuText I OptionsFontsRegular "Regolare" 0 {Cambia il font in 'regular'}
menuText I OptionsFontsMenu "Menu" 0 {Cambia il font dei menu}
menuText I OptionsFontsSmall "Piccolo" 0 {Cambia il font 'small'}
menuText I OptionsFontsFixed "Fisso" 0 {Cambia il font di larghezza fissa}
# ====== AI translated ======
menuText I OptionsEvalbar "Barra di valutazione" 9 {Opzioni della barra di valutazione}
menuText I OptionsGInfo "Informazioni sulla partita" 0 {Opzioni sulle informazioni della partita}
menuText I OptionsFics "FICS" 0
menuText I OptionsFicsAuto "Autopromozione Regina" 0
# ====== AI translated ======
menuText I OptionsFicsClk "Memorizza i tempi dell'orologio" 12
# ====== AI translated ======
menuText I OptionsFicsColour "Colore del testo" 11
# ====== AI translated ======
menuText I OptionsFicsSize {Dim. scacchiera} 0
# ====== AI translated ======
menuText I OptionsFicsButtons "Pulsanti utente" 9
# ====== AI translated ======
menuText I OptionsFicsCommands "Comandi iniziali" 8
# ====== AI translated ======
menuText I OptionsFicsNoRes "Nessun risultato" 0
# ====== AI translated ======
menuText I OptionsFicsNoReq "Nessuna richiesta" 8
# ====== AI translated ======
menuText I OptionsFicsPremove "Consenti premossa" 9
# ====== AI translated ======
menuText I OptionsEvalMain {Scacchiera} 0
# ====== AI translated ======
menuText I OptionsEvalBrowser "Visualizzatori di partite" 0
# ====== AI translated ======
menuText I OptionsEvalFics "Scacchiere FICS" 11
# ====== AI translated ======
menuText I OptionsEvalTime "Tempo di valutazione" 0 {Tempo per l'analisi rapida}
# ====== AI translated ======
menuText I OptionsEvalScale "Scala" 1 {Scala della barra di valutazione}
# ====== AI translated ======
menuText I OptionsEvalTicks "Mostra tacche" 7
# ====== AI translated ======
menuText I OptionsEvalLog "Valutazione logaritmica" 12
menuText I OptionsLanguage "Lingua" 0 {Sceglie una nuova lingua di menu}
menuText I OptionsMovesTranslatePieces "Traduci i pezzi" 0 {Traduce la prima lettera dei pezzi}
# ====== AI translated ======
menuText I OptionsMovesHighlightLastMove "Evidenzia l'ultima mossa" 12 {Evidenzia l'ultima mossa}
# ====== AI translated ======
menuText I OptionsMovesHighlightLastMoveDisplay "Mostra" 0 {Mostra l'evidenziazione dell'ultima mossa}
# ====== AI translated ======
menuText I OptionsMovesHighlightLastMoveWidth "Spessore" 0 {Spessore della linea}
# ====== AI translated ======
menuText I OptionsMovesHighlightLastMoveColor "Scegli colore" 7 {Colore della linea}
# ====== AI translated ======
menuText I OptionsMovesColorSelected "Colore della casa selezionata" 13 {Colore della mossa}
menuText I OptionsMoves "Mosse" 0 {Opzioni di immissione di mosse}
menuText I OptionsMovesAsk "Conferma prima di sostituire le mosse" 0 \
  {Chiede prima di sovrascrivere ogni mossa esistente}
menuText I OptionsMovesAnimate "Intervallo di tempo per le mosse animate" 1 \
  {Definisce l'intervallo di tempo per le mosse animate}
menuText I OptionsMovesDelay "Intervallo di tempo per il gioco automatico..." 1 \
  {Definisce l'intervallo di tempo per il gioco automatico}
menuText I OptionsMovesCoord "Immissione mossa per coordinate" 0 \
  {Accetta l'input di mossa mediante coordinate ("g1f3")}
# ====== AI translated ======
menuText I OptionsMovesSuggest "Mostra mosse suggerite" 13 {Attiva/disattiva il suggerimento delle mosse}
menuText I OptionsShowVarPopup "Mostra Finestra Varianti" 0 {Attiva/Disattiva la visualizzazione della finestra delle varianti}
menuText I OptionsMovesSpace "Aggiungi Spazi dopo Mossa" 0 {Agginuge spazi dopo il numero della mossa}
menuText I OptionsMovesKey "Completamento da tastiera" 0 \
  {Attiva/Disattiva l'autocompletamento di mosse da tastiera}
menuText I OptionsMovesShowVarArrows "Mostra Frecce x Varianti" 0 {Attiva/Disattiva le freccie indicanti le mosse delle varianti}
menuText I OptionsNumbers "Formato del numero" 13 {Seglie il formato del numero}
menuText I OptionsStartup "Apertura all'avvio" 3 {Sceglie le finestre da aprire all'avvio}
# ====== AI translated ======
menuText I OptionsTheme "Tema" 0 {Tema Ttk}
menuText I OptionsWindows "Finestre" 2 {Opzioni di finestra}
menuText I OptionsWindowsIconify "Minimizza automaticamente" 5 \
  {Minimizza tutte le finestre quando la finestra principale viene minimizzata}
menuText I OptionsWindowsRaise "Auto-aumenta" 0 \
  {Aumenta alcune finestre (per es. le barre di progresso) ogni volta che sono oscurate}
menuText I OptionsSounds "Sounds..." 2 {Configure move announcement sounds} ;# ***
# ====== AI translated ======
menuText I OptionsWindowsDock "Aggancia finestre" 0 {Aggancia le finestre (richiede riavvio)}
# ====== AI translated ======
menuText I OptionsWindowsSaveLayout "Salva disposizione" 0 {Salva la disposizione delle finestre}
# ====== AI translated ======
menuText I OptionsWindowsRestoreLayout "Ripristina disposizione" 0 {Ripristina la disposizione delle finestre}
# ====== AI translated ======
menuText I OptionsWindowsShowGameInfo "Mostra informazioni partita" 7 {Mostra le informazioni sulla partita}
# ====== AI translated ======
menuText I OptionsWindowsAutoLoadLayout "Carica automaticamente la prima disposizione" 7 {Carica la prima disposizione all'avvio}
# todo
menuText I OptionsWindowsAutoResize "Auto resize board" 0 {}
# ====== AI translated ======
menuText I OptionsWindowsFullScreen "Schermo intero" 8 {Attiva/disattiva lo schermo intero}
menuText I OptionsToolbar "Barra degli strumenti" 12 \
  {Mostra/nasconde la barra degli strumenti nella finestra principale}
menuText I OptionsECO "Carica il file ECO..." 15 {Carica il file di classificazione ECO}
menuText I OptionsSpell "Carica il file di controllo ortografico..." 28 \
  {Carica il file di controllo di Scid}
menuText I OptionsTable "Directory di Tablebase..." 13 \
  {Seglie un file tablebase; tutte le tablebases nella directory saranno utilizzate}
menuText I OptionsRecent "File utilizzati di recente..." 0 \
  {Cambia il numero di file recentemente utilizzati visualizzato nel menu file}
menuText I OptionsBooksDir "Directory del libro delle aperture..." 0 {Configura la directory per il libro delle aperture}
menuText I OptionsTacticsBasesDir "Directory dei Database..." 0 {Configura la directory per i database di allenamento}
menuText I OptionsInformant "Configura i valori informativi" 0
menuText I OptionsSave "Salva Opzioni" 0 \
  "Salva tutte le opzioni definibili nel file $::optionsFile"
# ====== AI translated ======
menuText I OptionsSaveBases "Salva database come predefiniti" 20
menuText I OptionsAutoSave "Salva Opzioni all'uscita" 0 \
  {Salva automaticamente tutte le opzioni quando si esce da Scid}

# Help menu:
menuText I Help "Aiuto" 0
menuText I HelpContents "Contents" 0 {Mostra la pagina "contents" dell'aiuto}
menuText I HelpIndex "Indice" 0 {Mostra la pagina dell'indice dell'aiuto}
menuText I HelpGuide "Guida Veloce" 0 {Mostra la pagina di aiuto per la guida veloce}
menuText I HelpHints "Suggerimenti" 0 {Mostra la pagina di aiuto dei suggerimenti}
menuText I HelpContact "Informazioni per contattare" 17 {Mostra la pagina dell'aiuto di informazione di contatto}
menuText I HelpTip "Suggerimento del giorno" 0 {Mostra utili suggerimenti riguardo Scid}
menuText I HelpStartup "Finestra di partenza" 0 {Mostra la finestra di partenza}
menuText I HelpAbout "Su Scid" 1 {Informazioni su Scid}

# partita info box popup menu:
menuText I GInfoHideNext "Nascondi la mossa successiva" 0
# ====== AI translated ======
menuText I GInfoShow "Tratto" 0
# ====== AI translated ======
menuText I GInfoCoords "Coordinate sì/no" 0
menuText I GInfoMaterial "Mostra i valori del materiale" 0
menuText I GInfoFEN "Mostra FEN" 5
menuText I GInfoMarks "Mostra caselle e frecce colorate" 5
menuText I GInfoWrap "A capo automatico" 0
menuText I GInfoFullComment "Mostra commenti completi" 10
menuText I GInfoPhotos "Visualizza foto" 5
menuText I GInfoTBNothing "Tablebases: nulla" 12
menuText I GInfoTBResult "Tablebases: solo risultato" 12
menuText I GInfoTBAll "Tablebases: risultato e mosse migliori" 19
menuText I GInfoDelete "Recupera/Cancella questa partita" 9
menuText I GInfoMark "Smarca/Marca questa partita" 7
# ====== AI translated ======
menuText I GInfoMenuBar "Barra dei menu" 10
# ====== AI translated ======
menuText I GInfoToolBar "Barra degli strumenti" 12
# ====== AI translated ======
menuText I GInfoButtonBar "Barra dei pulsanti" 10
# ====== AI translated ======
menuText I GInfoStatusBar "Barra di stato" 9
# ====== AI translated ======
menuText I GInfoEvalBar "Barra di valutazione" 9
# ====== AI translated ======
translate I FlipBoard {Ruota la scacchiera}
# ====== AI translated ======
translate I RaiseWindows {Porta le finestre in primo piano}
# ====== AI translated ======
translate I AutoPlay {Riproduzione automatica}
# ====== AI translated ======
translate I TrialMode {Modalità prova}
# ====== AI translated ======
translate I KeepOpen {Tieni aperto dopo l'avvio}
# ====== AI translated ======
translate I BigIcons {Icone grandi}

# General buttons:
# ====== AI translated ======
translate I Apply {Applica}
translate I Back {Indietro}
translate I Browse {Browse}
translate I Cancel {Cancella}
translate I Continue {Continua}
translate I Clear {Annulla}
translate I Close {Chiudi}
translate I Contents {Contents}
translate I Defaults {Defaults}
translate I Delete {Annulla}
translate I Graph {Grafico}
translate I Help {Aiuto}
translate I Import {Importa}
translate I Index {Indice}
translate I LoadGame {Carica partita}
translate I BrowseGame {Visualizza partita}
translate I MergeGame {Fondi partita}
translate I MergeGames {Unisci partite}
translate I Preview {Anteprima}
translate I Revert {Rovescia}
translate I Save {Salva}
# ====== AI translated ======
translate I DontSave {Non salvare}
translate I Search {Cerca}
translate I Stop {Stop}
translate I Store {Memorizza}
translate I Update {Aggiorna}
translate I ChangeOrient {Modifica l'orientamento della finestra}
translate I ShowIcons {Show Icons} ;# ***
# ====== AI translated ======
translate I ConfirmCopy {Conferma copia}
translate I None {Nessuno}
translate I First {Prima}
translate I Current {Attuale}
translate I Last {Ultima}
# ====== AI translated ======
translate I Font {Carattere}
# ====== AI translated ======
translate I Change {Cambia}
# ====== AI translated ======
translate I Random {Casuale}

# General messages:
translate I game {partita}
translate I games {Partite}
translate I move {mossa}
translate I moves {mosse}
translate I all {tutto}
translate I Yes {Si'}
translate I No {No}
translate I Both {Entrambi}
translate I King {Re}
translate I Queen {Donna}
translate I Rook {Torre}
translate I Bishop {Alfiere}
translate I Knight {Cavallo}
translate I Pawn {Pedone}
translate I White {Bianco}
translate I Black {Nero}
translate I Player {Giocatori}
translate I Rating {Punteggio}
translate I RatingDiff {Differenza punteggio (Bianco - Nero)}
translate I AverageRating {Punteggio medio}
translate I Event {Evento}
translate I Site {Sito}
translate I Country {Paese}
translate I IgnoreColors {Ignora i colori}
# ====== AI translated ======
translate I MatchEnd {Solo posizione finale}
translate I Date {Data}
translate I EventDate {Evento data}
translate I Decade {Decennio}
translate I Year {Anno}
translate I Month {Mese}
translate I Months {Gennaio Febbraio Marzo Aprile Maggio Giugno Luglio Agosto Settembre Ottobre Novembre Dicembre}
translate I Days {Dom Lun Mar Mer Gio Ven Sab}
translate I YearToToday {Anno ad oggi}
translate I Result {Risultato}
translate I Round {Turno}
translate I Length {Lunghezza}
translate I ECOCode {codice ECO}
translate I ECO {ECO}
translate I Deleted {Cancellato}
translate I SearchResults {Risultati della ricerca}
translate I OpeningTheDatabase {Database di aperture}
translate I Database {Database}
translate I Filter {Filtro}
# ====== AI translated ======
translate I Reset {Ripristina}
translate I IgnoreCase {Ignora Maiuscole}
translate I noGames {no partite}
translate I allGames {tutte le partite}
translate I empty {vuoto}
translate I clipbase {clipbase}
translate I score {score}
translate I Start {Posizione}
translate I StartPos {Posizione iniziale}
translate I Total {Totale}
translate I readonly {sola-lettura}
# ====== AI translated ======
translate I altered {modificata}
# ====== AI translated ======
translate I tagsDescript {Tag extra (es.: Annotator "Anand")}
# ====== AI translated ======
translate I prevTags {Usa i precedenti}
# ====== AI translated ======
translate I value {Valore}

# Standard error messages:
translate I ErrNotOpen {Questo database non � aperto.}
translate I ErrReadOnly {Questo database � a sola lettura; non puo' essere modificato.}
translate I ErrSearchInterrupted {Ricerca interrotta; il risultato e' incompleto.}

# Game information:
translate I twin {doppio}
translate I deleted {cancellato}
translate I comment {commento}
translate I hidden {nascosto}
translate I LastMove {Ultima mossa}
translate I NextMove {Mossa Successiva}
translate I GameStart {Inizio di partita}
translate I LineStart {Inizio di variante}
translate I GameEnd {Fine della partita}
translate I LineEnd {Fine della variante}

# Player information:
translate I PInfoAll {tutte le partite}
translate I PInfoFilter {le partite nel filtro}
translate I PInfoAgainst {Risultati contro}
translate I PInfoMostWhite {Le piu' frequenti aperture con il Bianco}
translate I PInfoMostBlack {Le piu' frequenti aperture con il Nero}
translate I PInfoRating {Variazioni dell'Elo}
translate I PInfoBio {Biografia}
translate I PInfoEditRatings {Edita i Ratings}
# ====== AI translated ======
translate I PinfoEditName {Modifica nome}
# ====== AI translated ======
translate I PinfoLookupName {Cerca nome}

# Tablebase information:
translate I Draw {Patta}
translate I stalemate {stallo}
# ====== AI translated ======
translate I checkmate {scacco matto}
translate I withAllMoves {con tutte le mosse}
translate I withAllButOneMove {con tutte le mosse tranne una}
translate I with {con}
translate I only {solo}
translate I lose {persa}
translate I loses {perse}
translate I allOthersLose {tutte le altre perse}
translate I matesIn {matto in}
translate I longest {la piu' lunga}
translate I WinningMoves {Mosse vincenti}
translate I DrawingMoves {Mosse pattanti}
translate I LosingMoves {Mosse perdenti}
translate I UnknownMoves {Mosse senza risultato}

# Tip of the day:
translate I Tip {Suggerimento}
translate I TipAtStartup {Suggerimento all'avvio}

# Tree window menus:
menuText I TreeFile "File" 0
menuText I TreeFileFillWithBase "Riempi Cache con Database" 0 {Riempie la cache con tutte le partite nel database attuale}
menuText I TreeFileFillWithGame "Riempi Cache con Partita" 0 {Riempie la cache con la partita corrente del database attuale}
menuText I TreeFileCacheInfo "Informazioni Cache" 0 {Ottiene informazioni sull'uso della cache}
menuText I TreeFileSave "Salva il file di cache" 0 \
  {Salva il file (.stc) della cache dell'albero}
menuText I TreeFileFill "Riempie il file di cache" 0 \
  {Riempie il file di cache con le piu' frequenti posizioni di apertura}
menuText I TreeFileBest "Lista delle migliori partite" 0 {Mostra l'albero delle migliori partite}
menuText I TreeFileGraph "Finestra di grafico" 0 \
  {Mostra il grafico per la corrente variante dell'albero}
menuText I TreeFileCopy "Copia il testo dell'albero nella clipboard" 1 \
  {Copia le statistiche dell'albero nella clipboard}
menuText I TreeFileClose "Chiudi la finestra dell'albero" 0 \
  {Chiudi la finestra dell'albero}
# ====== AI translated ======
menuText I TreeMask "Maschera" 0
# ====== AI translated ======
menuText I TreeMaskNew "Nuova" 0 {Nuova maschera}
# ====== AI translated ======
menuText I TreeMaskOpen "Apri" 0 {Apri maschera}
# ====== AI translated ======
menuText I TreeMaskOpenRecent "Apri recenti" 5 {Apri una maschera recente}
# ====== AI translated ======
menuText I TreeMaskSave "Salva" 0 {Salva maschera}
# ====== AI translated ======
menuText I TreeMaskClose "Chiudi" 0 {Chiudi maschera}
# ====== AI translated ======
menuText I TreeMaskFillWithLine "Riempi con la linea" 0 {Riempi la maschera con tutte le mosse precedenti}
# ====== AI translated ======
menuText I TreeMaskFillWithGame "Riempi con la partita" 14 {Riempi la maschera con la partita}
# ====== AI translated ======
menuText I TreeMaskFillWithBase "Riempi con il filtro" 14 {Riempi la maschera con tutte le partite del filtro}
# ====== AI translated ======
menuText I TreeMaskInfo "Info" 0 {Mostra le statistiche della maschera attuale}
# ====== AI translated ======
menuText I TreeMaskDisplay "Mostra maschera" 7 {Mostra i dati della maschera come albero}
# ====== AI translated ======
menuText I TreeMaskSearch "Cerca nella maschera" 0 {Cerca nella maschera attuale}
menuText I TreeSort "Ordina" 0
menuText I TreeSortAlpha "Alfabetico" 0
menuText I TreeSortECO "codice ECO" 0
menuText I TreeSortFreq "Frequenza" 0
menuText I TreeSortScore "Punti" 0
menuText I TreeOpt "Opzioni" 0
menuText I TreeOptSlowmode "Modalità lenta" 0 {Modalità lenta per l'aggiornamento (più precisa)}
menuText I TreeOptFastmode "Modalità veloce" 0 {Modalità veloce per l'aggiornamento (nessuna trasposizione di mosse)}
menuText I TreeOptFastAndSlowmode "Modalità lenta e veloce" 0 {Modalità lenta e veloce per l'aggiornamento}
# ====== AI translated ======
menuText I TreeOptMultiCore "Usa più core" 8 {Calcola l'albero su più core della CPU}
# ====== AI translated ======
menuText I TreeOptStartStop "Aggiornamento automatico" 0 {Attiva/disattiva l'aggiornamento automatico della finestra albero}
menuText I TreeOptLock "Blocca" 0 {Blocca/sblocca l'albero al database corrente}
menuText I TreeOptTraining "Training" 0 {Attiva/disattiva la modalita' di esercizio dell'albero}
# ====== AI translated ======
menuText I TreeOptShort "Vista breve" 6 {Non mostrare l'Elo}
menuText I TreeOptAutosave "File di cache per Auto-salvare" 0 \
  {Salva automaticamente il file di cache quando si chiude la finestra dell'albero}
# ====== AI translated ======
menuText I TreeOptAutomask "Carica maschera automaticamente" 16 {Carica l'ultima maschera con un albero aperto.}
menuText I TreeOptCacheSize "Dimensione Cache" 0 {Seleziona la dimensione della cache}
# ====== AI translated ======
menuText I TreeOptShowBar "Mostra barra di avanzamento" 16 {Mostra la barra di avanzamento dell'albero.}
# ====== AI translated ======
menuText I TreeOptShowFrame "Mostra barra dei pulsanti" 17 {Mostra la barra dei pulsanti dell'albero.}
# ====== AI translated ======
menuText I TreeOptSmallFont "Usa carattere personale" 14 {Usa font_Small per l'elenco partite.}
# ====== AI translated ======
menuText I TreeOptSortBest "Ordina le migliori partite" 0 {Ordina le migliori partite per Elo.}
menuText I TreeHelp "Aiuto" 0
menuText I TreeHelpTree "Aiuto per l'albero" 0
menuText I TreeHelpIndex "Indice di aiuto" 0


translate I Training {Esercizio}
translate I LockTree {Blocca}
translate I TreeLocked {Bloccato}
translate I TreeBest {Migliore}
translate I TreeBestGames {Migliori partite}
# ====== AI translated ======
translate I TreeAdjust {Adatta filtro}
# Note: the next message is the tree window title row. After editing it,
# check the tree window to make sure it lines up with the actual columns.
translate I TreeTitleRow {    Mossa     Frequenza    Punt. Patta AvElo Perf AvAnno ECO}
translate I TreeTitleRowShort {    Mossa     Frequenza    Punt. Patta}
translate I TreeTotal: {TOTALE:}
# ====== AI translated ======
translate I DoYouWantToSaveFirst {Vuoi salvare prima}
# ====== AI translated ======
translate I AddToMask {Aggiungi alla maschera}
# ====== AI translated ======
translate I RemoveFromMask {Rimuovi dalla maschera}
# TODO
translate I AddThisMoveToMask {Add Move to Mask}
# ====== AI translated ======
translate I SearchMask {Cerca nella maschera}
# ====== AI translated ======
translate I DisplayMask {Maschera}
# ====== AI translated ======
translate I MaskShowMarkers {Mostra marcatori}
# ====== AI translated ======
translate I MaskShowToolTips {Mostra suggerimenti}
# ====== AI translated ======
translate I Nag {Codice NAG}
# ====== AI translated ======
translate I Marker {Marcatore}
# ====== AI translated ======
translate I Include {Includi}
# ====== AI translated ======
translate I Exclude {Escludi}
# ====== AI translated ======
translate I MainLine {Linea principale}
# ====== AI translated ======
translate I Bookmark {Segnalibro}
# ====== AI translated ======
translate I NewLine {Nuova linea}
# ====== AI translated ======
translate I ToBeVerified {Da verificare}
# ====== AI translated ======
translate I ToTrain {Da allenare}
# ====== AI translated ======
translate I Dubious {Dubbia}
# ====== AI translated ======
translate I ToRemove {Da rimuovere}
# ====== AI translated ======
translate I NoMarker {Nessun marcatore}
# ====== AI translated ======
translate I ColorMarker {Colore}
# ====== AI translated ======
translate I WhiteMark {Bianco}
# ====== AI translated ======
translate I GreenMark {Verde}
# ====== AI translated ======
translate I YellowMark {Giallo}
# ====== AI translated ======
translate I BlueMark {Blu}
# ====== AI translated ======
translate I RedMark {Rosso}
# ====== AI translated ======
translate I CommentMove {Commenta la mossa}
# ====== AI translated ======
translate I CommentPosition {Commenta la posizione}
# ====== AI translated ======
translate I AddMoveToMaskFirst {Aggiungi prima la mossa alla maschera}
# ====== AI translated ======
translate I OpenAMaskFileFirst {Apri prima un file maschera}
# ====== AI translated ======
translate I positions {posizioni}
# ====== AI translated ======
translate I Moves {Mosse}

# Finder window:
menuText I FinderFile "File" 0
menuText I FinderFileSubdirs "Cerca nelle sottodirectory" 0
menuText I FinderFileClose "Chiudi File Finder" 0
menuText I FinderSort "Ordina" 0
menuText I FinderSortType "Tipo" 0
menuText I FinderSortSize "Dimensione" 0
menuText I FinderSortMod "Modifica" 0
menuText I FinderSortName "Nome" 0
menuText I FinderSortPath "Percorso" 0
menuText I FinderTypes "Tipi" 0
menuText I FinderTypesScid "Database Scid" 0
menuText I FinderTypesOld "Vecchio formato database Scid" 0
menuText I FinderTypesPGN "File PGN" 0
menuText I FinderTypesEPD "EPD (book) files" 0
menuText I FinderHelp "Aiuto" 0
menuText I FinderHelpFinder "Aiuto su File Finder" 0
menuText I FinderHelpIndex "Indice di aiuto" 0
translate I FileFinder {Trova File}
translate I FinderDir {Trova Directory}
translate I FinderDirs {Trova Directories}
translate I FinderFiles {Trova Files}
translate I FinderUpDir {Su}
# ====== AI translated ======
translate I FinderCtxOpen {Apri}
# ====== AI translated ======
translate I FinderCtxBackup {Copia di sicurezza}
# ====== AI translated ======
translate I FinderCtxCopy {Copia}
# ====== AI translated ======
translate I FinderCtxMove {Sposta}
# ====== AI translated ======
translate I FinderCtxDelete {Elimina}
# ====== AI translated ======
translate I FinderCtxRename {Rinomina}
# ====== AI translated ======
translate I FinderDirOpen {Apri cartella}

# Player finder:
menuText I PListFile "File" 0
menuText I PListFileUpdate "Aggiorna" 0
menuText I PListFileClose "Chiudi Player Finder" 0
menuText I PListSort "Ordina" 0
menuText I PListSortName "Nome" 0
menuText I PListSortElo "Elo" 0
menuText I PListSortGames "Partite" 0
menuText I PListSortOldest "Pi� vecchie" 0
menuText I PListSortNewest "Pi� recenti" 0
# ====== AI translated ======
menuText I PListSortCountry "Paese" 0

# Tournament finder:
menuText I TmtFile "File" 0
menuText I TmtFileUpdate "Aggiorna" 0
menuText I TmtFileClose "Chiudi Tournament Finder" 0
menuText I TmtSort "Ordina" 0
menuText I TmtSortDate "Data" 0
menuText I TmtSortPlayers "Giocatori" 0
menuText I TmtSortGames "Partite" 0
menuText I TmtSortElo "Elo" 0
menuText I TmtSortSite "Siti" 0
menuText I TmtSortEvent "Eventi" 1
menuText I TmtSortWinner "Vincitore" 0
translate I TmtLimit "Limite della lista"
translate I TmtMeanElo "Media Elo piu' bassa"
translate I TmtNone "Non e' stato trovato nessun torneo."

# Graph windows:
menuText I GraphFile "File" 0
menuText I GraphFileColor "Salva come Color Postscript..." 8
menuText I GraphFileGrey "Salva come Greyscale Postscript..." 8
# ====== AI translated ======
menuText I GraphFilePreview "Aggiungi le valutazioni dell'anteprima alla partita" 0
menuText I GraphFileClose "Chiudi la finestra" 6
menuText I GraphOptions "Opzioni" 0
menuText I GraphOptionsWhite "Bianco" 0
menuText I GraphOptionsBlack "Nero" 0
# ====== AI translated ======
menuText I GraphOptionsDots "Mostra punti" 7
# ====== AI translated ======
menuText I GraphOptionsSpelling "Elo dal file di ortografia" 0
# ====== AI translated ======
menuText I GraphOptionsBar "Evidenzia la mossa attuale" 0
# ====== AI translated ======
menuText I GraphOptionsLine "Valuta la mossa attuale" 0
menuText I GraphOptionsBoth "Entrambi" 1
menuText I GraphOptionsPInfo "Info sul giocatore" 0
translate I GraphFilterTitle "Filter Graph: frequenza ogni 1000 partite"
translate I GraphAbsFilterTitle "Filter Graph: frequenza delle partite"
translate I ConfigureFilter {Configura l'asse delle X per Anno, Rating e Mosse}
translate I FilterEstimate "Stima"
translate I TitleFilterGraph "Scid: Filter Graph"

# Analysis window:
translate I AddVariation {Aggiungi variante}
translate I AddAllVariations {Aggiungi tutte le varianti}
translate I AddMove {Aggiunge una mossa}
translate I Annotate {Annota}
translate I ShowAnalysisBoard {Mostra la finestra dell'analisi}
translate I ShowInfo {Mostra le informazioni del motore}
translate I FinishGame {Termina la partita}
translate I StopEngine {Ferma il motore}
translate I StartEngine {Avvia il motore}
# ====== AI translated ======
translate I ExcludeMove {Escludi mossa}
# ====== AI translated ======
translate I LockEngine {Blocca il motore sulla posizione attuale}
translate I AnalysisCommand {Comando di analisi}
translate I PreviousChoices {Scelta precedente}
translate I AnnotateTime {Imposta il tempo tra le mosse in secondi}
translate I AnnotateWhich {Aggiungi varianti}
translate I AnnotateAll {Per mosse di entrambi i colori}
translate I AnnotateAllMoves {Tutte le mosse}
translate I AnnotateWhite {Per solo le mosse del Bianco}
translate I AnnotateBlack {Per solo le mosse del Nero}
translate I AnnotateNotBest {Quando la mossa della partita non e' la migliore}
translate I AnnotateBlundersOnly {Quando la mossa è chiaramente un errore}
# ====== AI translated ======
translate I BlundersNotBest {Errori gravi/non la migliore}
translate I AnnotateTitle {Configurare Annotazione}
# ====== AI translated ======
translate I AnnotateMissedMates {Matti mancati/più brevi}
# ====== AI translated ======
translate I AnnotateEnd {Alla fine della partita}
translate I BlundersThreshold {Limite}
# ====== AI translated ======
translate I ScoreFormat {Formato valutazione}
# ====== AI translated ======
translate I CutOff {Taglia}
translate I LowPriority {Imposta la priorità della CPU a bassa}
# ====== AI translated ======
translate I LogEngines {Dim. log}
# ====== AI translated ======
translate I LogName {Aggiungi nome}
# ====== AI translated ======
translate I MaxPly {Max semim.}
translate I ClickHereToSeeMoves {Clicca qui per vedere le mosse}
translate I ConfigureInformant {Configura i valori informativi}
translate I Informant!? {Mossa interessante}
translate I Informant? {Mossa debole}
translate I Informant?? {Errore grave}
translate I Informant?! {Mossa dubbia}
translate I Informant+= {Il bianco ha un leggero vantaggio}
translate I Informant+/- {Il bianco ha un moderato vantaggio}
translate I Informant+- {Il bianco ha un vantaggio decisivo}
translate I Informant++- {La partita è considerata vinta}
translate I Book {Libro}
# ====== AI translated ======
translate I OtherBook {Altre mosse}
# ====== AI translated ======
translate I Alphabetical {Alfabetico}
# ====== AI translated ======
translate I TwoBooks {Due libri}

# Analysis Engine open dialog:
translate I EngineList {Lista dei motori di analisi}
# ====== AI translated ======
translate I EngineKey {Tasto}
# ====== AI translated ======
translate I EngineType {Tipo}
translate I EngineName {Nome}
translate I EngineCmd {Comando}
translate I EngineArgs {Parametri}
translate I EngineDir {Directory}
translate I EngineElo {Elo}
translate I EngineTime {Data}
translate I EngineNew {Nuovo}
translate I EngineEdit {Modifica}
translate I EngineRequired {I campi in grassetto sono obbligatori; gli altri sono opzionali}

# Stats window menus:
menuText I StatsFile "File" 0
menuText I StatsFilePrint "Stampa in file..." 0
menuText I StatsFileClose "Chiudi la finestra" 0
menuText I StatsOpt "Opzioni" 0

# PGN window menus:
menuText I PgnFile "File" 0
menuText I PgnFileCopy "Copia la partita verso la Clipboard" 0
menuText I PgnFilePrint "Stampa in file..." 0
menuText I PgnFileClose "Chiudi la finestra PGN" 0
menuText I PgnOpt "Visualizza" 0
menuText I PgnOptColor "Visualizza il Colore" 0
menuText I PgnOptShort "Intestazione compatta (3-righe)" 0
menuText I PgnOptSymbols "Annotazioni simboliche" 0
menuText I PgnOptIndentC "Indenta i commenti" 0
menuText I PgnOptIndentV "Indenta le varianti" 1
menuText I PgnOptColumn "Stile della colonna (una mossa per riga)" 0
menuText I PgnOptSpace "Spazio dopo i numeri delle mosse" 0
menuText I PgnOptStripMarks "Elimina i codici colorati delle caselle/frecce" 0
menuText I PgnOptCenter "Mossa corrente al centro" 0
menuText I PgnOptChess "Scacchi pezzi" 0
menuText I PgnOptScrollbar "Barra di scorrimento" 0
menuText I PgnOptBoldMainLine "Usa il grassetto per le mosse della linea principale" 4
menuText I PgnColor "Colori" 0
menuText I PgnColorHeader "Intestazione..." 0
menuText I PgnColorAnno "Annotazioni..." 0
menuText I PgnColorComments "Commenti..." 0
menuText I PgnColorVars "Varianti..." 0
menuText I PgnColorBackground "Sfondo..." 0
menuText I PgnColorMain "Linea principale..." 0
menuText I PgnColorCurrent "Sfondo per la mossa attuale..." 1
menuText I PgnColorNextMove "Sfondo per la mossa successiva..." 0
menuText I PgnHelp "Aiuto" 0
menuText I PgnHelpPgn "Aiuto PGN" 0
menuText I PgnHelpIndex "Indice" 0
translate I PgnWindowTitle {Notazione - partita %u}

# Crosstable window menus:
menuText I CrosstabFile "File" 0
menuText I CrosstabFileText "Stampa in un file di Testo..." 21
menuText I CrosstabFileHtml "Stampa in un file HTML..." 18
menuText I CrosstabFileLaTeX "Stampa in un file LaTeX..." 18
menuText I CrosstabFileClose "Chiudi la finestra della tabella" 0
menuText I CrosstabEdit "Edita" 0
menuText I CrosstabEditEvent "Evento" 0
menuText I CrosstabEditSite "Sito" 0
menuText I CrosstabEditDate "Data" 0
menuText I CrosstabOpt "Visualizza" 0
menuText I CrosstabOptColorPlain "Testo normale" 0
menuText I CrosstabOptColorHyper "Ipertesto" 0
# ====== AI translated ======
menuText I CrosstabOptTieWin "Spareggio per vittorie" 14
# ====== AI translated ======
menuText I CrosstabOptTieHead "Spareggio per scontro diretto" 14
# todo
menuText I CrosstabOptThreeWin "3 Points for Win" 1
menuText I CrosstabOptAges "Eta' in anni" 8
menuText I CrosstabOptNats "Nazionalita'" 0
# todo
menuText I CrosstabOptTallies "Win/Loss/Draw" 0
menuText I CrosstabOptRatings "Punteggi" 0
menuText I CrosstabOptTitles "Titoli" 0
menuText I CrosstabOptBreaks "Punteggi al Tie-break" 4
menuText I CrosstabOptDeleted "Inserisce le partite cancellate" 8
menuText I CrosstabOptColors "Colori (solo girone Svizzero)" 0
# ====== AI translated ======
menuText I CrosstabOptColorRows "Righe colorate" 6
# ====== AI translated ======
menuText I CrosstabOptRowsColor "Colore delle righe" 13 {Colore predefinito delle righe della tabella incrociata}
menuText I CrosstabOptColumnNumbers "A colonne (Solo la tabella dei tornei all'italiana)" 3
menuText I CrosstabOptGroup "Punti del gruppo" 0
menuText I CrosstabSort "Ordina" 0
menuText I CrosstabSortName "Nome" 0
menuText I CrosstabSortRating "Punteggio" 0
menuText I CrosstabSortScore "Punti" 0
menuText I CrosstabSortCountry "Paese" 0
# todo
menuText I CrosstabType "Format" 0
menuText I CrosstabTypeAll "Girone all'italiana" 0
menuText I CrosstabTypeSwiss "Girone Svizzero" 0
menuText I CrosstabTypeKnockout "Knockout" 0
menuText I CrosstabTypeAuto "Auto" 0
menuText I CrosstabHelp "Aiuto" 0
menuText I CrosstabHelpCross "Aiuto tabella" 0
menuText I CrosstabHelpIndex "Indice di aiuto" 0
translate I SetFilter {Imposta filtro}
translate I AddToFilter {Aggiungi al filtro}
translate I Swiss {Svizzero}
translate I Category {Categoria}

# Opening report window menus:
menuText I OprepFile "File" 0
menuText I OprepFileText "Stampa in un file di testo..." 21
menuText I OprepFileHtml "Stampa in un file HTML..." 18
menuText I OprepFileLaTeX "Stampa in un file LaTeX..." 18
menuText I OprepFileOptions "Opzioni..." 0
menuText I OprepFileClose "Chiude la finestra del rapporto" 0
menuText I OprepFavorites "Preferiti" 1
menuText I OprepFavoritesAdd "Aggiungi Report..." 0
menuText I OprepFavoritesEdit "Edita i Report preferiti..." 0
menuText I OprepFavoritesGenerate "Genera Reports..." 0

menuText I OprepHelp "Aiuto" 0
menuText I OprepHelpReport "Aiuto sul rapporto di apertura" 0
menuText I OprepHelpIndex "Indice di Aiuto" 0
menuText I EnableWheelmouse {Attiva rotellina del mouse } 0

# Header search:
translate I HeaderSearch {Ricerca per Intestazione}
translate I EndSideToMove {Side to move at end of game} ;# ***
translate I GamesWithNoECO {Partite senza ECO?}
translate I GameLength {Lunghezza della partita}
translate I FindGamesWith {Cerca partite con}
translate I StdStart {Inizio standard}
translate I Promotions {Promozioni}
# ====== AI translated ======
translate I UnderPromo {Sottoprom.}
translate I Comments {Commenti}
translate I Variations {Varianti}
translate I Annotations {Annotazioni}
translate I DeleteFlag {Cancellato}
translate I WhiteOpFlag {Apertura del Bianco}
translate I BlackOpFlag {Apertura del Nero}
translate I MiddlegameFlag {Mediogioco}
translate I EndgameFlag {Finale}
translate I NoveltyFlag {Novita'}
translate I PawnFlag {Struttura pedonale}
translate I TacticsFlag {Tatticismi}
translate I QsideFlag {Gioco su lato di Donna}
translate I KsideFlag {Gioco su lato di Re}
translate I BrilliancyFlag {Brillantezza}
translate I BlunderFlag {Svista}
translate I UserFlag {User}
translate I PgnContains {PGN contiene testo}
# ====== AI translated ======
translate I PreComment {Commento iniziale}
# ====== AI translated ======
translate I PostComment {Commento finale}

# Game list window:
translate I GlistNumber {Numero}
translate I GlistWhite {Bianco}
translate I GlistBlack {Nero}
translate I GlistWElo {B-Elo}
translate I GlistBElo {N-Elo}
translate I GlistEvent {Evento}
translate I GlistSite {Sito}
translate I GlistRound {Turno}
translate I GlistDate {Data}
translate I GlistYear {Anno}
translate I GlistEventDate {Evento-Data}
translate I GlistResult {Risultato}
translate I GlistLength {Lunghezza}
translate I GlistCountry {Paese}
translate I GlistECO {ECO}
translate I GlistOpening {Mosse}
translate I GlistEndMaterial {Materiale a fine partita}
translate I GlistDeleted {Cancellato}
translate I GlistFlags {Identificatore}
translate I GlistVariations {Varianti}
translate I GlistComments {Commenti}
translate I GlistAnnos {Annotazioni}
translate I GlistStart {Inizio}
translate I GlistGameNumber {numero di Partita}
translate I GlistFindText {Cerca testo}
translate I GlistMoveField {Mossa}
translate I GlistEditField {Configura}
translate I GlistAddField {Aggiungi}
translate I GlistDeleteField {Elimina}
translate I GlistColor {Colore}
# ====== AI translated ======
translate I GlistSort {Ordina database}
translate I GlistRemoveThisGameFromFilter  {Rimuovi}
translate I GlistRemoveGameAndAboveFromFilter  {Rimuovi la partita (e le precedenti)}
translate I GlistRemoveGameAndBelowFromFilter  {Rimuovi la partita (e le seguenti)}
translate I GlistDeleteGame {Elimina/Recupera questa partita}
translate I GlistDeleteAllGames {Elimina tutte le partite nel filtro}
translate I GlistUndeleteAllGames {Recupera tutte le partite nel filtro}
# ====== AI translated ======
translate I GlistAlignL {Allinea a sinistra}
# ====== AI translated ======
translate I GlistAlignR {Allinea a destra}
# ====== AI translated ======
translate I GlistAlignC {Centra}
# ====== AI translated ======
translate I GlistMoveFieldUp {Sposta su}
# ====== AI translated ======
translate I GlistMoveFieldDown {Sposta giù}
# ====== AI translated ======
translate I GlistMoveFieldFirst {Sposta all'inizio}
# ====== AI translated ======
translate I GlistMoveFieldLast {Sposta alla fine}
# ====== AI translated ======
translate I GlistMoveFieldN {Sposta alla posizione N}

# Maintenance window:
translate I DatabaseName {Nome del Database:}
translate I TypeIcon {Icona tipo}
translate I NumOfGames {Partite:}
translate I NumDeletedGames {partite cancellate:}
translate I NumFilterGames {Partite nel filtro:}
translate I YearRange {Intervallo di anni:}
translate I RatingRange {Intervallo di Punteggio:}
translate I Description {Descrizione}
translate I Flag {Identificatore}
# ====== AI translated ======
translate I CustomFlags {Flag personalizzati}
translate I DeleteCurrent {Cancella la partita attuale}
translate I DeleteFilter {Cancella le partite del filtro}
translate I DeleteAll {Cancella tutte le partite}
translate I UndeleteCurrent {Recupera la partita attuale}
translate I UndeleteFilter {Recupera il filtro di partite}
translate I UndeleteAll {Recupera tutte le partite}
translate I DeleteTwins {Cancella le partite doppie}
translate I MarkCurrent {Marca la partita attuale}
translate I MarkFilter {Marca partite del filtro}
translate I MarkAll {Marca tutte le partite}
translate I UnmarkCurrent {Smarca la partita attuale}
translate I UnmarkFilter {Smarca le partite del filtro}
translate I UnmarkAll {Smarca tutte le partite}
translate I Spellchecking {Controllo nome}
# ====== AI translated ======
translate I MakeCorrections {Correggi}
# ====== AI translated ======
translate I Ambiguous {Ambigui}
# ====== AI translated ======
translate I Surnames {Cognomi}
translate I Players {Giocatori}
translate I Events {Eventi}
translate I Sites {Siti}
translate I Rounds {Turni}
translate I DatabaseOps {Operazioni sul Database}
translate I ReclassifyGames {Partite classificate ECO}
translate I CompactDatabase {Compatta database}
translate I SortDatabase {Ordina database}
translate I AddEloRatings {Aggiungi punteggio Elo}
translate I AutoloadGame {Numero della partita che si caricher� automaticamente}
# ====== AI translated ======
translate I StripTags {Tag extra}
translate I StripTag {Toglie i tag}
# ====== AI translated ======
translate I AddTag {Aggiungi tag}
# ====== AI translated ======
translate I CheckGames {Controlla partite}
translate I Cleaner {Manutentore Globale}
translate I CleanerHelp {La finestra Manutentore Globale effettura' tutte le operazioni che verranno selezionate dalla lista sottostante, sul database corrente.

Le impostazioni correnti nelle finestre della classificazione ECO e della cancellazione delle partite doppie verranno applicate se selezionate.}
translate I CleanerConfirm {Una volta attivata l'operazione di pulizia questa non puo' piu' essere interrotta!

Questo puo' richiedere diverso tempo su un grosso database, a seconda delle funzioni selezionate e delle impostazioni correnti.

Sei sicuro di voler procedere con le funzioni selezionate?}

translate I TwinCheckUndelete {per invertire; "u" recupera entrambe}
translate I TwinCheckprevPair {Coppia precedente}
translate I TwinChecknextPair {Coppia seguente}
translate I TwinChecker {Scid: Controllo partite doppie}
translate I TwinCheckTournament {Partite nel torneo:}
translate I TwinCheckNoTwin {Nessuna partita doppia}
translate I TwinCheckNoTwinfound {Nessun doppio è stato trovato per questa partita.\nPer mostrare i doppi con questa finestra, devi prima usare la funzione "Cancella le partite doppie".}
translate I TwinCheckTag {Condividi i tags...}
translate I TwinCheckFound1 {Scid ha trovato $result partite doppie}
translate I TwinCheckFound2 { e ha impostato il loro stato a cancellato}
translate I TwinCheckNoDelete {Non ci sono partite da cancellare nel database.}
translate I TwinCriteria1 {Le impostazioni per trovare le partite doppie possono portare a determinare come doppie partite diverse con mosse simili.}
translate I TwinCriteria2 {Si consiglia di selezionare "No" per "Stesse Mosse", e "Sì" per colori, evento, luogo, turno, anno e mese.\nVuoi procedere e cancellare le partite doppie comunque?}
translate I TwinCriteria3 {Si consiglia di selezionare "Sì" per almeno due tra "stesso luogo", "stesso turno" and "stesso anno".\nVuoi procedere e cancellare le partite doppie comunque?}
translate I TwinCriteriaConfirm {Scid: Conferma le impostazioni per el partite doppie}
translate I TwinChangeTag "Cambia i seguenti tags della partita:\n\n"
translate I AllocRatingDescription "Questo comando usa l'attuale controllore ortografico per aggiungere i punteggi Elo alle partite in questo database. Se un giocatore non ha un punteggio ma il suo punteggio al momento della partita è presente nel controllore ortografico, quel punteggio sarà aggiunto."
translate I RatingOverride "Sovrascrivi i punteggi diversi da zero?"
translate I AddRatings "Aggiungi i punteggi a:"
translate I AddedRatings {Scid ha aggiunto $r punteggi Elo in $g partite.}
translate I NewSubmenu "Nuovo sottomenu"

# Comment editor:
translate I AnnotationSymbols  {Simboli di annotazione:}
translate I Comment {Commento:}
translate I InsertMark {Inserisci marcatore}
translate I InsertMarkHelp {
Inserisci/togli marcatore: Seleziona colore, tipo, casella.
Inserisci/togli freccia: Doppio-click due caselle.
}

# Nag buttons in comment editor:
translate I GoodMove {Mossa buona}
translate I PoorMove {Mossa debole}
translate I ExcellentMove {Mossa ottima}
translate I Blunder {Svista}
translate I InterestingMove {Mossa interessante}
translate I DubiousMove {Mossa dubbia}
translate I WhiteDecisiveAdvantage {Il Bianco � in vantaggio decisivo}
translate I BlackDecisiveAdvantage {Il Nero � in vantaggio decisivo}
translate I WhiteClearAdvantage {Il Bianco sta meglio}
translate I BlackClearAdvantage {Il Nero sta meglio}
translate I WhiteSlightAdvantage {Il Bianco sta leggermente meglio}
translate I BlackSlightAdvantage {Il Nero sta leggermente meglio}
translate I Equality {Parit�}
translate I Unclear {Incerta}
translate I Diagram {Diagramma}

# Board search:
translate I BoardSearch {Ricerca Posizione}
translate I FilterOperation {Operazione sul filtro corrente:}
translate I FilterAnd {AND (Restrizione del filtro)}
translate I FilterOr {OR (Aggiunta al filtro)}
translate I FilterIgnore {IGNORA (Annulla il filtro)}
translate I SearchType {Tipo di ricerca:}
translate I SearchBoardExact {Posizione Esatta (tutti i pezzi sulla stessa casa)}
translate I SearchBoardPawns {Pedoni (stesso materiale, tutti i pedoni sulla stessa casa)}
translate I SearchBoardFiles {File (stesso materiale, tutti i pedoni sulle stesse file)}
translate I SearchBoardAny {Dovunque (stesso materiale, pedoni e pezzi dovunque)}
# ====== AI translated ======
translate I SearchInRefDatabase { Cerca nel database }
translate I LookInVars {Osserva nelle varianti}
# ====== AI translated ======
translate I CQLLabel {Script CQL}
# ====== AI translated ======
translate I CQLComments {Consenti commenti}
# ====== AI translated ======
translate I CQLStrip {Rimuovi i commenti delle corrispondenze}
# ====== AI translated ======
translate I CQLTabMates {Matti e tattica}
# ====== AI translated ======
translate I CQLTabEndings {Finali e materiale}
# ====== AI translated ======
translate I CQLChecks {Scacchi e promozione}
# ====== AI translated ======
translate I CQLPassed {Pedoni passati}
# ====== AI translated ======
translate I CQLWeakPawns {Debolezze pedonali}
# ====== AI translated ======
translate I CQLHeavy {Torri e donne}
# ====== AI translated ======
translate I CQLMinor {Pezzi leggeri}
# ====== AI translated ======
translate I CQLKing {Re e arrocco}
# ====== AI translated ======
translate I CQLEndType {Stessi pezzi}
# ====== AI translated ======
translate I CQLMaterial {Materiale}
# ====== AI translated ======
translate I CQLSpecial {Finali teorici}
# ====== AI translated ======
translate I CQLClear {Togli tutto}
# ====== AI translated ======
translate I CQLSearching {Ricerca:}
# ====== AI translated ======
translate I CQLAnd {E}
# ====== AI translated ======
translate I CQLEmpty {Spunta prima un blocco o scrivi una query CQL}
# ====== AI translated ======
translate I CQLFound {Trovati finora:}
# ====== AI translated ======
translate I CQLWhiteOnly {Solo il Bianco}
# ====== AI translated ======
translate I CQLOwnQuery {Query CQL personale}
# ====== AI translated ======
translate I CQLMates {Matti}
# ====== AI translated ======
translate I CQLTactics {Tattica}
# ====== AI translated ======
translate I CQLPawns {Pedoni}
# ====== AI translated ======
translate I CQLPieces {Pezzi}
# ====== AI translated ======
translate I CQLBothColours {Entrambi i colori}
# ====== AI translated ======
translate I CQLMoves {Mosse}
# ====== AI translated ======
translate I CQLTabGame {Partita}
# ====== AI translated ======
translate I CQLResult {Risultato}
# ====== AI translated ======
translate I CQLToMove {Posizione}
# ====== AI translated ======
translate I CQLPlayers {Giocatori e anno}
# ====== AI translated ======
translate I CQLMateBy {Matto con}
# ====== AI translated ======
translate I CQLPawnFork {Forchetta di pedone}
# ====== AI translated ======
translate I CQLPinOnQueen {Inchiodatura sulla donna}
# ====== AI translated ======
translate I CQLPromotion {Promozione}
# ====== AI translated ======
translate I CQLProtectedPassed {Pedone passato protetto sulla traversa}
# ====== AI translated ======
translate I CQLDoubledPawns {Pedoni doppiati sulla colonna}
# ====== AI translated ======
translate I CQLBlockedIQP {Pedone isolato bloccato (Cd5)}
# ====== AI translated ======
translate I CQLRooksOnRank {Due torri sulla traversa}
# ====== AI translated ======
translate I CQLDoubledRooks {Torri raddoppiate}
# ====== AI translated ======
translate I CQLRookOpenFile {Torre su colonna aperta}
# ====== AI translated ======
translate I CQLBishopPair {Coppia degli alfieri c. A+C}
# ====== AI translated ======
translate I CQLKingInCentre {Re al centro dalla mossa}
# ====== AI translated ======
translate I CQLKnightEnding {Finale di cavalli (C c. C)}
# ====== AI translated ======
translate I CQLBishopEnding {Finale di alfieri (A c. A)}
# ====== AI translated ======
translate I CQLMaterialPlus {Materiale in più di}
# ====== AI translated ======
translate I CQLExchangeUp {Qualità in più}
# ====== AI translated ======
translate I CQLQueenVsRook {Donna c. torre}
# ====== AI translated ======
translate I CQLRookPawnVsRook {Torre + pedone c. torre}
# ====== AI translated ======
translate I CQLResultWin {Vinta}
# ====== AI translated ======
translate I CQLResultDraw {Patta}
# ====== AI translated ======
translate I CQLResultLoss {Persa}
# ====== AI translated ======
translate I CQLWhiteToMove {Al tratto}
# ====== AI translated ======
translate I CQLCheck {Avversario sotto scacco}
# ====== AI translated ======
translate I CQLEloBoth {Entrambi i giocatori con Elo da}
# ====== AI translated ======
translate I CQLBlockadedPassed {Pedone passato bloccato sulla traversa}
# ====== AI translated ======
translate I CQLRookBehindPassed {Torre dietro il pedone passato sulla traversa}
# ====== AI translated ======
translate I CQLDoubledIsolated {Pedoni doppiati isolati sulla colonna}
# ====== AI translated ======
translate I CQLCarlsbad {Struttura Carlsbad}
# ====== AI translated ======
translate I CQLHedgehog {Riccio}
# ====== AI translated ======
translate I CQLMaroczy {Morsa di Maroczy}
# ====== AI translated ======
translate I CQLStonewall {Stonewall}
# ====== AI translated ======
translate I CQLFrenchChain {Francese di spinta (d4 e5)}
# ====== AI translated ======
translate I CQLRookHalfOpen {Torre su colonna semiaperta}
# ====== AI translated ======
translate I CQLRookOn7King {Torre in 7ª, re in 8ª}
# ====== AI translated ======
translate I CQLBishopVsKnight {1 alfiere c. 1 cavallo}
# ====== AI translated ======
translate I CQLFianchetto {Fianchetto (Ag2, arroccato)}
# ====== AI translated ======
translate I CQLKingExposed {Re arroccato senza pedone g/h}
# ====== AI translated ======
translate I CQLLongCastling {Arrocco lungo}
# ====== AI translated ======
translate I CQLTwoRooksVsQueen {Due torri c. donna}
# ====== AI translated ======
translate I CQLRookBishopVsRook {Torre + alfiere c. torre}
# ====== AI translated ======
translate I CQLBishopVsKnightEnd {1 alfiere c. 1 cavallo}
# ====== AI translated ======
translate I CQLRookVsPawns {Torre c. pedoni}
# ====== AI translated ======
translate I CQLQueenVsPawn7 {Donna c. pedone in 7ª}
# ====== AI translated ======
translate I CQLOpposition {Re in opposizione}
# ====== AI translated ======
translate I CQLEloSide {Elo da}
# ====== AI translated ======
translate I CQLEloSideBelow {Elo fino a}
# ====== AI translated ======
translate I CQLEloOpponent {Avversario con Elo da}
# ====== AI translated ======
translate I CQLYearFrom {Anno da}
# ====== AI translated ======
translate I CQLYearTo {Anno fino a}
# ====== AI translated ======
translate I CQLTabStructures {Strutture pedonali}
# ====== AI translated ======
translate I CQLQueenPawn {Pedone di donna}
# ====== AI translated ======
translate I CQLFrenchCaro {Francese, Caro, Spagnola}
# ====== AI translated ======
translate I CQLSicilian {Siciliana}
# ====== AI translated ======
translate I CQLIndianCentre {Indiane e centro}
# ====== AI translated ======
translate I CQLSlav {Slava (c4 d4/c6 d5)}
# ====== AI translated ======
translate I CQLExchangeSlav {Slava di cambio}
# ====== AI translated ======
translate I CQLNimzoDoubled {Pedoni c doppiati (c3 c4 d4)}
# ====== AI translated ======
translate I CQLBigCentre {Grande centro (d4 e4)}
# ====== AI translated ======
translate I CQLFrenchExchange {Francese di cambio}
# ====== AI translated ======
translate I CQLCaroAdvance {Caro-Kann di spinta}
# ====== AI translated ======
translate I CQLCaroClassical {Caro-Kann (d4/c6 e6)}
# ====== AI translated ======
translate I CQLClosedRuy {Spagnola (d4 e4/d6 e5)}
# ====== AI translated ======
translate I CQLRuyExchange {Spagnola di cambio}
# ====== AI translated ======
translate I CQLOpenSicilian {Siciliana aperta}
# ====== AI translated ======
translate I CQLScheveningen {Scheveningen (d6 e6)}
# ====== AI translated ======
translate I CQLSicilianE5 {Siciliana (d6 e5)}
# ====== AI translated ======
translate I CQLDragon {Dragone (d6 g6)}
# ====== AI translated ======
translate I CQLKIDClosed {Est-indiana chiusa}
# ====== AI translated ======
translate I CQLModernBenoni {Benoni moderna}
# ====== AI translated ======
translate I CQLCzechBenoni {Benoni ceca}
# ====== AI translated ======
translate I CQLOpenCentre {Centro aperto}
# ====== AI translated ======
translate I CQLClosedCentre {Centro chiuso}
# ====== AI translated ======
translate I CQLPawnPlay {Gioco di pedoni}
# ====== AI translated ======
translate I CQLPassedOnFile {Pedone passato sulla colonna}
# ====== AI translated ======
translate I CQLPawnRoller {Tre pedoni affiancati sulla traversa}
# ====== AI translated ======
translate I CQLPawnStorm {Attacco di pedoni g/h}
# ====== AI translated ======
translate I CQLQueensideMajority {Maggioranza sull'ala di donna 3 c. 2}
# ====== AI translated ======
translate I CQLPawnsVsPiece {Pedoni c. pezzo leggero}
# ====== AI translated ======
translate I CQLArabianMate {Matto arabo (T+C)}
# ====== AI translated ======
translate I CQLEpauletteMate {Matto a spalline}
# ====== AI translated ======
translate I CQLBishopsVsKnights {2 alfieri c. 2 cavalli}
# ====== AI translated ======
translate I CQLPawnsVsQueen {Pedoni c. donna}
# ====== AI translated ======
translate I CQLRookMinorVsQueen {Torre + pezzo leggero c. donna}
# ====== AI translated ======
translate I CQLThreeMinorsVsQueen {3 pezzi leggeri c. donna}
# ====== AI translated ======
translate I CQLTwoMinorsVsRook {2 pezzi leggeri c. torre}
# ====== AI translated ======
translate I CQLBishopsVsKnightsEnd {2 alfieri c. 2 cavalli}
# ====== AI translated ======
translate I CQLKBNvK {Alfiere + cavallo c. re}
# ====== AI translated ======
translate I CQLUnequal {Pezzi diversi}
# ====== AI translated ======
translate I CQLCheckmate {Scacco matto}
# ====== AI translated ======
translate I CQLBackRankMate {Matto sulla traversa}
# ====== AI translated ======
translate I CQLSmotheredMate {Matto affogato}
# ====== AI translated ======
translate I CQLStalemate {Stallo}
# ====== AI translated ======
translate I CQLKnightFork {Forchetta di cavallo}
# ====== AI translated ======
translate I CQLPinDiagonal {Inchiodatura in diagonale}
# ====== AI translated ======
translate I CQLPinLine {Inchiodatura su colonna/traversa}
# ====== AI translated ======
translate I CQLSkewer {Infilata (con scacco)}
# ====== AI translated ======
translate I CQLDoubleCheck {Scacco doppio}
# ====== AI translated ======
translate I CQLUnderpromotion {Sottopromozione}
# ====== AI translated ======
translate I CQLPassedPawn {Pedone passato sulla traversa}
# ====== AI translated ======
translate I CQLConnectedPassed {Pedoni passati uniti dalla traversa}
# ====== AI translated ======
translate I CQLIsolatedPawn {Pedone isolato sulla colonna}
# ====== AI translated ======
translate I CQLHangingPawns {Pedoni sospesi su}
# ====== AI translated ======
translate I CQLTripledPawns {Pedoni triplicati}
# ====== AI translated ======
translate I CQLKnightOutpost {Avamposto del cavallo}
# ====== AI translated ======
translate I CQLOppCastling {Arrocchi opposti}
# ====== AI translated ======
translate I CQLKingWalk {Marcia del re fino alla traversa}
# ====== AI translated ======
translate I CQLPawnEnding {Finale di pedoni}
# ====== AI translated ======
translate I CQLRookEnding {Finale di torri (T c. T)}
# ====== AI translated ======
translate I CQLQueenEnding {Finale di donne (D c. D)}
# ====== AI translated ======
translate I CQLMinorEnding {Finale di pezzi leggeri}
# ====== AI translated ======
translate I CQLOppBishops {Alfieri di colore contrario}
# ====== AI translated ======
translate I CQLRookVsMinor {Torre c. pezzo leggero}

# Material search:
translate I MaterialSearch {Ricerca Materiale}
translate I Material {Materiale}
translate I Patterns {Schema}
translate I Zero {Nessuno}
translate I Any {Tutti}
translate I CurrentBoard {Posizione corrente}
translate I CommonEndings {Finali Comuni}
translate I CommonPatterns {Schemi Comuni}
translate I MaterialDiff {Differenze di materiale}
translate I squares {sulle case di}
translate I SameColor {Stesso colore}
translate I OppColor {Colore opposto}
translate I Either {Entrambi}
translate I MoveNumberRange {Intervallo del numero di mosse}
translate I MatchForAtLeast {Confronta per almeno}
translate I HalfMoves {semi-mosse}

# Common endings in material search:
translate I EndingPawns {Pawn endings} ;# ***
translate I EndingRookVsPawns {Rook vs. Pawn(s)} ;# ***
translate I EndingRookPawnVsRook {Rook and 1 Pawn vs. Rook} ;# ***
translate I EndingRookPawnsVsRook {Rook and Pawn(s) vs. Rook} ;# ***
translate I EndingRooks {Rook vs. Rook endings} ;# ***
translate I EndingRooksPassedA {Rook vs. Rook endings with a passed a-pawn} ;# ***
translate I EndingRooksDouble {Double Rook endings} ;# ***
translate I EndingBishops {Bishop vs. Bishop endings} ;# ***
translate I EndingBishopVsKnight {Bishop vs. Knight endings} ;# ***
translate I EndingKnights {Knight vs. Knight endings} ;# ***
translate I EndingQueens {Queen vs. Queen endings} ;# ***
translate I EndingQueenPawnVsQueen {Queen and 1 Pawn vs. Queen} ;# ***
translate I BishopPairVsKnightPair {Two Bishops vs. Two Knights middlegame} ;# ***

# Common patterns in material search:
translate I PatternWhiteIQP {White IQP} ;# ***
translate I PatternWhiteIQPBreakE6 {White IQP: d4-d5 break vs. e6} ;# ***
translate I PatternWhiteIQPBreakC6 {White IQP: d4-d5 break vs. c6} ;# ***
translate I PatternBlackIQP {Black IQP} ;# ***
translate I PatternWhiteBlackIQP {White IQP vs. Black IQP} ;# ***
translate I PatternCoupleC3D4 {White c3+d4 Isolated Pawn Couple} ;# ***
translate I PatternHangingC5D5 {Black Hanging Pawns on c5 and d5} ;# ***
translate I PatternMaroczy {Maroczy Center (with Pawns on c4 and e4)} ;# ***
translate I PatternRookSacC3 {Rook Sacrifice on c3} ;# ***
translate I PatternKc1Kg8 {O-O-O vs. O-O (Kc1 vs. Kg8)} ;# ***
translate I PatternKg1Kc8 {O-O vs. O-O-O (Kg1 vs. Kc8)} ;# ***
translate I PatternLightFian {Light-Square Fianchettos (Bishop-g2 vs. Bishop-b7)} ;# ***
translate I PatternDarkFian {Dark-Square Fianchettos (Bishop-b2 vs. Bishop-g7)} ;# ***
translate I PatternFourFian {Four Fianchettos (Bishops on b2,g2,b7,g7)} ;# ***

# game saving:
translate I Today {Oggi}
translate I ClassifyGame {Classifica la partita}

# Setup position:
translate I EmptyBoard {Scacchiera vuota}
translate I InitialBoard {Posizione iniziale}
translate I SideToMove {Parte che muove}
translate I MoveNumber {Numero della mossa}
translate I Castling {Arrocco}
translate I EnPassantFile {Fila En Passant}
translate I ClearFen {Annulla FEN}
translate I PasteFen {Incolla FEN}
# ====== AI translated ======
translate I TextCut {Taglia}
translate I TextCopy {Copia}
translate I TextPaste {Incolla}
translate I SaveAndContinue {Salva e continua}
translate I DiscardChangesAndContinue {Scarta le Modifiche}
translate I GoBack {Indietro}

# Replace move dialog:
translate I ReplaceMove {Sostituisci la mossa}
translate I AddNewVar {Aggiunge una nuova variante}
translate I NewMainLine {Nuova linea principale}
translate I ReplaceMoveMessage {Esiste gia' una mossa qui.

Puoi sostituirla, rinunciando a tutte le mosse dopo di essa, o aggiungere la tua mossa come nuova variante.

(Puoi impedire di vedere questo messaggio in futuro ponendo ad off l'opzione "Domanda prima di sostiture le mosse" nel menu Opzioni:Mosse.)}

# Make database read-only dialog:
translate I ReadOnlyDialog {Se rendi questo database di sola lettura, nessuna variazione sara'permessa.
Nessuna partita puo' essere salvata o sostituita, e nessuna 'cancella identificatore' puo' essere alterato.
Ogni ordinamento o classificazione ECO resultera' essere temporaneo.

Puoi facilmente rendere ancora scrivibile il database, chiudendolo e riaprendolo.

Desideri veramente rendere questo database di sola lettura?}

# Exit dialog:
translate I ExitDialog {Vuoi veramente uscire da Scid?}
# ====== AI translated ======
translate I ClearGameDialog {Questa partita è stata modificata.\nVuoi salvarla?}
translate I ExitUnsaved {Il database ha partite modificate e non salvate. Se esci adesso queste modifiche saranno perse.}
# ====== AI translated ======
translate I ChangeTextDialog {Attivare il colore del testo ovunque richiede un riavvio.}
# ====== AI translated ======
translate I ChangeDockDialog {Cambiare l'aggancio delle finestre richiede un riavvio.}
# ====== AI translated ======
translate I FontSelectDialog "Questo è un testo di esempio\nFai doppio clic sopra per cambiare carattere, poi scegli 'ok'\nAaBbCcDdEeFfGgHhIiJjKkLlMm 0123456789. +=-"
# ====== AI translated ======
translate I ExitNow {Uscire ora?}

# Import window:
translate I PasteCurrentGame {Incolla la partita attuale}
translate I ImportHelp1 {Immetti o incolla una partita in formato PGN nella struttura precedente.}
translate I ImportHelp2 {Ogni errore di importazione di partita sara' visualizzato qui.}
translate I OverwriteExistingMoves {Sovrascrivi le mosse presenti?}

# ECO Browser:
translate I ECOAllSections {tutte le sezioni ECO}
translate I ECOSection {sezione ECO}
translate I ECOSummary {Sommario per}
translate I ECOFrequency {Frequenze nell'ambito del}

# Opening Report:
translate I OprepTitle {Rapporto di apertura}
translate I OprepReport {Rapporto}
translate I OprepGenerated {Generato da}
translate I OprepStatsHist {Statistica e Storia}
translate I OprepStats {Statistica}
translate I OprepStatAll {tutte le partite della statistica}
translate I OprepStatBoth {Entrambe classificate}
translate I OprepStatSince {Da}
translate I OprepOldest {Le partite piu' vecchie}
translate I OprepNewest {Le partite piu' recenti}
translate I OprepPopular {Attuale popularita'}
translate I OprepFreqAll {Frequenza in tutti gli anni: }
translate I OprepFreq1   {Da  1 anno ad oggi:          }
translate I OprepFreq5   {Da  5 anni ad oggi:          }
translate I OprepFreq10  {Da 10 anni ad oggi:          }
translate I OprepEvery {una volta ogni %u partite}
translate I OprepUp {su %u%s da tutti gli anni}
translate I OprepDown {giu' %u%s da tutti gli anni}
translate I OprepSame {nessuna variazione da tutti gli anni}
translate I OprepMostFrequent {Giocatori piu' frequenti}
translate I OprepMostFrequentOpponents {Avversari pi� frequenti}
translate I OprepRatingsPerf {Punteggi e Performance}
translate I OprepAvgPerf {Punteggi medi e performance}
translate I OprepWRating {Punteggio del Bianco}
translate I OprepBRating {Punteggio del Nero}
translate I OprepWPerf {Performance del Bianco}
translate I OprepBPerf {Performance del Nero}
translate I OprepHighRating {Partite con il piu' alto punteggio medio}
translate I OprepTrends {Tendenze dei risultati}
translate I OprepResults {Risultato lunghezza e frequenza}
translate I OprepLength {Lunghezza della partita}
translate I OprepFrequency {Frequenza}
translate I OprepWWins {Vittorie del Bianco: }
translate I OprepBWins {Vittorie del Nero: }
translate I OprepDraws {Patte:      }
translate I OprepWholeDB {intero database}
translate I OprepShortest {Vittorie piu' brevi}
translate I OprepMovesThemes {Mosse e Temi}
translate I OprepMoveOrders {Ordini di mosse che raggiungono la posizione considerata}
translate I OprepMoveOrdersOne \
  {C'era solo un ordine di mosse che raggiungeva questa posizione:}
translate I OprepMoveOrdersAll \
  {C'erano %u ordini di mosse che raggiungevano questa posizione:}
translate I OprepMoveOrdersMany \
  {C'erano %u ordini di mossa che raggiungevano questa posizione. Le prime %u sono:}
translate I OprepMovesFrom {Mosse dalla posizione del rapporto}
translate I OprepMostFrequentEcoCodes {Codici ECO pi� frequenti}
translate I OprepThemes {Temi Posizionali}
translate I OprepThemeDescription {Frequenza dei Temi nelle prime %u mosse di ogni partita}
translate I OprepThemeSameCastling {Arrocco dallo stesso lato}
translate I OprepThemeOppCastling {Arrocchi eterogenei}
translate I OprepThemeNoCastling {Entrambi i re non arroccati}
translate I OprepThemeKPawnStorm {Attacco di pedoni sull'ala di re}
translate I OprepThemeQueenswap {Scambio di donne}
translate I OprepThemeWIQP {Pedone di donna Bianco isolato}
translate I OprepThemeBIQP {Pedone di donna Nero isolato}
translate I OprepThemeWP567 {Pedone Bianco sulla 5/6/7ma traversa}
translate I OprepThemeBP234 {Pedone Nero sulla 2/3/4ta traversa}
translate I OprepThemeOpenCDE {Colonne c/d/e aperte}
translate I OprepTheme1BishopPair {Una parte ha la coppia degli alfieri}
translate I OprepEndgames {Finali}
translate I OprepReportGames {Partite del rapporto}
translate I OprepAllGames {tutte le partite}
translate I OprepEndClass {Materiale alla fine di ogni partita}
translate I OprepTheoryTable {Tabella della Teoria}
translate I OprepTableComment {Generato da %u partite piu' quotate.}
translate I OprepExtraMoves {Mosse Extra note nella tabella della teoria}
translate I OprepMaxTableGames {Numero massimo di partite nella tabella della teoria}
# ====== AI translated ======
translate I OprepMaxGames {Numero massimo di partite per le statistiche}
translate I OprepViewHTML {Vedi HTML}
translate I OprepViewLaTeX {Vedi LaTeX}

# Player Report:
translate I PReportTitle {Report sul giocatore}
translate I PReportColorWhite {con i pezzi Bianchi}
translate I PReportColorBlack {con i pezzi Neri}
# ====== AI translated ======
translate I PReportBeginning {A partire da}
translate I PReportMoves {dopo %s}
translate I PReportOpenings {Aperture}
translate I PReportClipbase {Svuota la Clipbase e copia le partite risultanti in essa}

# Piece Tracker window:
translate I TrackerSelectSingle {Il tasto sinistro del mouse seleziona questo pezzo.}
translate I TrackerSelectPair {Il tasto sinistro del mouse seleziona questo pezzo; il tasto destro seleziona il suo sibling.}
translate I TrackerSelectPawn {Il tasto sinistro del mouse seleziona questo pedone; il tasto destro seleziona tutti gli 8 pedoni.}
translate I TrackerStat {Statistiche}
translate I TrackerGames {% di partite con mosse in questa casella}
translate I TrackerTime {% di tempo su ogni casella}
translate I TrackerMoves {Mosse}
translate I TrackerMovesStart {Inserisci il numero di mossa da dove iniziare il tracciamento.}
translate I TrackerMovesStop {Inserisci il numero di mossa dove finire il tracciamento.}

# Game selection dialogs:
translate I SelectAllGames {Tutte le partite nel database}
translate I SelectFilterGames {Solo le partite nel filtro}
translate I SelectTournamentGames {Solo le partite del torneo attuale}
translate I SelectOlderGames {Solo le partite piu' vecchie}

# Delete Twins window:
translate I TwinsNote {Per essere doppie, due partite devono almeno avere gli stessi due giocatori, e criteri che puoi definire sotto. Quando viene trovata una coppia di doppie, la partita piu' breve e' cancellata. Suggerimento: E' meglio controllare per caratteri il database prima di cancellare le doppie, per migliorare la ricerca delle doppie.}
translate I TwinsCriteria {Criteri: Partite doppie devono avere...}
translate I TwinsWhich {Esamina quali partite}
translate I TwinsColors {Stessi colori?}
translate I TwinsEvent {Stesso evento?}
translate I TwinsSite {Stesso sito?}
translate I TwinsRound {Stesso turno?}
translate I TwinsYear {Stesso anno?}
translate I TwinsMonth {Stesso mese?}
translate I TwinsDay {Stesso giorno?}
translate I TwinsResult {Stesso result?}
translate I TwinsECO {Stesso codice ECO?}
translate I TwinsMoves {Stesse mosse?}
translate I TwinsPlayers {Confronta i nomi dei giocatori:}
translate I TwinsPlayersExact {Stretta uguaglianza}
translate I TwinsPlayersPrefix {Solo le prima 4 lettere}
translate I TwinsWhen {Quando cancellare partite doppie}
translate I TwinsSkipShort {Ignorare tutte le partite sotto le 5 mosse?}
translate I TwinsUndelete {Recupera prima tutte le partite?}
translate I TwinsSetFilter {Definisci il filtro a tutte le partite doppie cancellate?}
translate I TwinsComments {Mantieni sempre le partite con commenti?}
translate I TwinsVars {Mantieni sempre le partite con varianti?}
translate I TwinsDeleteWhich {Quale partita cancellare:}
translate I TwinsDeleteShorter {La partita pi� corta}
translate I TwinsDeleteOlder {La partita inserita prima nel database}
translate I TwinsDeleteNewer {La partita inserita dopo nel database}
translate I TwinsDelete {Cancella partite}

# Name editor window:
translate I NameEditType {Tipo di nome da editare}
translate I NameEditSelect {Partite da editare}
translate I NameEditReplace {Sostituisci}
translate I NameEditWith {con}
translate I NameEditMatches {Corrispondenze: Digita da Ctrl+1 ad Ctrl+9 per scegliere}
# ====== AI translated ======
translate I MatchPattern {Espressione regolare}

# Classify window:
translate I Classify {Classifica}
translate I ClassifyWhich {Quali partite classificare ECO}
translate I ClassifyAll {Tutte le partite (sovrascrivi i vecchi codici ECO)}
translate I ClassifyYear {Tutte le partite giocate nell'ultimo anno}
translate I ClassifyMonth {Tutte le partite giocate nell'ultimo mese}
translate I ClassifyNew {Solo partite ancora senza codice ECO}
translate I ClassifyCodes {Codici ECO da usare}
translate I ClassifyBasic {Solo codici di base ("B12", ...)}
translate I ClassifyExtended {estensioni Scid ("B12j", ...)}

# Compaction:
translate I NameFile {File di Nomi}
translate I GameFile {File Partite}
translate I Names {Nomi}
translate I Unused {Non usati}
translate I SizeKb {Dimensioni (kb)}
translate I CurrentState {Stato Attuale}
translate I AfterCompaction {Dopo la compattazione}
translate I CompactNames {Compatta il file di nomi}
translate I CompactGames {Compatta il file di partite}
# ====== AI translated ======
translate I CompactBoth {Compatta nomi e partite}
translate I NoUnusedNames "Non ci sono nomi inutilizzati, il file dei nomi è già compresso."
translate I NoUnusedGames "Il file delle partite è già compresso."
translate I NameFileCompacted {Il file dei nomi del database "[file tail [sc_base filename]]" è stato compresso.}
translate I GameFileCompacted {Il file delle partite del database "[file tail [sc_base filename]]" è stato compresso.}

# Sorting:
translate I SortCriteria {Criteri}
translate I AddCriteria {Aggiungi criteri}
translate I CommonSorts {Ordinamenti Comuni}
translate I Sort {Ordina}

# Exporting:
translate I AddToExistingFile {Aggiungi partite al file esistente?}
translate I ExportComments {Esporta commenti?}
translate I ExportVariations {Esporta varianti?}
translate I IndentComments {Indenta commenti?}
translate I IndentVariations {Indenta varianti?}
# ====== AI translated ======
translate I InsertNewlines {Inserire un a capo ogni 80 caratteri?}
translate I ExportColumnStyle {Stile colonna (una mossa per riga)?}
translate I ExportSymbolStyle {Stile annotazione simbolica:}
translate I ExportStripMarks {Togliere i codici di casella/freccia dai commenti?}
# ====== AI translated ======
translate I ExportFlags {Esporta flag di Scid}

# Goto game/move dialogs:
translate I LoadGameNumber {Inserire il numero della partita da caricare:}
translate I GotoMoveNumber {Vai alla mossa numero:}

# Copy games dialog:
translate I CopyGames {Copia partite}
translate I CopyConfirm {
 Vuoi veramente copiare
 le [::utils::thousands $nGamesToCopy] partite dal filtro
 del database "$fromName"
 nel database "$targetName"?
}
translate I CopyErr {Impossibile copiare le partite}
translate I CopyErrSource {il database origine}
translate I CopyErrTarget {il database destinazione}
translate I CopyErrNoGames {non contiene nessuna partita nel suo filtro}
translate I CopyErrReadOnly {e' di sola lettura}
translate I CopyErrNotOpen {non e' aperto}

# Colors:
translate I LightSquares {Case chiare}
translate I DarkSquares {Case scure}
translate I SelectedSquares {Case selezionate}
# ====== AI translated ======
translate I SelectedOutline {Riquadro selezionato}
# ====== AI translated ======
translate I SuggestedSquares {Suggerite}
# todo
translate I Grid {Grid}
translate I Previous {Previous}
translate I WhitePieces {Pezzi Bianchi}
translate I BlackPieces {Pezzi Neri}
translate I WhiteBorder {Bordi del Bianco}
translate I BlackBorder {Bordi del Nero}
translate I ArrowMain   {Arrow}
translate I ArrowVar    {Var Arrows}
# ====== AI translated ======
translate I ShowArrows {Mostra frecce}

# Novelty window:
translate I FindNovelty {Trova Novita'}
translate I Novelty {Novita'}
translate I NoveltyInterrupt {Ricerca novita' interrotta}
translate I NoveltyNone {Non e' stata trovata nessuna novita' per la partita corrente}
translate I NoveltyHelp {
Scid cerchera' la prima mossa della partita corrente che raggiungera' una posizione non presente nel database selezionato o nel libro delle aperure.
}

# Sounds configuration:
translate I SoundsFolder {Sound Files Folder} ;# ***
translate I SoundsAnnounceOptions {Move Announcement Options} ;# ***
translate I SoundsAnnounceNew {Announce new moves as they are made} ;# ***
translate I SoundsAnnounceForward {Announce moves when moving forward one move} ;# ***
translate I SoundsAnnounceBack {Announce when retracting or moving back one move} ;# ***

# Upgrading databases:
translate I Upgrading {Aggiornamento}
translate I ConfirmOpenNew {
Questo e' un vecchio formato (Scid 2) di database che non puo' essere aperto da Scid 3, ma e' stata appena creata una nuova versione nel formato (Scid 3).

Vuoi aprire la nuova versione del database?
}
translate I ConfirmUpgrade {
Questo e' un vecchio formato (Scid 2) di database. Prima di poter utilizzare il database in Scid 3 va' creata una nuova versione.

L'aggiornamento creera' una nuova versione del database; non verranno modificati o cancellati i files originali.

Questo richiedera' del tempo, ma necessita di essere fatto una volta sola. Puoi arrestare il processo se durera' a lungo.

Vuoi aggiornare il database ora?
}

# Recent files options:
translate I RecentFilesMenu {Numero di file recentemente utilizzati nel Menu File}
translate I RecentFilesExtra {Numero di file recentemente utilizzati nel submenu extra}

# My Player Names options:
translate I MyPlayerNamesDescription {
Inserisci sotto una lista di giocatori preferiti, un nome per linea. Wildcards (e.g. "?" per ogni singolo carattere, "*" per ogni sequenza di caratteri) sono accettati.

Ogni volta che viene caricata una partita con un giocatore nella lista, la finestra principale della scacchiera se necessario ruoterà e vi proporrà la partita dal punto di vista di quel giocatore.
}
translate I showblunderexists {mostra gli errori}
translate I showblundervalue {mostra il valore dell'errore}
translate I showscore {mostra il punteggio}
translate I coachgame {partita con maestro}
translate I configurecoachgame {configura la partita con maestro}
translate I configuregame {Configurazione della partita}
translate I Phalanxengine {Motore Phalanx}
translate I Coachengine {Motore per il maestro}
translate I difficulty {difficoltà}
translate I hard {difficile}
translate I easy {facile}
translate I Playwith {Gioca con}
translate I white {bianco}
translate I black {nero}
translate I both {entrambi}
translate I Play {Gioca}
translate I Noblunder {Nessun errore}
translate I blunder {errore}
translate I Noinfo {-- Nessuna info --}
# ====== AI translated ======
translate I moveblunderthreshold {la mossa è un errore grave se la perdita supera}
translate I limitanalysis {limita il tempo di analisi del motore}
translate I seconds {secondi}
translate I Abort {Annulla}
# ====== AI translated ======
translate I Quit {Esci}
# ====== AI translated ======
translate I Resume {Riprendi}
# ====== AI translated ======
translate I Restart {Ricomincia}
translate I OutOfOpening {Fuori dall'apertura}
translate I NotFollowedLine {Non hai seguito la linea}
translate I DoYouWantContinue {Vuoi continuare?}
translate I CoachIsWatching {Il maestro stà osservando}
translate I Ponder {Analisi permanente}
# ====== AI translated ======
translate I LimitELO {Limita la forza Elo}
translate I DubiousMovePlayedTakeBack {Mossa dubbia, vuoi rifare?}
translate I WeakMovePlayedTakeBack {Mossa debole, vuoi rifare?}
translate I BadMovePlayedTakeBack {Mossa cattiva, vuoi rifare?}
translate I Iresign {Abbandono}
translate I yourmoveisnotgood {La tua mossa non è buona}
translate I EndOfVar {Fine della variante}
translate I Openingtrainer {Allenatore delle aperture}
translate I DisplayCM {Mostra le mosse candidate}
translate I DisplayCMValue {Mostra il valore delle mosse candidate}
translate I DisplayOpeningStats {Mostra le statistiche}
translate I ShowReport {Mostra il report}
# ====== AI translated ======
translate I NumberOfGoodMovesPlayed {buone mosse giocate}
# ====== AI translated ======
translate I NumberOfDubiousMovesPlayed {mosse dubbie giocate}
# ====== AI translated ======
translate I NumberOfTimesPositionEncountered {volte in cui si è vista la posizione}
translate I PlayerBestMove  {Permetti solo le mosse migliori}
translate I OpponentBestMove {L'avversario gioca le mosse migliori}
# ====== AI translated ======
translate I RemoveGames {Non ripetere una partita}
translate I OnlyFlaggedLines {Solo linee tracciate}
translate I resetStats {Azzera le statistiche}
translate I Movesloaded {Mosse lette}
translate I PositionsNotPlayed {Posizioni non giocate}
translate I PositionsPlayed {Posizioni giocate}
translate I Success {Successo}
translate I DubiousMoves {Mossa dubbia}
# ====== AI translated ======
translate I NumberOfMovesPlayedNotInRepertoire {mosse giocate fuori repertorio}
# ====== AI translated ======
translate I Repertoiretrainingconfiguration {Impostazioni allenamento aperture}
# ====== AI translated ======
translate I Loadingrepertoire {Caricamento del repertorio}
# ====== AI translated ======
translate I Repertoirenotfound {Repertorio non trovato}
# ====== AI translated ======
translate I NoRepertoireFound {Nessun database di repertorio trovato}
# ====== AI translated ======
translate I Movenotinrepertoire {Mossa fuori repertorio}
# ====== AI translated ======
translate I PositionsInRepertoire {Posizioni nel repertorio}
# ====== AI translated ======
translate I OutOfRepertoire {Fuori repertorio}
# ====== AI translated ======
translate I NextGame {Partita successiva}
translate I ResetScores {Azzara i punteggi}
# ====== AI translated ======
translate I YourRating {Il tuo punteggio}
# ====== AI translated ======
translate I LichessPuzzles {Problemi di Lichess}
# ====== AI translated ======
translate I PuzzleEasier {Più facile}
# ====== AI translated ======
translate I PuzzleNormal {Normale}
# ====== AI translated ======
translate I PuzzleHarder {Più difficile}
# ====== AI translated ======
translate I PuzzleHistory {Cronologia}
# ====== AI translated ======
translate I PuzzleTheme {Tema}
# ====== AI translated ======
translate I PuzzleTries {Tentativi}
# ====== AI translated ======
translate I PuzzleSolved {Problema risolto}
# ====== AI translated ======
translate I WrongMove {Mossa sbagliata, riprova}
translate I LoadingBase {Leggo il database}
translate I Tactics {Tattiche}
translate I ShowSolution {Mostra la soluzione}
translate I Next {Seguente}
translate I ResettingScore {Azzero il punteggio}
translate I LoadingGame {Leggo la partita}
translate I MateFound {Scacco matto trovato}
translate I BestSolutionNotFound {La migliore soluzione NON è stata trovata!}
translate I MateNotFound {Scacco matto non trovato}
translate I ShorterMateExists {Essite uno scacco matto più breve}
translate I ScorePlayed {Punteggio giocato}
translate I Expected {atteso}
translate I ChooseTrainingBase {Scegli il database di allenamento}
translate I Thinking {Penso}
translate I AnalyzeDone {Analisi eseguita}
translate I WinWonGame {Vinci le partite vinte}
translate I Lines {Linee}
translate I ConfigureUCIengine {Configura il motore UCI}
translate I SpecificOpening {Apertura Specifica}
# ====== AI translated ======
translate I ImportECO {Importa ECO}
# ====== AI translated ======
translate I StartNewGame {Nuova partita}
# ====== AI translated ======
translate I FixedLevel {Livello fisso}
# ====== AI translated ======
translate I Opening {Apertura}
translate I RandomLevel {Livello casuale}
translate I StartFromCurrentPosition {Parti dalla posizione attuale}
translate I FixedDepth {Profondità fissa}
translate I Nodes {Nodi}
translate I Depth {Profondità}
translate I Time {Tempo}
# ====== AI translated ======
translate I Auto {Automatico}
# ====== AI translated ======
translate I Score {Valutazione}
# ====== TODO To be translated ======
translate I {Score Combo} {Score Combo}
# ====== TODO To be translated ======
translate I {Time Combo} {Time Combo}
# ====== TODO To be translated ======
translate I {Time Score} {Time and Score}
translate I SecondsPerMove {Secondi per mossa}
# ====== AI translated ======
translate I DepthPerMove {Profondità per mossa}
# ====== AI translated ======
translate I MoveControl {Controllo mosse}
# ====== AI translated ======
translate I TimeLabel {Tempo per mossa}
# ====== AI translated ======
translate I AddVars {Aggiungi varianti}
# ====== AI translated ======
translate I AddScores {Aggiungi valutazione}
# ====== AI translated ======
translate I Engine {Motore}
# ====== AI translated ======
translate I TimeMode {Modalità tempo}
translate I TimeBonus {Tempo + bonus}
# ====== AI translated ======
translate I TimeMin {min}
# ====== AI translated ======
translate I TimeSec {s}
translate I AllExercisesDone {Tutti gli esercizi eseguiti}
translate I MoveOutOfBook {Mossa fuori dal libro}
translate I LastBookMove {Ultima mossa del libro}
translate I AnnotateSeveralGames {Annota più partite}
translate I FindOpeningErrors {Trova errori dell'apertura}
# ====== AI translated ======
translate I MarkTacticalExercises {Segna esercizi tattici}
translate I UseBook {Usa il libro}
translate I MultiPV {Varianti multiple}
translate I Hash {Memoria Hash}
translate I OwnBook {Use il libro del motore}
translate I BookFile {Libro delle aperture}
translate I AnnotateVariations {Annota le varianti}
# ====== AI translated ======
translate I AnnotateBackward {Analizza a ritroso}
# ====== AI translated ======
translate I AnnotateQuickPasses {Clic destro: grafico rapido di valutazione}
translate I ShortAnnotations {Annotazione breve}
translate I addAnnotatorTag {Aggiungi il tag dell'annotazione}
# ====== AI translated ======
translate I addAccuracyTags {Aggiungi tag di precisione}
translate I AddScoreToShortAnnotations {Aggiungi il punteggio alle annotazioni brevi}
translate I Export {Esporta}
translate I BookPartiallyLoaded {Libro caricato parzialmente}
# ====== AI translated ======
translate I AddLine {Aggiungi linea}
# ====== AI translated ======
translate I RemLine {Rimuovi linea}
translate I Calvar {Calcolo delle varianti}
translate I ConfigureCalvar {Configurazione}
translate I Reti {Reti}
translate I English {Inglese}
translate I d4Nf6Miscellaneous {1.d4 Nf6 Vario}
translate I Trompowsky {Trompowsky}
translate I Budapest {Budapest}
translate I OldIndian {Vecchia Indiana}
translate I BenkoGambit {Gambetto Benko}
translate I ModernBenoni {Moderna Benoni}
translate I DutchDefence {Difesa Olandese}
translate I Scandinavian {Scandinava}
translate I AlekhineDefence {Difesa Alekhine}
translate I Pirc {Pirc}
translate I CaroKann {Caro-Kann}
translate I CaroKannAdvance {Caro-Kann Avanzata}
translate I Sicilian {Siciliana}
translate I SicilianAlapin {Siciliana Alapin}
translate I SicilianClosed {Siciliana Chiusa}
translate I SicilianRauzer {Siciliana Rauzer}
translate I SicilianDragon {Siciliana Dragone}
translate I SicilianScheveningen {Siciliana Scheveningen}
translate I SicilianNajdorf {Siciliana Najdorf}
translate I OpenGame {Partita Aperta}
translate I Vienna {Vienna}
translate I KingsGambit {Gambetto di Re}
translate I RussianGame {Partita Russa}
translate I ItalianTwoKnights {Italiana/Due Cavalli}
translate I Spanish {Spagnola}
translate I SpanishExchange {Spagnola Cambio}
translate I SpanishOpen {Spagnola Aperta}
translate I SpanishClosed {Spagnola Chiusa}
translate I FrenchDefence {Difesa Francese}
translate I FrenchAdvance {Francese Avanzata}
translate I FrenchTarrasch {Francese Tarrasch}
translate I FrenchWinawer {Francese Winawer}
translate I FrenchExchange {Francese Cambio}
translate I QueensPawn {Pedone di Donna}
translate I Slav {Slava}
translate I QGA {Gambetto di Donna Acettato}
translate I QGD {Gambetto di Donna Rifiutato}
translate I QGDExchange {Gambetto di Donna Rifiutato Cambio}
translate I SemiSlav {Semi-Slava}
translate I QGDwithBg5 {Gambetto di Donna Rifiutato con Ag5}
translate I QGDOrthodox {Gambetto di Donna Rifiutato Ortodossa}
translate I Grunfeld {Grunfeld}
translate I GrunfeldExchange {Grunfeld Cambio}
translate I GrunfeldRussian {Grunfeld Russa}
translate I Catalan {Catalana}
translate I CatalanOpen {Catalana Aperta}
translate I CatalanClosed {Catalana Chiusa}
translate I QueensIndian {Indiana di Donna}
translate I NimzoIndian {Nimzo-Indiana}
translate I NimzoIndianClassical {Nimzo-Indiana Classica}
translate I NimzoIndianRubinstein {Nimzo-Indian Rubinstein}
translate I KingsIndian {Indiana di Re}
translate I KingsIndianSamisch {Indiana di Re Samisch}
translate I KingsIndianMainLine {Indiana di Re Liena Principale}

# FICS todo
translate I ConfigureFics {Configure FICS}
translate I FICSLogin {Login}
translate I FICSGuest {Login as Guest}
translate I FICSServerPort {Server port}
translate I FICSServerAddress {IP Address}
translate I FICSRefresh {Refresh}
translate I FICSTimeseal {Timeseal}
translate I FICSTimesealPort {Timeseal port}
translate I FICSSilence {Console filter}
translate I FICSOffers {Offers}
# ====== AI translated ======
translate I FICSMakeOffer {Fai un'offerta}
translate I FICSGames {Games}
translate I FICSFindOpponent {Find opponent}
translate I FICSTakeback {Takeback}
translate I FICSTakeback2 {Takeback 2}
translate I FICSInitTime {Time (min)}
translate I FICSIncrement {Increment (sec)}
translate I FICSRatedGame {Rated Game}
translate I FICSAutoColour {Automatic}
translate I FICSManualConfirm {Confirm manually}
translate I FICSFilterFormula {Filter with formula}
translate I FICSIssueSeek {Issue seek}
translate I FICSAccept {Accept}
translate I FICSDecline {Decline}
translate I FICSColour {Colour}
translate I FICSSend {Send}
translate I FICSConnect {Connect}
# ====== AI translated ======
translate I FICSShouts {Shout}
# ====== AI translated ======
translate I FICSTells {Tell}
# ====== AI translated ======
translate I FICSOpponent {Info avversario}
# ====== AI translated ======
translate I FICSInfo {Info}
# ====== AI translated ======
translate I FICSDraw {Offri patta}
# ====== AI translated ======
translate I FICSRematch {Rivincita}
# ====== AI translated ======
translate I FICSQuit {Esci da FICS}
# ====== AI translated ======
translate I FICSCensor {Censura}
# ====== AI translated ======
translate I Tournament {Torneo}
# ====== AI translated ======
translate I TourConfigure {Configura torneo}
# ====== AI translated ======
translate I TourEngineNum {Numero di motori}
# ====== AI translated ======
translate I TourName {Nome del torneo}
# ====== AI translated ======
translate I TourRounds {Numero di turni}
# ====== AI translated ======
translate I TourControl {Controllo del tempo per}
# ====== AI translated ======
translate I TourPer {Tempo per mossa}
# ====== AI translated ======
translate I TourPer2 {Tempo per partita (secondi)}
# ====== AI translated ======
translate I TourClocks {Mostra orologi}
# ====== AI translated ======
translate I TourAnimate {Anima le mosse}
# ====== AI translated ======
translate I TourComments {Valutazioni del motore come commenti}
# ====== AI translated ======
translate I TourShed {Calendario partite}
# ====== AI translated ======
translate I TourPause {Pausa}
# ====== AI translated ======
translate I TourEnd {Termina}
# ====== AI translated ======
translate I TourWinner {Vincitore/i}
# ====== AI translated ======
translate I TourGame {Partita}
# ====== AI translated ======
translate I TourMove {Mossa}
# ====== AI translated ======
translate I TourBase {Tempo base}
# ====== AI translated ======
translate I TourInc {Incremento}
# ====== AI translated ======
translate I TourSecs {s}


translate I CCDlgConfigureWindowTitle {Configura Scacchi per Corrispondenza}
translate I CCDlgCGeneraloptions {Opzioni generali}
translate I CCDlgDefaultDB {Database di Default:}
translate I CCDlgInbox {Posta in Arrivo (percorso):}
translate I CCDlgOutbox {Posta in Uscita (percorso):}
translate I CCDlgXfcc {Configurazione di Xfcc:}
translate I CCDlgExternalProtocol {Gestore del Protocollo esterno (p.e. Xfcc)}
translate I CCDlgFetchTool {Strumento per la scansione:}
translate I CCDlgSendTool {Strumento per l'invio:}
translate I CCDlgEmailCommunication {Comunicazione via eMail}
translate I CCDlgMailPrg {Programma di posta:}
translate I CCDlgBCCAddr {Indirizzo (B)CC:}
translate I CCDlgMailerMode {Modo:}
translate I CCDlgThunderbirdEg {p.e. Thunderbird, Mozilla Mail, Icedove...}
translate I CCDlgMailUrlEg {p.e. Evolution}
translate I CCDlgClawsEg {p.e Sylpheed Claws}
translate I CCDlgmailxEg {p.e. mailx, mutt, nail...}
translate I CCDlgAttachementPar {Parametro per l'allegato:}
translate I CCDlgInternalXfcc {Usa il supporto interno per Xfcc}
# ====== AI translated ======
translate I CCDlgConfirmXfcc {Conferma mosse}
translate I CCDlgSubjectPar {Parametro per l'oggetto:}
# ====== AI translated ======
translate I CCDlgDeleteBoxes {Svuota in arrivo/in uscita}
# ====== AI translated ======
translate I CCDlgDeleteBoxesText {Vuoi davvero svuotare le cartelle in arrivo e in uscita del gioco per corrispondenza?\nPer vedere lo stato attuale delle partite servirà una nuova sincronizzazione.}
# ====== AI translated ======
translate I CCDlgConfirmMove {Conferma mossa}
# ====== AI translated ======
translate I CCDlgConfirmMoveText {Se confermi, al server verranno inviati la mossa e il commento seguenti:}
# ====== AI translated ======
translate I CCDlgDBGameToLong {Linea principale incoerente}
# ====== AI translated ======
translate I CCDlgDBGameToLongError {La linea principale nel database è più lunga della partita in arrivo. Se la posta in arrivo contiene partite attuali, cioè subito dopo una sincronizzazione, alcune mosse sono state aggiunte per errore alla linea principale del database.\n\nIn questo caso accorcia la linea principale fino (al massimo) alla mossa\n}
translate I CCDlgStartEmail {Avvia una nuova partita tramite eMail}
translate I CCDlgYourName {Il tuo nome:}
translate I CCDlgYourMail {Il tuo indirizzo eMail:}
translate I CCDlgOpponentName {Nome dell'avversario:}
translate I CCDlgOpponentMail {Indirizzo eMail dell'avversario:}
translate I CCDlgGameID {ID (univoco) della partita:}
translate I CCDlgTitNoOutbox {Scid: Posta in uscita del gioco per corrispondenza}
translate I CCDlgTitNoInbox {Scid: Posta in arrivo del gioco per corrispondenza}
translate I CCDlgTitNoGames {Scid: Nessuna partita per il gioco per corrispondenza}
translate I CCErrInboxDir {Directory della posta in arrivo:}
translate I CCErrOutboxDir {Directory della posta in uscita:}
translate I CCErrDirNotUsable {non esiste o non è accessibile\nControlla e correggi le impostazioni.}
translate I CCErrNoGames {non contiene partite!\nEffettua prima una scansione.}
translate I CCDlgTitNoCCDB {Scid: Nessun database per il gioco per corrispondenza}
translate I CCErrNoCCDB {Non è aperto nessun database di tipo "gioco per corrispondenza". Aprine uno usando le funzioni per il gioco per corrispondenza.}
# ====== AI translated ======
translate I CCFetchBtn {Scarica le partite dal server ed elabora la posta in arrivo}
# ====== AI translated ======
translate I CCPrevBtn {Vai alla partita precedente}
# ====== AI translated ======
translate I CCNextBtn {Vai alla partita successiva}
# ====== AI translated ======
translate I CCSendBtn {Invia mossa}
# ====== AI translated ======
translate I CCEmptyBtn {Svuota in arrivo e in uscita}
# ====== AI translated ======
translate I CCHelpBtn {Aiuto su icone e indicatori di stato.\nPer l'aiuto generale premi F1!}
# ====== AI translated ======
translate I CCDlgServerName {Nome server}
# ====== AI translated ======
translate I CCDlgLoginName {Nome utente}
# ====== AI translated ======
translate I CCDlgPassword {Password}
# ====== AI translated ======
translate I CCDlgURL {URL Xfcc}
# ====== AI translated ======
translate I CCDlgRatingType {Tipo di punteggio}
# ====== AI translated ======
translate I CCDlgDuplicateGame {ID partita non univoco}
# ====== AI translated ======
translate I CCDlgDuplicateGameError {Questa partita esiste più volte nel database. Elimina tutti i duplicati e compatta il file delle partite (File/Manutenzione/Compatta database).}
# ====== AI translated ======
translate I CCDlgSortOption {Ordinamento:}
# ====== AI translated ======
translate I CCDlgListOnlyOwnMove {Solo partite in cui tocca a me}
# ====== AI translated ======
translate I CCOrderClassicTxt {Luogo, evento, turno, risultato, Bianco, Nero}
# ====== AI translated ======
translate I CCOrderMyTimeTxt {Il mio orologio}
# ====== AI translated ======
translate I CCOrderTimePerMoveTxt {Tempo per mossa fino al prossimo controllo}
# ====== AI translated ======
translate I CCOrderStartDate {Data d'inizio}
# ====== AI translated ======
translate I CCOrderOppTimeTxt {Orologio dell'avversario}
# ====== AI translated ======
translate I CCDlgConfigRelay {Osserva partite}
# ====== AI translated ======
translate I CCDlgConfigRelayHelp {Vai alla pagina delle partite su http://www.iccf-webchess.com e apri la partita da osservare. Quando vedi la scacchiera, copia l'URL dal browser nell'elenco qui sotto. Un solo URL per riga!\nEsempio: http://www.iccf-webchess.com/MakeAMove.aspx?id=266452}

translate I ExtHWConfigConnection {Configure external hardware}
# ====== AI translated ======
translate I ExtHWPort {Porta}
# ====== AI translated ======
translate I ExtHWEngineCmd {Comando del motore}
# ====== AI translated ======
translate I ExtHWEngineParam {Parametri del motore}
# ====== AI translated ======
translate I ExtHWShowButton {Mostra pulsante nella finestra principale}
# ====== AI translated ======
translate I ExtHWHardware {Hardware}
# ====== AI translated ======
translate I ExtHWNovag {Novag Citrine}
# ====== AI translated ======
translate I ExtHWInputEngine {Input Engine}
# ====== AI translated ======
translate I ExtHWNoBoard {Nessuna scacchiera}
# ====== AI translated ======
translate I IEConsole {Console Input Engine}
# ====== AI translated ======
translate I IESending {Mosse inviate per}
# ====== AI translated ======
translate I IESynchronise {Sincronizza}
# ====== AI translated ======
translate I IERotate {Ruota}
# ====== AI translated ======
translate I IEUnableToStart {Impossibile avviare Input Engine:}
translate I DoneWithPosition {Posizione conclusa}
# ====== AI translated ======
translate I Board {Scacchiera}
# ====== AI translated ======
translate I showGameInfo {Mostra informazioni partita}
# ====== AI translated ======
translate I autoResizeBoard {Ridimensionamento automatico della scacchiera}
# ====== AI translated ======
translate I DockTop {Sposta in alto}
# ====== AI translated ======
translate I DockBottom {Sposta in basso}
# ====== AI translated ======
translate I DockLeft {Sposta a sinistra}
# ====== AI translated ======
translate I DockRight {Sposta a destra}
# ====== AI translated ======
translate I Undock {Sgancia}
# ====== AI translated ======
translate I ChangeIcon {Cambia icona}
# ====== AI translated ======
translate I More {Altro}

# Drag & Drop
translate I CannotOpenUri {Impossibile aprire il seguente URI:}
translate I InvalidUri {Il contenuto trascinato non è una lista valida di URI.}
translate I UriRejected	{I seguenti file sono rifiutati:}
translate I UriRejectedDetail {Solo i seguenti tipi di file possono essere gestiti;}
translate I EmptyUriList {Gli archivi trascinati sono vuoti.}
translate I SelectionOwnerDidntRespond {Tempo scaduto durante operazione di trascinamento: intestatario selezione non ha risposto.}
# ====== AI translated ======
translate I PasteAnal {Incolla analisi}
# ====== AI translated ======
translate I SortOpcodes {Ordina opcode}
# ====== AI translated ======
translate I AddPosition {Aggiungi posizione}
# ====== AI translated ======
translate I FindPos {Trova la posizione più profonda della partita}
# ====== AI translated ======
translate I AnalPosition {Analizza posizioni}
# ====== AI translated ======
translate I StripOpcodes {Rimuovi opcode}
# ====== AI translated ======
translate I NoMoves {Nessuna mossa da questa posizione}
# ====== AI translated ======
translate I CountBestMoves {Conta le mosse migliori}


### Formerly hard coded strings
# ====== Machine translated (AI), please check ======
# tcl/edit.tcl
translate I SetupBoard {Imposta posizione}
translate I LeftButtonPaste {Tasto sinistro: incolla,}
translate I MiddleSelect {centrale: seleziona,}
translate I RightButtonClear {destro: cancella}
translate I SwapColours {Inverti colori}
# tcl/end.tcl
translate I UpMove {Tratto al   }
translate I SetFileExportText {Testo di esportazione per file %s}
translate I LaTeXSystemOptions {Opzioni del sistema LaTeX}
translate I CommandForS {Comando per %s:}
translate I ResetDefault {Ripristina predefiniti}
translate I ConvertNullMovesComments {Converti le mosse nulle in commenti}
translate I CharacterEncoding {Codifica dei caratteri}
translate I PGNFile {un file PGN}
translate I HTMLFile {un file HTML}
translate I LaTeXFile {un file LaTeX}
translate I AddGames {Aggiungi partite a %s}
translate I CreateS {Crea %s}
translate I SaveGameList {Salva elenco partite}
translate I Default {Predefinito}
translate I SetGameInformation {Dati della partita}
translate I ECOCode2 {Codice ECO}
translate I AsLastGame {Come ultima partita}
translate I TextAtStart {Testo all'inizio del file %s}
translate I TextAtEnd {Testo alla fine del file %s}
# tcl/file.tcl
translate I OpeningReadOnly {Apertura di %s in sola lettura\n}
# tcl/file/bookmark.tcl
translate I NestFolders {Cartelle annidate}
# tcl/file/epd.tcl
translate I EPDFile {File EPD: %s}
translate I EPDFileHasBeen {Questo file EPD è stato modificato.\nVuoi salvarlo?}
translate I AnalyzeEPD {Analizza EPD}
translate I AnalyzingWithSecsMove {Analisi con %s (%s s/mossa)}
translate I StripEPDOpcode {Rimuovi opcode EPD}
translate I EPDOpcodeRemovedFrom {Opcode EPD da rimuovere da %s}
translate I StripEPDField {Rimuovi campo EPD}
# tcl/file/finder.tcl
translate I ScidRename {Scid: rinomina}
translate I NewName {Nuovo nome}
# tcl/file/maint.tcl
translate I AllocateRatings {Assegna punteggi Elo}
translate I StrippingCannotUndone {La rimozione di %s non può essere annullata.}
translate I EnterTagNameValue {Inserisci nome e valore del tag}
translate I ScidAddedEloRatings {   Scid ha aggiunto %s punteggi Elo in %s partite.\n}
translate I NameFileAlreadyCompacted {   File dei nomi già compattato.\n}
translate I DoneN {   Fatto.\n}
translate I GameFileAlreadyCompacted {   File delle partite già compattato.\n}
translate I Done {Fatto.}
translate I ReadWrite {%s (lettura/scrittura)}
# tcl/file/recent.tcl
translate I NumberGamesGameHistory {Numero di partite nella cronologia}
translate I NumberPlayersHistory {Giocatori nella cronologia}
# tcl/file/spellchk.tcl
translate I ScidSpellcheckTitle {Scid: ortografia %s}
# tcl/game.tcl
translate I ThereNoGameEmpty {  Nessuna partita in questa direzione: il database è vuoto.}
translate I ThereNoGameCurrent {  Nessun'altra partita in questa direzione nel filtro.}
translate I GameAlreadyLoaded {  Partita %s già caricata.}
# tcl/main.tcl
translate I Promotion {Promozione}
translate I MoveDelay {Ritardo tra le mosse}
translate I FicsWarningBoardDoesn {FICS: attenzione, la scacchiera non mostra la posizione della partita in corso}
# tcl/menus.tcl
translate I SelectUpTablebaseDirectories {Scegli fino a 4 cartelle di tablebase:}
translate I OptionsSaved {Opzioni salvate in %s}
translate I DefaultBasesCleared {Database predefiniti azzerati}
translate I DefaultBasesNow {Database predefiniti: %s}
# tcl/search/board.tcl
translate I CheckTest {Test scacco}
# tcl/search/header.tcl
translate I FIDETitle {Titolo FIDE %s}
translate I ResultS {Risultato: %s}
translate I ChooseECORange {Scegli intervallo ECO}
translate I GameEndAny {Qualsiasi}
translate I GameEndCheckmate {Scacco matto}
translate I GameEndStalemate {Stallo}
# tcl/search/material.tcl
translate I QRBP {(%s = %s - %s; D=9 T=5 A=3 C=3 P=1)}
# tcl/tools/analysis.tcl
translate I SeqCount {N. mosse}
translate I MainPVVisualisationLength {Mosse della variante principale mostrate in sequenza}
translate I ColourBar {Barra colori}
translate I HotKey {Scorciatoia}
translate I MateInS {Matto in %s}
translate I MateInS2 {Matto in %s...}
translate I EngineThinkingTime {Tempo di riflessione del motore}
translate I Mainboard {Scacchiera principale}
translate I ScidExeDir {Cartella di scid.exe}
translate I MiddleClickSeeMoves {\n\n\n     Clic centrale per vedere le mosse\n}
translate I LoadS {Carico CPU: %s }
translate I TBHits {Hit TB: %s }
translate I EngineInitWait {Attendi qualche secondo l'avvio del motore.\n(Se non compare alcuna analisi, vai avanti o indietro di una mossa.)}
translate I ConfigureEngine {Configura motore}
translate I BoardArrows {Frecce}
translate I BoardSequential {Sequenza}
translate I BoardPosition {Posizione finale}
translate I EngineLogTitle {Registro di %s}
# tcl/tools/calvar.tcl
translate I InitialThinkingTime {Tempo di riflessione iniziale}
translate I VariationThinkingTime {Tempo di riflessione per variante}
# tcl/tools/comp.tcl
translate I STournament {Torneo %s}
translate I SSGames {%s: %s partite}
translate I SGames {%s partite}
translate I VResult {%s - %s risultato: %s}
# tcl/tools/correspondence.tcl
translate I CorrespondenceChessOptionsWere {Opzioni del gioco per corrispondenza salvate in: %s}
# tcl/tools/email.tcl
translate I ScidEmailManager {Scid: gestore e-mail}
translate I OpponentList {Elenco avversari}
translate I Edit2 {Modifica...}
translate I Delete2 {Elimina...}
translate I LoadGame2 {Carica partita}
translate I SendEmail {Invia e-mail...}
translate I ReceivedToday {Ricevuta oggi}
translate I SentToday {Inviata oggi}
translate I Settings {Impostazioni}
translate I SendEmailUsing {Invia con:}
translate I SMTPServer {Server SMTP:}
translate I SendmailProcess {Processo sendmail:}
translate I EmailAddressFields {Campi indirizzo e-mail:}
translate I From {Da:}
translate I EmailTimes {Date e-mail per %s}
translate I From2 {Da: }
translate I To {A: }
translate I Subject {Oggetto: }
translate I EmailMessageWasSent {E-mail inviata; una copia è stata aggiunta a %s}
translate I AddOpponentDetails {Aggiungi avversario}
translate I EditOpponentDetails {Modifica avversario}
translate I EmailAddress {Indirizzo e-mail: }
translate I GameNumbers {Numeri delle partite: }
translate I Signature {Firma: }
translate I ScidEmailTimes {Scid: date e-mail}
translate I SendEmail2 {Invia e-mail a %s}
# tcl/tools/fics.tcl
translate I ConfigureFics2 {Configura FICS}
translate I ScidOffersGraphDisabled {Scid: grafico delle offerte disattivato durante una partita}
translate I ScidSmovesDisabledWhile {Scid: smoves disattivato durante una partita}
translate I ScidFollowDisabledWhile {Scid: follow+ disattivato durante una partita}
translate I ScidFollowNeedsPlayer {Scid: follow+ richiede il nome di un giocatore}
translate I OffersDraw {%s offre la patta}
translate I FicsOffers {Offerte FICS}
translate I SForS {%s per %s}
translate I ExaminingGame {%s: %s - %s (esame della partita %s)}
translate I NowExaminingGame {Esame della partita %s}
translate I SSSGame {%s: %s - %s (partita %s: %s)}
translate I AwaitingOffer {In attesa di offerte}
translate I SSSecs {%s (%s s)}
translate I NoOffers {Nessuna offerta}
# tcl/tools/graphs.tcl
translate I StartYear {Anno iniziale}
translate I SinceS {Dal %s}
translate I StartELO {Elo iniziale}
translate I ScoreGraph {Grafico di valutazione}
translate I TimeGraphSeconds {Grafico del tempo (secondi)}
# tcl/tools/import.tcl
translate I ScidImportPGNGame {Scid: importa partita PGN}
translate I ScidImportingPGNFile {Scid: importazione file PGN}
translate I ImportingFile {Importazione del file %s\n}
translate I Successfully { con successo.}
translate I Undo {Annulla}
translate I Redo {Ripeti}
translate I SelectAll {Seleziona tutto}
translate I NImportedGame {\n%s partita importata}
translate I NImportedGames {\n%s partite importate}
# tcl/tools/inputengine.tcl
translate I ExternalHardwareOptionsWere {Opzioni dell'hardware esterno salvate in: %s}
translate I StoreClock {Memorizza orologio}
translate I Setup {Configurazione}
# tcl/tools/optable.tcl
translate I GeneratingReport {Creazione del rapporto}
translate I AddOpeningReportFavorite {Aggiungi rapporto di apertura preferito}
translate I EnterNamePosition {Inserisci un nome per questa posizione}
translate I ExistingFavoriteReportNames {Rapporti preferiti esistenti}
translate I GenerateReports {Crea rapporti...}
translate I SelectReportType2 {Scegli il tipo di rapporto:}
translate I Full {Completo}
translate I CompactNoTheoryTable {Compatto (senza tabella teorica)}
translate I TheoryTableOnly {Solo tabella teorica}
translate I SelectReportFileFormat {Scegli il formato del file:}
translate I SaveReportsFolder {Salva i rapporti nella cartella}
translate I GeneratingReports {Creazione dei rapporti}
translate I GeneratingReportsPleaseWait {Creazione dei rapporti. Attendere...}
translate I None2 {nessuno}
# tcl/tools/preport.tcl
translate I GeneratePlayerReport {Crea rapporto giocatore}
translate I Player2 {Giocatore:}
translate I Color {Colore:}
translate I StartPosition {Posizione di partenza:}
translate I GameStart2 {Inizio partita}
translate I CurrentPosition {Posizione attuale}
translate I GeneratingReportInformation {Creazione dei dati del rapporto}
translate I PlayerReportHelp {Aiuto rapporto giocatore}
# tcl/tools/sergame.tcl
translate I SWins {Vince %s}
# tcl/tools/tablebase.tcl
translate I NNoSummaryTablebase {\nNessun riepilogo per questa tablebase.}
translate I UGamesPerMillion {    %5u partite per milione\n\n}
translate I SideLongest {Lato    Più lunga  %     %     %\n}
translate I MoveMateWinDraw {al tratto  matto  Vince Patta Perde\n}
translate I White2 {Bianco    }
translate I Black2 {Nero      }
translate I MutualZugzwangs {Zugzwang reciproci: }
translate I BlackDrawsWhiteLoses { Nero patta, Bianco perde: }
translate I WhoeverMovesLoses { Chi muove perde:          }
translate I DN {%5d\n}
translate I TrainingModeResultsHidden {\n (Modalità allenamento; risultati nascosti)}
translate I OnlineNoResult {Online: nessun risultato}
translate I NSelectedZugzwangPositions {\nPosizioni di zugzwang scelte:}
translate I WonSN {Vinta  %s\n}
translate I DrawnSN {Patta  %s\n}
translate I LossSN {Persa  %s\n}
translate I OnlineResultNotFound {Online: risultato non trovato\nFEN non valida per Shredder\nPezzi bianchi %s Pezzi neri %s\n}
translate I OnlineResultNotFound2 {Online: risultato non trovato\n}
translate I CursedWin {Vinta (patta 50 mosse) %s\n}
translate I BlessedLoss {Persa (patta 50 mosse) %s\n}
translate I TBNoResult {Nessun risultato}
# ====== AI translated ======
# ====== AI translated ======
translate I CloudChessdbTip {Tutte le mosse note con le probabilità di vittoria, da chessdb.cn (circa 71 miliardi di posizioni)}
# ====== AI translated ======
translate I CloudLichessTip {Fino a 5 varianti del motore dalle valutazioni cloud di Lichess (circa 320 milioni di posizioni)}
# ====== AI translated ======
# ====== AI translated ======
translate I CloudCacheUsed {Cache usata}
# ====== AI translated ======
translate I CloudOff {Offline, non nella cache}
# ====== AI translated ======
translate I CloudArrow {Freccia al passaggio del mouse}
# ====== AI translated ======
translate I CloudMaxAge {Aggiorna la cache dopo}
# ====== AI translated ======
translate I CloudDay {1 giorno}
# ====== AI translated ======
translate I CloudDays {%d giorni}
# ====== AI translated ======
translate I CloudArrowColour {Colore della freccia...}
# ====== AI translated ======
translate I CloudEval {Valut.}
# ====== AI translated ======
translate I CloudLine {Variante}
# ====== AI translated ======
translate I CloudMove {Mossa}
# ====== AI translated ======
translate I CloudScore {Punt.}
# ====== AI translated ======
translate I CloudClear {Svuota la cache}
# ====== AI translated ======
translate I CloudClearAsk {Eliminare tutte le posizioni ricevute dai server?\nLe posizioni fornite con Scid restano.}
# ====== AI translated ======
translate I CloudOnlineTip {Chiedi al server le posizioni che non sono nella cache}
# ====== AI translated ======
translate I CloudOnline {Online}
# ====== AI translated ======
translate I CloudCache {Cache}
# ====== AI translated ======
translate I CloudOffline {Offline/cache}
# ====== AI translated ======
translate I CloudWait {Connessione al server}
# ====== AI translated ======
translate I CloudNoConnection {Nessuna connessione}
# ====== AI translated ======
translate I CloudUnknown {Posizione sconosciuta}
# ====== TODO To be translated ======
translate I CloudTraining {Training: play for the side to move}
# ====== TODO To be translated ======
translate I CloudTrainingMode {Training with Lichess Masters/Games}
# ====== TODO To be translated ======
translate I CloudTrainingMost {Most frequent move}
# ====== TODO To be translated ======
translate I CloudTrainingRandom {Random, as often as played}
# ====== TODO To be translated ======
translate I CloudOutOfBook {Out of book}
# ====== TODO To be translated ======
translate I CloudBlocked {Too many requests, Lichess asks to wait a minute}
# ====== TODO To be translated ======
translate I CloudFilter {Lichess Games filter...}
# ====== TODO To be translated ======
translate I CloudDownload {Download Lichess games}
# ====== TODO To be translated ======
translate I CloudDownloadUser {Lichess user name:}
# ====== TODO To be translated ======
translate I CloudDownloadMax {Newest games (empty: all):}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate I CloudDownloadStart {Download}
# ====== TODO To be translated ======
translate I CloudDownloading {Downloading: %d KB}
# ====== TODO To be translated ======
translate I CloudDownloadNoUser {Lichess user not found}
# ====== TODO To be translated ======
translate I CloudBroadcast {Lichess broadcasts}
# ====== TODO To be translated ======
translate I CloudBroadcastMonths {Monthly databases: all official Lichess broadcasts since 2020}
# ====== TODO To be translated ======
translate I CloudBroadcastFrom {From}
# ====== TODO To be translated ======
translate I CloudBroadcastTo {to}
# ====== TODO To be translated ======
translate I CloudBroadcastTours {Tournaments}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate I CloudBroadcastName {Tournament}
# ====== TODO To be translated ======
translate I CloudBroadcastPlayers {Top players}
# ====== TODO To be translated ======
translate I CloudBroadcastGet {Download selected}
# ====== TODO To be translated ======
translate I CloudBroadcastTotal {Total: %s MB, %s games}
# ====== TODO To be translated ======
translate I CloudBroadcastSelected {Selected tournaments: %d, games: %s}
# ====== TODO To be translated ======
translate I CloudBroadcastPreview {Players}
# ====== TODO To be translated ======
translate I CloudBroadcastAllPlayers {All players}
# ====== TODO To be translated ======
translate I CloudBroadcastPerf {Performance}
# ====== TODO To be translated ======
translate I CloudBroadcastHead {# Ti Name Elo Fed Pts Perf +/-}
# ====== TODO To be translated ======
translate I CloudBroadcastAge {%d years}
# ====== TODO To be translated ======
translate I CloudBroadcastRank {Rank}
# ====== TODO To be translated ======
translate I CloudBroadcastPoints {Points}
# ====== TODO To be translated ======
translate I CloudBroadcastGamesHead {# Col Res Moves Ti Opponent Elo Fed +/-}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate I CloudBroadcastOngoing {Ongoing}
# ====== TODO To be translated ======
translate I CloudBroadcastPast {Finished}
# ====== TODO To be translated ======
translate I CloudBroadcastStandings {Standings}
# ====== TODO To be translated ======
translate I CloudBroadcastStandingsTip {The official standings of the tournament in the web browser}
# ====== TODO To be translated ======
translate I CloudBroadcastGroup {No players yet: this part has no games yet. It belongs to "%s":}
# ====== TODO To be translated ======
translate I CloudBroadcastLive {live}
# ====== TODO To be translated ======
translate I CloudBroadcastNoPlayers {Lichess has no list of players for this tournament.}
# ====== TODO To be translated ======
translate I CloudBroadcastFound {%d tournaments from Lichess}
# ====== TODO To be translated ======
translate I CloudBroadcastImport {importing}
# ====== TODO To be translated ======
translate I CloudBroadcastDone {Download finished}
# ====== TODO To be translated ======
translate I CloudBroadcastSkipped {Chess960 games left out: %d}
# ====== TODO To be translated ======
translate I CloudBroadcastZstd {The program zstd is needed to unpack the monthly databases.\nPlease install it (on Linux the package "zstd").}
# ====== TODO To be translated ======
translate I CloudDownloadReadOnly {The current database is read-only or not open.}
# ====== TODO To be translated ======
translate I CloudSpeeds {Time control}
# ====== TODO To be translated ======
translate I CloudRatings {Average rating}
# ====== TODO To be translated ======
translate I CloudRapid {Rapid}
# ====== TODO To be translated ======
translate I CloudClassical {Classical}
# ====== TODO To be translated ======
translate I CloudCorrespondence {Correspondence}
# ====== TODO To be translated ======
translate I CloudToken {Lichess token...}
# ====== TODO To be translated ======
translate I CloudNoToken {Lichess token missing}
# ====== TODO To be translated ======
translate I CloudTokenBad {Lichess token not accepted}
# ====== TODO To be translated ======
translate I CloudTokenNeeded {The Lichess opening explorer needs a free personal token. Click here to enter it.}
# ====== TODO To be translated ======
translate I CloudTokenHelp {The Lichess opening explorer only answers with a personal token.\n\n"Create token" opens the Lichess page for it (log in first).\nDo not tick any of the boxes there, just click the button at the bottom.\nThen copy the token (it starts with lip_) into this field.\n\nWithout ticked boxes, the token can only read public data.\n\nThe token also makes "Download Lichess Games" faster:\n30 instead of 20 games a second, 60 for your own games.}
# ====== TODO To be translated ======
translate I CloudTokenCreate {Create token...}
translate I WhiteDrawsBlackLoses { Bianco patta, Nero perde: }
# tcl/tools/tacgame.tcl
translate I FischerChess {Scacchi Fischer}
translate I RandomPawns {Pedoni casuali}
translate I PhalanxRandomPawns {Phalanx (pedoni casuali %s)}
# tcl/tools/uci.tcl
translate I UCIConfigure {Configurazione UCI %s}
# tcl/utils/date.tcl
translate I ScidChooseDate {Scid: scegli data}
# tcl/utils/font.tcl
translate I ScidFont {Scid: carattere %s}
translate I Sample {Esempio}
translate I FontStyle {Stile del carattere}
# tcl/utils/selectcolor.tcl
translate I PickFromScreen {Preleva dallo schermo}
translate I BaseColours {Colori di base}
translate I UserColours {Colori utente}
translate I ColourSelectors {Selettori di colore}
# tcl/utils/sound.tcl
translate I ScidSoundOptions {Scid: opzioni audio}
translate I ScidCouldNotFind {Scid non ha trovato il pacchetto audio Snack all'avvio. L'audio è disattivato.}
translate I PlayTickTockSound {Suona un tic-tac invece della mossa}
translate I SoundSystem {Sistema audio}
translate I SnackSoundDevice {Dispositivo audio Snack}
translate I SoundCommand {Comando di riproduzione}
translate I SoundNone {Nessun suono}
translate I SoundUseCommand {Comando}
# tcl/windows/book.tcl
translate I STuning {Regolazione %s}
translate I MovesOtherBookPositions {Mosse che portano ad altre posizioni del libro}
# tcl/windows/eco.tcl
translate I GamesClassified {%s / %s partite classificate}
# tcl/windows/gamelist.tcl
translate I ScidMoveGame {Scid: vai alla partita N}
translate I MoveGame {Vai alla partita N}
translate I AddColumn {Aggiungi colonna}
translate I RemoveColumn {Rimuovi colonna}
# tcl/windows/switcher.tcl
translate I SwitcherColour {Colore del selettore database}
translate I CurrentGameColour {Colore della partita attuale}
translate I ChooseDatabaseType {Scegli il tipo di database}
translate I BaseTypeNames {{Sconosciuto} {Database temporaneo} {Appunti} {File PGN} {Le mie partite} {Database grande} {Gioco per corrispondenza} {Scacchi al computer} {Indice delle partite} {Raccolta di un giocatore} {Torneo} {Internet} {Partite di GM} {Partite di MI} {Partite lampo} {Tattica} {Finali} {Aperture col Bianco} {Aperture col Nero} {Aperture per entrambi i colori} {Teoria: 1.c4} {Teoria: 1.d4} {Teoria: 1.d4 d5} {Teoria: gambetto di donna rifiutato} {Teoria: slava} {Teoria: 1.d4 Cf6} {Teoria: 1.e4} {Teoria: siciliana} {Teoria: siciliana 1.e4 c5 2.Cf3 d6 3.d4} {Teoria: Caro-Kann} {Teoria: francese} {Teoria: partite aperte}}
# tcl/windows/tree.tcl
translate I MoveComment {Commento alla mossa}
translate I PositionComment {Commento alla posizione}

}

############################################################
#
# Italian tips section:

set tips(I) {
  {
    SCID ha oltre 30 <a Index>pagine di help</a>, e in molte finestre 
    premendo il tasto funzionale <b>F1</b> apparira' una pagina di help
    relativa alla finestra.
  }
  {
    Molte finestre di SCID (p.e. il database <a Switcher>database switcher</a>,
    ecc.) hanno un menu' collegato al pulsante destro del mouse. Prova a
    premerlo in ogni finestra per vedere se c'e' e quali funzionalita' permette.
  }
  {
    SCID ti consente piu' di una modalit� per inserire le mosse, scegli
    quale preferisci. Puoi utilizzare il mouse (con o senza il suggerimento
    della mossa) o la tastiera (con o senza il completamento della mossa).
    Leggi la pagina di help <a Moves>inserire le mosse</a> per maggiori dettagli. 
  }
  {
    Se utilizzi pochi database che apri spesso, aggiungi un
    <a Bookmarks>segnalibro</a> a ognuno di essi e poi puoi aprirlo piu'
    velocemente con il Menu Segnalibri.
  }
  {
    Puoi visualizzare tutte le mosse della partita caricata (con ogni
    variante e/o commento) utilizzando la <a PGN>Finestra PGN</a>.
    Nella Finestra PGN puoi andare a ogni mossa premendo il tasto sinistro
    del mouse quando sei sulla mossa oppure visualizzare la posizione
    premendo il tasto centrale/destro del mouse.
  }
  {
    Puoi copiare partite da un database ad un'altro usando la tecnica del
    drag and drop utilizzando il tasto sinistro del mouse nella finestra 
    <a Switcher>database switcher</a>.
  }
  {
    Se hai un grosso database e usi spesso la finestra <a Tree>albero</a>,
    e' il caso di utilizzare <b>riempi il file cache</b> dalla Finestra
    Albero (menu file). Cio' memorizza le statistiche dell'albero delle
    piu' comuni posizioni di apertura rendendo piu' veloci gli accessi
    all'albero per quel database.
  }
  {
    La finestra <a Tree>albero</a> visualizza tutte le mosse giocate dalla
    posizione caricata, ma se vuoi vedere tutti gli ordini di mosse che
    raggiungono la posizione devi generare un <a OpReport>report di apertura</a>.
  }
  {
    Nella finestra <a GameList>elenco partite</a> premendo il tasto sinistro
    o desto del mouse sulla testata di ogni colonna puoi modificarne la
    larghezza.
  }
  {
    Con la finestra <a PInfo>informazioni sul giocatore</a> (che ottieni
    cliccando sui nomi dei giocatori nella info area sotto la finestra
    con la scacchiera) tu puoi facilmente, utilizzando il
    <a Searches Filter>filtro</a>, ottenere tutte le partite di un certo
    giocatore con i suoi risultati cliccando su ogni campo che appare
    <red>in rosso</red>.
  }
  {
    Quando studi un'apertura puo' essere utile effettuare una
    <a Searches Board>ricerca su scacchiera</a> con le opzioni
    <b>Pedoni</b> oppure <b>Colonne</b> sulla posizione che ti
    interessa, in maniera da evidenziarti se altre aperture 
    raggiungono la stessa struttura di pedoni.
  }
  {
    Nell'Area di informazioni sulla partita (sotto la scacchiera) tu puoi
    premere il tasto destro del mouse per ottenere un menu' per 
    personalizzarla. Per esempio puoi nascondere la prossima mossa e cio'
    e' utile quando visualizzi una partita per allenamento e vuoi pensare
    le mosse successive. 
  }
  {
    Se tu effettui spesso <a Maintenance>manutenzione</a> di un database
    di grosse dimensioni puoi effettuare tutte le attivita' in un colpo
    solo utilizzando il <a Maintenance Cleaner>pulitore</a>.
  }
  {
    Se tu hai un grosso database dove molte partite hanno il campo EventDate
    valorizzato e tu vuoi le partite in ordine di data utilizza
    <a Sorting>ordinamento</a> per EventDate/Event invece di Date/Event
    cosicche' otterrai insieme le partite dello stesso torneo anche se hanno
    date diverse (partendo dal presupposto che abbiano la stessa EventDate).
  }
  {
    Prima di <a Maintenance Twins>cancellare le partite doppie</a> e' meglio
    utilizzare il <a Maintenance Spellcheck>controllo ortografico</a> sul tuo
    database permettendo a SCID di identificare un numero maggiore di
    partite doppie e contrassegnarle per la cancellazione.
  }
  {
    <a Flags>Gli identificatori</a>  sono utili per evidenziare partite con
    caratteristiche particolari da ricercare successivamente (p.e. struttura
    di pedoni, tattica, ecc.). Puoi ricercare le partite contrassegnate
    utilizzando <a Searches Header>ricerca per intestazione</a>.
  }
  {
    Se stai visualizzando una partita e vuoi provare qualche altra mossa
    senza modificare la partita puoi entrare nel Modo Prova (con lo
    shortcut <b>Ctrl+space</b> oppure cliccando l'apposita icona).
    Quando hai finito puoi deselezionare il Modo Prova ritornando
    alla partita originale.
  }
  {
    Per cercare le partite maggiormente rilevanti (quelle con i giocatori
    con l'Elo piu' alto) in una posizione, apri la finestra <a Tree>albero</a>
    e da quella apri la Lista Migliori Partite.
    Puoi personalizzare la lista ottenendo solo le partite con un
    certo risultato che ti interessa.
  }
  {
    Un buon modo per studiare le aperture utilizzando un grosso database
    e' attivare il Modo Esercizio nella finestra <a Tree>albero</a> e
    giocare contro il database per vedere quali linee appaiono spesso.
  }
  {
    Se hai due database aperti e vuoi visualizzare le statistiche
    dell'<a Tree>albero</a> del primo database mentre esamini una
    partita del secondo database premi il pulsante <b>Blocca</b> nella
    finestra albero per bloccare il primo database ed allora selezionare
    il secondo database.
  }
  {
    Il <a Tmt>tournament finder</a> non e' solo utile per trovare un
    certo torneo, ma puo' essere usato anche per vedere quali tornei
    ha giocato recentemente un certo giocatore oppure vedere i tornei
    piu' importanti giocati in una certa nazione.
  }
  {
    La finestra <a Searches Material>Materiale/Schema</a> ti propone
    alcune possibilita', fra le piu' comuni, facilitandoti ricerche
    per aperture o centri partita a fine di studio.
  }
  {
    Quando effettui una ricerca per una particolare posizione
    nella finestra <a Searches Material>Materiale/Schema</a> e'
    spesso utile restringere la ricerca a partite che permangono
    nella posizione voluta almeno qualche mezza mossa eliminando
    partite che raggiungono la posizione voluta solo una volta. 
  }
  {
    Se tu hai un importante database e non vuoi correre il rischio
    di effettuare modifiche inopportune, seleziona <b>solo lettura...</b>
    dal <b>File</b> menu dopo averlo aperto, oppure cambia gli
    attributi a solo lettura.
  }
  {
    Se usi XBoard oppure WinBoard (oppure altri programmi scacchistici
    che possono copiare sulla clipboard la posizione attuale in notazione
    standard FEN) e vuoi copiare la tua posizione su SCID, il modo piu'
    facile e veloce e' selezionare <b>Copia Positione</b> dal menu File
    in XBoard/WinBoard e poi <b>Copia come posizione di partenza</b> dal
    menu Edita in SCID.  
  }
  {
    In una <a Searches Header>ricerca per intestazione</a>,
    giocatore/evento/luogo/turno non sono sensibili alle maiuscole e
    vengono cercate anche all'interno dei nomi. Puoi scegliere di
    fare una ricerca sensibile alle maiuscole (dove "?" = ogni singolo
    carattere e "*" = zero o piu' caratteri) digitando la stringa che
    vuoi trovare fra "virgolette". Per esempio digitando "*BEL" (con
    le virgolette) nel campo luogo otterrai tutte le partite giocate
    in Belgio ma non a Belgrado.
  }
  {
    Se vuoi correggere una mossa in una partita senza perdere le mosse
    giocate successivamente, apri la finestra <a Import>Importa</a>
    premi l'icona b>Incolla la partica corrente</b>, edita la mossa
    sbagliata e poi premi l'icona <b>Importa</b>.
  }
  {
    Se hai caricato un file di classificazione ECO, puoi andare alla
    posizione classificata piu' profonda della partita correntemente
    caricata con <b>Identifica apertura</b> nel menu <b>Partita</b>
    (shortcut: Ctrl+Shift+D).
  }
  {
    Se vuoi verificare le dimensioni di un file o la sua data di ultima
    modifica prima di aprirlo, utilizza <a Finder>file finder</a> per
    aprirlo.
  }
  {
    Un <a OpReport>rapporto di apertura</a> e' molto utile per apprendere
    ulteriori informazioni su una particolare posizione. Puoi vedere il
    punteggio percentuale che raggiunge, se porta a rapide patte, i temi
    posizionali piu' comuni e molto altro.
  }
  {
    Puoi aggiungere i piu' comuni simboli di annotazione (!, !?, +=, ecc)
    alla posizione attualmente caricata con scorciatoie da tastiera senza
    necessita' di utilizzare <a Comment>l'editor di commenti<a>.
    Per esempio digitando "!" seguito dal tasto Conferma/Enter/Return
    aggiungerete il simbolo "!". Guarda la pagina di help
    <a Moves>Inserire le mosse</a> per maggiori informazioni.
  }
  {
    Se stai visualizzando un'apertura in un database con <a Tree>l'albero</a>
    puoi facilmente vedere i risultati percentuali dell'apertura che stai
    guardando (recenti e fra giocatori di Elo alto) aprendo la finestra
    Statistiche (shortcut: Ctrl+I).
  }
  {
    Puoi cambiare le dimensioni della scacchiera premendo i tasti
    <b>Ctrl</b> e <b>Shift</b>, e regolare le dimensioni premendo i tasti
    freccia <b>Left</b> o <b>Right</b> .
  }
  {
    Dopo una <a Searches>ricerca</a> puoi facilmente visualizzare tutte le
    partite trovate premendo <b>Ctrl</b> e con i tasti <b>Su</b> o <b>Giu'</b>
    caricare la precedente o successiva partita del <a Searches Filter>filtro</a>.
  }
}


# end of italian.tcl
