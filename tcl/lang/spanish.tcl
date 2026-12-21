# spanish.tcl:
# Spanish translations for Scid.

# Contributors:
# Jordi González Boada
# Enrique Lopez
# Benigno Hernández Bacallado
# Igor Sosa Mayor
# Dale J.H Cannon

# Untranslated messages are marked with a "TODO To be translated" comment.

addLanguage S Español 1 ;#iso8859-1

proc setLanguage_S {} {

# File menu:
menuText S File "Archivo" 0
menuText S FileNew "Nuevo..." 0 {Crea una nueva base de datos Scid vacía}
menuText S FileOpen "Abrir..." 1 {Abre una base de datos Scid ya existente}
menuText S FileClose "Cerrar" 0 {Cierra la base de datos Scid activa}
menuText S FileFinder "Visor..." 0 {Abre la ventana del visor de archivos}
menuText S FileSavePgn "Grabar PGN" 0 {Graba la partida a un fichero PGN}
menuText S FileOpenBaseAsTree "Abrir base como árbol" 0   {Abrir una base y usarla en la ventana de árbol (Tree)}
menuText S FileOpenRecentBaseAsTree "Abrir base reciente como árbol" 0   {Abre una base reciente y la usa en ventana de árbol (Tree)}
menuText S FileBookmarks "Partidas favoritas" 0 {Seleccionar partidas favoritas (Ctrl+B)}
menuText S FileBookmarksAdd "Añadir" 0 {Señala la partida y posición actual de la base de datos}
menuText S FileBookmarksFile "Archivar" 8 {Archiva un marcador para la partida y posición actual}
menuText S FileBookmarksEdit "Editar partidas favoritas..." 0 {Edita los menus de las partidas favoritas}
menuText S FileBookmarksList "Mostrar partidas favoritas" 0 {Muestrar las carpetas de favoritas en una sola lista, sin submenús}
menuText S FileBookmarksSub "Mostrar partidas marcadas con submenus" 0 {Muestrar las carpetas de favoritas como submenús, no una sola lista}
menuText S FileReadOnly "Sólo lectura" 0 \
  {Trata la actual base de datos como de sólo lectura, previniendo cambios}
menuText S FileSwitch "Cambiar de base" 0 \
  {Cambia a otra base de partidas abierta}
menuText S FileExit "Salir" 0 {Salir de Scid}

# Edit menu:
menuText S Edit "Editar" 0
menuText S EditAdd "Añadir variación" 0 \
  {Añade una variación a este movimiento en la partida}
menuText S EditPasteVar "Pegar Variación" 0
menuText S EditDelete "Borrar variación" 0 {Borra variación para este movimiento}
menuText S EditDeleteComment "Borrar comentario" 0
menuText S EditFirst "Convertir en primera variación" 0 \
  {Hace que una variación sea la primera en la lista}
menuText S EditMain "Variación a línea principal" 0 \
   {Promover una variación para que sea la línea principal}
menuText S EditTrial "Probar variación" 1 \
  {Inicia/para el modo de prueba, para ensayar una idea en el tablero}
menuText S EditStrip "Eliminar" 2 \
  {Eliminar comentarios o variaciones de esta partida}
menuText S EditUndo "Deshacer" 0 {Deshace el último cambio en la partida}
menuText S EditRedo "Rehacer" 0
menuText S EditStripComments "Comentarios" 0 \
  {Quita todos los comentarios y variaciones de esta partida}
menuText S EditStripVars "Variaciones" 0 {Quita todas las variaciones de esta partida}
menuText S EditStripBegin "Movimientos desde el principio" 1 \
  {Quita los movimientos desde el principio de la partida}
menuText S EditStripEnd "Movimientos hasta el final" 0 \
  {Quita los movimientos hasta el final de la partida}
menuText S EditReset "Poner a cero la base de trabajo" 0 \
  {Pone a cero la base de trabajo (clipbase) para que esté completamente vacía}
# Benigno
menuText S EditCopy "Copiar partida a Clipbase" 1 \
  {Copia esta partida a Clipbase}
# Benigno
menuText S EditPaste "Pegar última partida de Clipbase" 2 \
  {Pega la última partida de la Clipbase aquí}

# Benigno
menuText S EditPastePGN "Pegar texto como partida PGN..." 10 \
  {Interpreta el texto del portapapeles como una partida en notacion PGN y la pega aquí}

# Benigno
menuText S EditSetup "Editar posición..." 26 \
  {Inicia el tablero de posición con la posición de la partida}

menuText S EditCopyBoard "Copiar posición" 8 \
  {Copia el tablero actual en notación FEN a la selección de texto (clipboard)}
# Benigno
menuText S EditCopyPGN "Copiar partida PGN" 0 {}

# Benigno
menuText S EditPasteBoard "Pegar posición" 6 \
  {Coloca el tablero inicial de la selección de texto actual (clipboard)}

# Game menu:
menuText S Game "Partida" 0
menuText S GameNew "Partida nueva" 0 \
  {Vuelve a una partida nueva, descartando cualquier cambio}
menuText S GameFirst "Cargar primera" 5 {Carga la primera partida filtrada}
menuText S GamePrev "Cargar anterior" 5 {Carga la anterior partida filtrada}
menuText S GameReload "Recarga partida" 2 \
  {Recargar esta partida, descartando cualquier cambio hecho}
menuText S GameNext "Cargar siguiente" 7 {Carga la siguiente partida filtrada}
menuText S GameLast "Cargar última" 8 {Carga la última partida filtrada}
menuText S GameRandom "Cargar partida aleatoria" 8 {Carga aleatoriamente una partida filtrada}
menuText S GameNumber "Cargar partida número" 5 \
  {Carga una partida poniendo su número}
menuText S GameReplace "Reemplazar partida" 6 \
  {Guarda esta partida, reemplazando la antigua versión}
menuText S GameAdd "Añadir partida" 0 \
  {Guarda esta partida como una nueva partida en la base de datos}
menuText S GameInfo "Información de la partida" 0
menuText S GameBrowse "Examinar partidas" 0
menuText S GameList "Listar todas las partidas" 0
menuText S GameDelete "Borrar partida" 0
menuText S GameDeepest "Identificar apertura" 0 \
  {Va a la posición más avanzada de la partida según el libro ECO}
menuText S GameGotoMove "Ir al movimiento número" 5 \
  {Ir al número de movimiento especificado en la partida actual}
menuText S GameNovelty "Encontrar novedad" 7 \
  {Encuentra el primer movimiento de esta partida que no se ha jugado antes}

# Search Menu:
menuText S Search "Buscar" 0

# Benigno
menuText S SearchReset "Reiniciar el filtro" 0 \
  {Eliminar el filtro para que todas la partidas estén incluidas}

menuText S SearchNegate "Invertir filtro" 0 {Invierte el filtro para sólo incluir las partidas excluidas}
menuText S SearchEnd "Mover a último filtro" 0
menuText S SearchCurrent "Tablero actual..." 0 \
  {Busca por la posición actual del tablero}
menuText S SearchHeader "Encabezamiento..." 0 \
  {Busca por información de encabezamiento (jugador, evento, etc)}
menuText S SearchMaterial "Material/Patrón..." 0 \
  {Busca por material o patrón del tablero}
menuText S SearchMoves {Jugadas} 0 {}
menuText S SearchUsing "Cargar archivo de búsqueda" 0 \
  {Busca usando un archivo de opciones de búsqueda}
# ====== TODO To be translated ======
menuText S Cloud "Cloud" 0
# ====== TODO To be translated ======
menuText S CloudMenuDownload "Download Lichess Games..." 0 {Download the newest games of a Lichess player into the current database}
# ====== TODO To be translated ======
menuText S CloudMenuBroadcast "Lichess Broadcasts..." 8 {Download the games of tournaments that Lichess broadcasts, into the current database}
# ====== TODO To be translated ======
menuText S CloudMenuToken "Lichess Token..." 8 {Enter the personal Lichess token for the opening explorer and faster game downloads}
# ====== TODO To be translated ======
menuText S CloudMenuCacheInfo "Cache Info" 6 {How many positions are in the Cloud Database cache}
# ====== TODO To be translated ======
menuText S CloudMenuClear "Clear Cache" 0 {Delete all positions received from the servers}
# ====== TODO To be translated ======
menuText S CloudMenuHelp "Help" 0 {Help for the Cloud Database window}

# Windows menu:
menuText S Windows "Ventanas" 0
menuText S WindowsGameinfo "Mostrar información de la partida" 0 {Muestra la información de la partida}
menuText S WindowsComment "Editor de comentarios" 0 \
  {Abre/cierra el editor de comentarios}
menuText S WindowsGList "Listado de partidas" 0 \
  {Abre/cierra la  ventana de listado de partidas}
menuText S WindowsPGN "Ventana PGN" 8 {Abre/cierra la ventana de PGN (notación de partida)}
menuText S WindowsCross "Tabla cruzada" 0 {Muestra la tabla cruzada para esta partida}
menuText S WindowsPList "Buscador de jugadores" 2 {Abre/cierra el buscador de jugadores}
menuText S WindowsTmt "Visor de torneos" 9 {Abre/cierra el visor de torneos}
menuText S WindowsSwitcher "Intercambiador de bases de datos" 0 \
  {Abre/cierra la ventana del intercambiador de bases de datos}
menuText S WindowsMaint "Mantenimiento" 11 \
  {Abre/cierra la ventana de mantenimiento}
menuText S WindowsECO "Buscador ECO" 0 {Abre/cierra la ventana del buscador ECO}
menuText S WindowsStats "Estadísticas" 12 \
  {Abre/cierra la ventana de estadísticas del filtro}
menuText S WindowsTree "Árbol de Aperturas" 6 {Abre/cierra la ventana de Árbol de Aperturas (Book)}
menuText S WindowsTB "Tablas de  Finales (TBs)" 8 \
  {Abre/cierra la ventana de TBs}
menuText S WindowsBook "Libros de aperturas (Book)" 0 {Abrir/Cerrar la ventana de libros de aperturas (Book)}
# ====== AI translated ======
menuText S WindowsCloud "Base de datos en la nube" 20 {Abrir/cerrar la ventana de la base de datos en la nube (chessdb.cn)}
menuText S WindowsCorrChess "Correo electrónico" 0 {Abrir/Cerrar la ventra de correo}

# Tools menu:
menuText S Tools "Herramientas" 0
menuText S ToolsAnalysis "Motor de análisis..." 0 \
  {Inicia/para el análisis de un motor de ajedrez}
menuText S ToolsEmail "Administrador de email" 0 \
  {Abre/cierra la ventana del administrador de email}
menuText S ToolsFilterGraph "Filtro gráfico" 7 \
  {Abre/cierra la ventana del filtro gráfico}
menuText S ToolsAbsFilterGraph "Filtro gráfico Abs." 7 {Abrir/Cerrar la ventana de filtro gráfico para valores absolutos}
menuText S ToolsOpReport "Informe de la apertura" 1 \
  {Crea un informe de la apertura para la posición actual}
menuText S ToolsTracker "Rastreador de piezas"  6 {Abre la ventana del rastreador de piezas}
menuText S ToolsTraining "Entrenamiento"  0 {Entrenamiento (táctica, aperturas,...)}
menuText S ToolsComp "Torneo de motores" 0 {Torneo de motores}
menuText S ToolsTacticalGame "Computadora - Phalanx"  0 {Jugar una partida táctica}
menuText S ToolsSeriousGame "Computadora - Motor UCI"  0 {Jugar contra un motor UCI}
menuText S ToolsTrainTactics "Mate en ..N.. (puzzles)"  0 {Resover problemas de "Mate en"}
# ====== AI translated ======
menuText S ToolsTrainOpening "Entrenador de aperturas" 14 {Entrenar el repertorio}
menuText S ToolsTrainCalvar "Cálculo de variaciones"  0 {Calculo de variantes}
menuText S ToolsTrainFindBestMove "Encontrar la mejor jugada"  0 {Busca el movimiento mejor}
menuText S ToolsTrainFics "Internet (FICS)"  0 {Jugar en freechess.org}
menuText S ToolsBookTuning "Sintonizar libro de aperturas" 0 {Sintonizar libro (Book)}
menuText S ToolsMaint "Mantenimiento" 0 \
  {Herramientas de mantenimiento de la base de datos Scid}
menuText S ToolsMaintWin "Mantenimiento" 0 \
  {Abre/cierra la ventana de mantenimiento de la base de datos Scid}
menuText S ToolsMaintExtra "Etiquetas extra" 0 {Etiquetas extra}
menuText S ToolsMaintCompact "Compactar base de datos..." 0 \
  {Compacta los archivos de la base de datos, quitando partidas borradas y nombres no usados}
menuText S ToolsMaintClass "Clasificar partidas por ECO..." 24 \
  {Recalcula el código ECO de todas las partidas}
menuText S ToolsMaintSort "Ordenar base de datos..." 0 \
  {Ordena todas las partidas de la base de datos}
menuText S ToolsMaintDelete "Borrar partidas dobles..." 0 \
  {Encuentra partidas dobles y las coloca para ser borradas}
menuText S ToolsMaintTwin "Inspección de dobles" 11 \
  {Abre/actualiza la ventana de inspección de dobles}
menuText S ToolsMaintNameEditor "Edición de nombres" 0 \
  {Abre/Cierra la ventana de edición de nombres}
menuText S ToolsMaintNamePlayer "Corrección de nombres de jugadores" 11 \
  {Comprobación ortográfica de jugadores usando archivo de comprobación ortográfica}
menuText S ToolsMaintNameEvent "Corrección de nombres de eventos" 11 \
  {Comprobación ortográfica de eventos usando el archivo de comprobación ortográfica}
menuText S ToolsMaintNameSite "Corrección de nombres de lugares" 11 \
  {Comprobación ortográfica de lugares usando el archivo de comprobación ortográfica}
menuText S ToolsMaintNameRound "Corrección de nombre de rondas" 11 \
  {Comprobación ortográfica de rondas usando el archivo de comprobación ortográfica}
menuText S ToolsMaintFixBase "Reparar base corrupta" 0 {Intenta reparar una base corrupta}
menuText S ToolsConnectHardware "Conectar hardware" 0 {Conectar  hardware externo}
menuText S ToolsConnectHardwareConfigure "Configurar..." 0 {Configurar conexión a hardware externo}
menuText S ToolsConnectHardwareNovagCitrineConnect "Conectar Novag Citrine" 0 {Conectar Novag Citrine}
menuText S ToolsConnectHardwareInputEngineConnect "Conectar Tablero" 0 {Conectar tablero de entra (p.ej. DGT)}
menuText S ToolsPInfo "Información del jugador" 16 \
  {Abrir/actualizar la ventana de información del jugador}
menuText S ToolsPlayerReport "Informe del jugador" 3 \
  {Crea un informe sobre un jugador}
menuText S ToolsRating "Rating del jugador" 0 \
  {Gráfico de la historia del Elo de los jugadores de la actual partida}
menuText S ToolsScore "Gráfico de puntuación" 1 \
  {Muestra la ventana del gráfico de puntuación}
menuText S ToolsExpCurrent "Exportar la partida actual" 0 \
  {Escribe la partida actual en un archivo de texto}
menuText S ToolsExpCurrentPGN "Exportar Partida a PGN" 15 \
  {Escribe la partida actual en un archivo PGN}
menuText S ToolsExpCurrentHTML "Exportar Partida a HTML" 15 \
  {Escribe la partida actual en un archivo HTML}
menuText S ToolsExpCurrentHTMLJS "Exportar Partida a HTML y JavaScript" 15 {Escribir partida actual a un fichero HTML y JavaScript}
menuText S ToolsExpCurrentLaTeX "Exportar Partida a LaTeX" 33 \
  {Escribe la partida actual en un archivo LaTeX}
menuText S ToolsExpFilter "Exportar todas las partidas filtradas" 1 \
  {Escribe todas las partidas filtradas en un archivo de texto}
menuText S ToolsExpFilterPGN "Exportar filtro a PGN" 17 \
  {Escribe todas las partidas filtradas en un archivo PGN}
menuText S ToolsExpFilterHTML "Exportar filtro a HTML" 17 \
  {Escribe todas las partidas filtradas en un archivo HTML}
menuText S ToolsExpFilterHTMLJS "Exportar filtro a HTML y JavaScript" 17 {Escribir todas las partidas filtradas a fichero HTML y JavaScript}
menuText S ToolsExpFilterLaTeX "Exportar filtro a LaTeX" 17 \
  {Escribe todas las partidas filtradas en un archivo LaTeX}
menuText S ToolsExpFilterEPD "Exportar filtro a EPD/FEN" 17 {Guarda todos los juegos filtrados en un archivo EPD}
menuText S ToolsExpFilterGames "Exportar Listado a Texto" 19 {Imprime un listado del juego formateado.}
menuText S ToolsImportOne "Importar partida PGN" 0 \
  {Importa una partida de un texto PGN}
menuText S ToolsImportFile "Importar archivo de partidas PGN" 2 \
  {Importa partidas de un archivo PGN}
menuText S ToolsStartEngine1 "Iniciar motor 1" 0  {Iniciar motor 1}
menuText S ToolsStartEngine2 "Iniciar motor 2" 0  {Iniciar Motor 2}
menuText S ToolsScreenshot "Captura de pantalla" 0
menuText S Play "Jugar" 0
menuText S CorrespondenceChess "Ajedrez por correo" 0 \
  {Funciones para ajedrez por correo basado en email y Xfcc}
menuText S CCConfigure "Configurar..." 0 \
  {Configura herramientas externas y configuración general}
menuText S CCConfigRelay "Configurar observaciones..." 10 {Configurar partidas para ser observadas}
menuText S CCOpenDB "Abrir base de datos..." 0 \
  {Abrir la base de correo por defecto}
menuText S CCRetrieve "Reparar partidas" 0 \
  {Repara partidas vía ayuda externa (Xfcc)}
menuText S CCInbox "Procesar correo entrante" 0 \
  {Procesa todos los ficheros en correo entrante de Scid (Inbox)}
menuText S CCSend "Enviar movimiento" 0 \
  {Envía tu movimiento via email o ayuda externa (Xfcc)}
menuText S CCResign "Abandonar" 0 {Abandona}
menuText S CCClaimDraw "Reclamar tablas" 0 \
  {Envía un movimiento y reclama tablas}
menuText S CCOfferDraw "Ofrecer tablas" 0 \
  {Envía un movimiento y ofrece tablas}
menuText S CCAcceptDraw "Aceptar tablas" 0 {Acepta un ofrecimiento de tablas}
menuText S CCNewMailGame "Nueva partida email..." 0 \
  {Empeza una nueva partida por email}
menuText S CCMailMove "Enviar jugada via email..." 0 \
  {Envía el movimiento via email al oponente}
menuText S CCGamePage "Página de la partida..." 0 \
  {Abre la partida desde el navegador}
menuText S CCEditCopy "Copiar lista de partidas a clipbase" 0 \
  {Copia las partidas como una lista CSV a Clipbase}


# Options menu:
menuText S Options "Opciones" 0
menuText S OptionsBoard "Tablero" 0 {Opciones sobre el aspecto del tablero}
menuText S OptionsColour "Color de fondo" 0 {Color de fondo por defecto}
menuText S OptionsBackColour "Fondo" 0 {Color del widget de texto predeterminado}
menuText S OptionsBackColourGlobal "Global" 0 {Color de fondo global}
menuText S OptionsMainLineColour "Flechas principales" 0 {Flechas principales}
menuText S OptionsVarLineColour "Flechas de variación" 0 {Flechas de variación}
menuText S OptionsEngineLineColour "Flechas del motor" 0 {Flechas del motor}
# ====== AI translated ======
menuText S OptionsArrows "Flechas" 0 {Opciones de flechas}
# ====== AI translated ======
menuText S OptionsArrowsWidth "Grosor" 0 {Grosor de las flechas del tablero}
# ====== AI translated ======
menuText S OptionsArrowsLength "Longitud" 0 {Longitud de las flechas del tablero}
# ====== AI translated ======
menuText S OptionsArrowsEngineColour "Flechas del motor" 12 {Opciones de las flechas del motor}
# ====== AI translated ======
menuText S OptionsArrowsEngineFixed "Color normal" 6 {Mejor flecha del motor en su color, las demás en gris}
# ====== AI translated ======
menuText S OptionsArrowsEngineRelative "Semáforo (relativo)" 10 {Colorear las flechas según la pérdida respecto a la mejor variante: verde, amarillo, naranja, rojo}
# ====== AI translated ======
menuText S OptionsArrowsEngineAbsolute "Semáforo (absoluto)" 10 {Colorear las flechas según la evaluación absoluta, como la barra de colores MultiPV}
# ====== AI translated ======
menuText S OptionsArrowsEngineChange "Cambiar color..." 0 {Elegir el color de las flechas del motor}
# ====== AI translated ======
menuText S OptionsArrowsEngineLabelsOff "Etiquetas: ninguna" 15 {Sin números en las flechas del motor}
# ====== AI translated ======
menuText S OptionsArrowsEngineLabelsPV "Etiquetas: orden" 11 {Mostrar el orden MultiPV en cada flecha del motor}
# ====== AI translated ======
menuText S OptionsArrowsEngineLabelsDiff "Etiquetas: diferencia" 11 {Mostrar en cada flecha la diferencia de evaluación con la mejor variante}
# ====== AI translated ======
menuText S OptionsArrowsEngineLabelsScore "Etiquetas: evaluación" 11 {Mostrar en cada flecha la evaluación del motor en décimas de peón}
# ====== AI translated ======
menuText S OptionsArrowsEngineThick "Flechas más gruesas para mejores variantes" 39 {Dibujar las mejores variantes con flechas más gruesas}
# ====== AI translated ======
menuText S OptionsRowColour "Filas" 2 {Color predeterminado de las filas del árbol y del libro}
menuText S OptionsHighlightColour "Resaltado" 0 {Color por defecto del texto resaltado}
menuText S OptionsSwitcherColour "Conmutador" 0 {Color del conmutador db predeterminado}
menuText S OptionsProgressColour "Barra de progreso" 0 {Color predeterminado de la barra de progreso}
menuText S OptionsScoreColour "Gráfico de puntuación" 0 {}
menuText S OptionsScoreBarColour "Gráfico de puntuación actual" 0 {}
menuText S OptionsNames "Mis Nombres de Jugador" 3 {Edita mis nombres de jugador}
menuText S OptionsExport "Exportación" 0 {Cambia las opciones de exportación de texto}
menuText S OptionsFonts "Fuentes" 0 {Cambia las fuentes}
menuText S OptionsFontsRegular "Habitual" 0 {Cambia la fuente habitual}
menuText S OptionsFontsMenu "Menú" 0 {Cambia la fuente del menú}
menuText S OptionsFontsSmall "Pequeña" 0 {Cambia la fuente pequeña}
menuText S OptionsFontsFixed "Fijada" 0 {Cambia la anchura fijada de la fuente}
menuText S OptionsEvalbar "Barra de evaluación" 0 {Opciones de la barra de evaluación}
menuText S OptionsGInfo "Información de la partida" 0 {Información de la partida}
menuText S OptionsFics "FICS" 0
menuText S OptionsFicsAuto "Autopromoción Reina" 0
menuText S OptionsFicsClk "Guarda los tiempos del reloj" 0
menuText S OptionsFicsColour "Color del texto" 0
menuText S OptionsFicsSize "Tamaño del Tablero" 0
menuText S OptionsFicsButtons "Botones de usuario" 0
menuText S OptionsFicsCommands "Comandos iniciales" 0
menuText S OptionsFicsNoRes "Sin resultados" 0
menuText S OptionsFicsNoReq "Sin respuesta" 0
menuText S OptionsFicsPremove "Permitir Pre-movimiento" 0
menuText S OptionsEvalMain "Tablero principal" 0
menuText S OptionsEvalBrowser "Navegadores de juego" 0
menuText S OptionsEvalFics "Tableros Fics" 0
menuText S OptionsEvalTime "Tiempo de evaluación" 0 {Tiempo para el análisis rápido}
# ====== AI translated ======
menuText S OptionsEvalScale "Escala" 1 {Escala de la barra de evaluación}
# ====== AI translated ======
menuText S OptionsEvalTicks "Mostrar marcas" 8
menuText S OptionsEvalLog  "Evaluación logarítmica" 0
menuText S OptionsLanguage "Lenguaje" 0 {Selecciona el lenguaje del menú}
menuText S OptionsMovesTranslatePieces "Traducir piezas" 0 {Traducir la primera letra de las piezas}
menuText S OptionsMovesHighlightLastMove "Resalta última jugada" 0 {Resalta la última jugada}
menuText S OptionsMovesHighlightLastMoveDisplay "Mostrar" 0 {Muestra la última jugada iluminada}
menuText S OptionsMovesHighlightLastMoveWidth "Ancho" 0 {Espesor de la línea}
menuText S OptionsMovesHighlightLastMoveColor "Select Color" 0 {Color de línea}
menuText S OptionsMovesColorSelected "Color de la casilla seleccionada" 0 {Color del movimiento}
menuText S OptionsMoves "Movimientos" 0 {Opciones de la entrada de movimientos}
menuText S OptionsMovesAsk "Preguntar antes de reemplazar movimientos" 0 \
  {Pregunta antes de sobreescribir cualquier movimiento existente}
menuText S OptionsMovesAnimate "Velocidad de la animación" 1 \
  {Pone el tiempo usado para animar las jugadas}
menuText S OptionsMovesDelay "Retardo del Automovimiento" 1 \
  {Pone el tiempo de demora para el modo de automovimiento}
menuText S OptionsMovesCoord "Entrada de movimientos coordinada" 0 \
  {Acepta entrada de movimientos en sistema "coordinado" ("g1f3")}
menuText S OptionsMovesSuggest "Mostrar movimientos sugeridos" 0 {Activa o desactiva la sugerencia de movimientos}
menuText S OptionsShowVarPopup "Mostrar ventana de variaciones" 0 {Activa/desactivar la ventana de variaciones}
menuText S OptionsMovesSpace "Añadir espacios detrás de número de jugada" 0 {Añadir espacios detrás del número de jugada}
menuText S OptionsMovesKey "Teclado inteligente" 0 \
{Activa/desactiva la función de autocompletado inteligente de movimientos con teclado}
menuText S OptionsMovesShowVarArrows "Mostrar flechas para las variaciones" 0 \
  {Activa/desactiva mostrar flechas para las variaciones}
menuText S OptionsNumbers "Formato de números" 11 {Selecciona el formato de números}
menuText S OptionsStartup "Inicio" 3 {Seleccionar ventanas a abrir al inicio}
menuText S OptionsTheme "Tema" 0 {Cambia el aspecto del interfaz}
menuText S OptionsWindows "Ventanas" 0 {Opciones de ventana}
menuText S OptionsWindowsIconify "Autominimizar" 4 \
  {Minimiza todas las ventanas cuando la ventana principal es minimizada}
menuText S OptionsWindowsRaise "Poner a la vista automáticamente" 0 \
  {Hace visibles ciertas ventanas (ej. barras de progreso) siempre que estén tapadas}
menuText S OptionsSounds "Sonidos" 2 {Configura el sonido del anuncio de las jugadas}
menuText S OptionsWindowsDock "Ventanas en dique" 0 {Ventanas en dique}
menuText S OptionsWindowsSaveLayout "Salvar disposición" 0 {Salva la disposición}
menuText S OptionsWindowsRestoreLayout "Restaurar disposición" 0 \
  {Restaura la disposición}
menuText S OptionsWindowsShowGameInfo "Mostrar información de la partida" 0 \
  {Muestrar información de la partida}
menuText S OptionsWindowsAutoLoadLayout "Autocargar primera disposición" 0 \
  {Autocarga la primera disposición al iniciar}
menuText S OptionsWindowsAutoResize "Ajustar tablero automáticamente" 0 {}
menuText S OptionsWindowsFullScreen "Pantalla completa" 0 {Activa la pantalla completa}
menuText S OptionsToolbar "Barra de Herramientas" 9 \
  {Muestra/oculta la barra de herramientas de la ventana principal}
menuText S OptionsECO "Cargar archivo ECO" 7 \
  {Cargar el archivo de clasificación ECO}
menuText S OptionsSpell "Cargar archivo de comprobación ortográfica" 11 \
  {Carga el archivo de comprobación ortográfica Scid}
menuText S OptionsTable "Directorio de Tablas de Finales" 10 \
  {Selecciona el directorio de finales; todas las TB de ese directorio serán usadas}
menuText S OptionsRecent "Archivos recientes" 0 \
  {Cambia el número de archivos recientes mostrados en el menú Archivo}
menuText S OptionsBooksDir "Carpeta de libros de Aperturas (Books)" 0 {Fija la carpeta de los libros de aperturas (Books)}
menuText S OptionsTacticsBasesDir "Carpeta de bases" 0 {Fija la carpeta de la base de entrenamiento táctico}
menuText S OptionsInformant "Configurar valores de información" 0
menuText S OptionsSave "Guardar opciones" 0 \
  "Guarda todas las opciones en el fichero $::optionsFile"

menuText S OptionsSaveBases "Guardar bases por defecto" 0

menuText S OptionsAutoSave "Autoguardar opciones al salir" 0 \
  {Guarda automáticamente todas las opciones cuando se sale de Scid}

# Help menu:
menuText S Help "Ayuda" 1
menuText S HelpContents "Contenidos" 0 {Show the help contents page}
menuText S HelpIndex "Indice" 0 {Muestra la página índice de la ayuda}
menuText S HelpGuide "Guía rápida" 0 {Muestra la página de la ayuda guía rápida}
menuText S HelpHints "Sugerencias" 1 {Muestra la página de la ayuda sugerencias}
menuText S HelpContact "Información de contacto" 15 \
  {Muestra la página de la ayuda de la información de contacto}
menuText S HelpTip "Sugerencia del día" 0 {Muestra una sugerencia para el uso de Scid}
menuText S HelpStartup "Ventana de inicio" 0 {Muestra la ventana de inicio}
menuText S HelpAbout "Acerca de Scid" 10 {Información acerca de Scid}

# Game info box popup menu:
menuText S GInfoHideNext "Ocultar siguiente movimiento" 0
menuText S GInfoShow "Lado a jugar" 0
menuText S GInfoCoords "Coordenadas" 0
menuText S GInfoMaterial "Mostrar valor del material" 0
menuText S GInfoFEN "Mostrar FEN" 8
menuText S GInfoMarks "Mostrar casillas y flechas coloreadas" 29
menuText S GInfoWrap "Dividir líneas largas" 0
menuText S GInfoFullComment "Mostrar comentarios completos" 8
menuText S GInfoPhotos "Mostrar fotos" 5
menuText S GInfoTBNothing "TBs: nada" 5
menuText S GInfoTBResult  "TBs: sólo resultado" 10
menuText S GInfoTBAll "TBs: resultado y mejor movimiento" 23
menuText S GInfoDelete "(No)Borrar esta partida" 4
menuText S GInfoMark "(No)Marcar esta partida" 4
menuText S GInfoMenuBar "Barra de Menús"  0
menuText S GInfoToolBar "Barra de Herramientas"  0
menuText S GInfoButtonBar "Botón de Barra"  0
menuText S GInfoStatusBar "Barra de Estado"  0
menuText S GInfoEvalBar "Barra de evaluación" 0

translate S FlipBoard {Girar el tablero}
translate S RaiseWindows {Aumentar ventanas}
translate S AutoPlay {Reproducción automática}
translate S TrialMode {Modo de prueba}

translate S KeepOpen {Mantener abierto después del inicio}
# ====== AI translated ======
translate S BigIcons {Iconos grandes}

# General buttons:
translate S Apply {Aplicar}
translate S Back {Atrás}
translate S Browse {Examinar}
translate S Cancel {Cancelar}
translate S Continue {Continuar}
translate S Clear {Limpiar}
translate S Close {Cerrar}
translate S Contents {Contenidos}
translate S Defaults {Por defecto}
translate S Delete {Borrar}
translate S Graph {Gráfico}
translate S Help {Ayuda}
translate S Import {Importar}
translate S Index {Índice}
translate S LoadGame {Cargar}
translate S BrowseGame {Examinar}
translate S MergeGame {Mezclar o fundir}
translate S MergeGames {Mezclar o fusionar partidas}
translate S Preview {Vista previa}
translate S Revert {Retroceder}
translate S Save {Guardar}
translate S DontSave {No guardar}
translate S Search {Buscar}
translate S Stop {Parar}
translate S Store {Almacenar}
translate S Update {Actualizar}
translate S ChangeOrient {Cambiar orientación de la ventana}
translate S ShowIcons {Mostrar iconos}
translate S ConfirmCopy {Confirmar Copia}
translate S None {Ninguno}
translate S First {Primera}
translate S Current {Actual}
translate S Last {Última}
translate S Font {Fuente}
translate S Change {Cambiar}
translate S Random {Aleatorio}

# General messages:
translate S game {partida}
translate S games {partidas}
translate S move {movimiento}
translate S moves {movimientos}
translate S all {todo}
translate S Yes {Sí}
translate S No {No}
translate S Both {Ambos}
translate S King {Rey}
translate S Queen {Dama}
translate S Rook {Torre}
translate S Bishop {Alfil}
translate S Knight {Caballo}
translate S Pawn {Peón}
translate S White {Blancas}
translate S Black {Negras}
translate S Player {Jugador}
translate S Rating {Elo}
translate S RatingDiff {Diferencia de Elo (Blancas - Negras)}
translate S AverageRating {Elo promedio}
translate S Event {Evento}
translate S Site {Lugar}
translate S Country {País}
translate S IgnoreColors {Ignorar colores}
translate S MatchEnd {Posición final}
translate S Date {Fecha}
translate S EventDate {Evento fecha}
translate S Decade {Década}
translate S Year {Año}
translate S Month {Mes}
translate S Months {enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre}
translate S Days {dom lun mar mié jue vie sáb}
translate S YearToToday {Último año hasta hoy}
translate S Result {Resultado}
translate S Round {Ronda}
translate S Length {Longitud}
translate S ECOCode {Código ECO}
translate S ECO {ECO}
translate S Deleted {Borrar}
translate S SearchResults {Buscar resultados}
translate S OpeningTheDatabase {Abriendo base de datos}
translate S Database {Base de datos}
translate S Filter {Filtro}
translate S Reset {Reiniciar}
translate S IgnoreCase {Ignorar el Asunto}
translate S noGames {No hay partidas}
translate S allGames {Todas las partidas}
translate S empty {vacía}
translate S clipbase {clipbase}
translate S score {puntuación}
translate S Start {Principio}
translate S StartPos {Posición inicial}
translate S Total {Total}
translate S readonly {sólo lectura}
translate S altered {alterado}
translate S tagsDescript {Etiquetas adicionales (p.e.: Annotator "Anand")}
translate S prevTags {Usar el anterior}
translate S value {Valor}

# Standard error messages:
translate S ErrNotOpen {Esta base de datos no está abierta.}
translate S ErrReadOnly {Esta base de datos es de sólo lectura; no puede ser cambiada.}
translate S ErrSearchInterrupted {La búsqueda se interrumpió; los resultados son incompletos.}

# Game information:
translate S twin {doble}
translate S deleted {borradas}
translate S comment {comentario}
translate S hidden {oculto}
translate S LastMove {Último movimiento}
translate S NextMove {Siguiente}
translate S GameStart {Inicio de partida}
translate S LineStart {Inicio de línea}
translate S GameEnd {Fin de partida}
translate S LineEnd {Fin de línea}

# Player information:
translate S PInfoAll {Todas las partidas}
translate S PInfoFilter {Las partidas filtradas}
translate S PInfoAgainst {Resultados contra}
translate S PInfoMostWhite {Aperturas más comunes con Blancas}
translate S PInfoMostBlack {Aperturas más comunes con Negras}
translate S PInfoRating {Historial de clasificación}
translate S PInfoBio {Biografía}
translate S PInfoEditRatings {Editar ELOs}
translate S PinfoEditName {Editar nombre}
translate S PinfoLookupName {Buscar nombre}

# Tablebase information:
translate S Draw {Tablas}
translate S stalemate {rey ahogado}
translate S checkmate {mate}
translate S withAllMoves {con todos los movimientos}
translate S withAllButOneMove {con todos los movimientos excepto uno}
translate S with {con}
translate S only {sólo}
translate S lose {formas de perder}
translate S loses {hace perder}
translate S allOthersLose {todos los demás hacen perder}
translate S matesIn {mate en}
translate S longest {el mate más largo}
translate S WinningMoves {Movimientos ganadores}
translate S DrawingMoves {Movimientos para tablas}
translate S LosingMoves {Movimientos perdedores}
translate S UnknownMoves {Movimientos de resultado desconocido}

# Tip of the day:
translate S Tip {Sugerencia}
translate S TipAtStartup {Sugerencia al iniciar}

# Tree window menus:
menuText S TreeFile "Archivo" 0
menuText S TreeFileFillWithBase "Rellenar caché con base" 0 \
  {Rellena el archivo caché con todas las partidas de la base actual}
menuText S TreeFileFillWithGame "Rellenar caché con partida" 0 \
  {Rellena el fichero caché con movimientos de la partida actual en la base actual}
menuText S TreeFileCacheInfo "Información de caché" 0 \
  {Información y uso del caché}
menuText S TreeFileSave "Guardar archivo caché" 0 \
  {Guarda el archivo caché del árbol (.stc)}
menuText S TreeFileFill "Construir archivo caché" 2 \
  {Construye archivo caché con posiciones de apertura comunes}
menuText S TreeFileBest "Lista de mejores partidas" 9 \
  {Muestra la lista del árbol de mejores partidas}
menuText S TreeFileGraph "Gráfico" 0 \
  {Muestra el gráfico para esta rama del árbol}
menuText S TreeFileCopy "Copiar texto del árbol al portapapeles" 1 \
  {Copia texto del árbol al portapapeles}
menuText S TreeFileClose "Cerrar ventana del árbol" 0 \
  {Cerra ventana del árbol}
menuText S TreeMask "Máscara" 0
menuText S TreeMaskNew "Nuevo" 0 {Nueva máscara}
menuText S TreeMaskOpen "Abrir" 0 {Abre máscara}
menuText S TreeMaskOpenRecent "Abrir reciente" 0 {Abre máscara reciente}
menuText S TreeMaskSave "Salvar" 0 {Salva máscara}
menuText S TreeMaskClose "Cerrar" 0 {Cierra máscara}
menuText S TreeMaskFillWithLine "Llenar con línea" 0 {Llena máscara con con todos los movimientos previos}
menuText S TreeMaskFillWithGame "Llenar con partida" 0 \
  {Llena máscara con partida}
menuText S TreeMaskFillWithBase "Llenar con base" 0 \
  {Llena máscara con todas las partidas de la base}
menuText S TreeMaskInfo "Info" 0 {Muestra estadísticas para la máscara actual}
menuText S TreeMaskDisplay "Mostrar mapa de la máscara" 0 \
  {Muestra máscara en forma de árbol}
menuText S TreeMaskSearch "Buscar" 0 {Busca en máscara actual}
menuText S TreeSort "Ordenar" 0
menuText S TreeSortAlpha "Alfabéticamente" 0
menuText S TreeSortECO "Por código ECO" 11
menuText S TreeSortFreq "Por frecuencia" 4
menuText S TreeSortScore "Por puntuación" 4
menuText S TreeOpt "Opciones" 1
menuText S TreeOptSlowmode "Modo Lento" 0 \
  {Movimiento lento para actualizaciones (alta calidad)}
menuText S TreeOptFastmode "Modo Rápido" 0 \
  {Movimiento rápido para actualizaciones (no transpone movimientos)}
menuText S TreeOptFastAndSlowmode "Modo rápido y lento" 0 \
  {Movimiento rápido y modo lento para actualizaciones}
# ====== AI translated ======
menuText S TreeOptMultiCore "Usar varios núcleos" 12 {Calcular el árbol con varios núcleos de CPU}
menuText S TreeOptStartStop "Auto actualizado" 0 \
  {Actualizado automático de la ventana del árbol}
menuText S TreeOptLock "Bloquear" 1 \
  {Bloquea/desbloquea el árbol de la base de datos actual}
menuText S TreeOptTraining "Entrenamiento" 2 \
  {Activa/desactiva el modo de entrenamiento de árbol}
menuText S TreeOptShort "Pantalla corta" 0 {No mostrar información de ELO}
menuText S TreeOptAutosave "Autoguardar archivo caché" 0 \
  {Guarda automáticamente el archivo caché cuando se cierra la ventana de árbol}
menuText S TreeOptAutomask "Carga automática de máscara" 0 "Carga automática de máscara con un arbol abierto."
menuText S TreeOptCacheSize "Tamaño de caché" 0 {Fija el tamaño del caché}
menuText S TreeOptShowBar "Mostrar barra de progreso" 0 "Mostrar barra de progreso del árbol"
menuText S TreeOptShowFrame "Mostrar barra de botones" 0 "Muestra la barra de botones."
menuText S TreeOptSmallFont "Usar fuente personalizada" 0 "Usa font_Small para el listado del juego."
menuText S TreeOptSortBest "Ordenar mejores partidas" 0 "Ordenar mejores partidas por ELO."
menuText S TreeHelp "Ayuda" 1
menuText S TreeHelpTree "Ayuda del árbol" 4
menuText S TreeHelpIndex "Índice de la ayuda" 0

translate S Training {Entrenamiento}
translate S LockTree {Bloquear}
translate S TreeLocked {Bloqueado}
translate S TreeBest {Mejor}
translate S TreeBestGames {Mejores partidas del árbol}
translate S TreeAdjust {Ajustar filtro}
# Note: the next message is the tree window title row. After editing it,
# check the tree window to make sure it lines up with the actual columns.
translate S TreeTitleRow {    Movim.    Frecuencia   Puntu. Tablas AvElo Perf AvAño ECO}
translate S TreeTitleRowShort {    Movim.    Frecuencia   Puntu. Tablas}
translate S TreeTotal: {TOTAL:}
translate S DoYouWantToSaveFirst {Quieres salvar primero}
translate S AddToMask {Añadir a máscara}
translate S RemoveFromMask {Elimina desde la máscara}
translate S AddThisMoveToMask {Añadir este movimiento a la máscara}
translate S SearchMask {Buscar en máscara}
translate S DisplayMask {Mostrar máscara}
translate S MaskShowMarkers "Mostrar marcadores"
translate S MaskShowToolTips {Mostrar ayudas}
translate S Nag {Código de regaño}
translate S Marker {Marcador}
translate S Include {Incluir}
translate S Exclude {Excluir}
translate S MainLine {Línea principal}
translate S Bookmark {Favorito}
translate S NewLine {Línea nueva}
translate S ToBeVerified {Para ser verificado}
translate S ToTrain {Para entrenar}
translate S Dubious {Dudoso}
translate S ToRemove {Para quitar}
translate S NoMarker {Sin marcador}
translate S ColorMarker {Color}
translate S WhiteMark {Blanco}
translate S GreenMark {Verde}
translate S YellowMark {Amarillo}
translate S BlueMark {Azul}
translate S RedMark {Rojo}
translate S CommentMove {Comentar movimiento}
translate S CommentPosition {Comentar posición}
translate S AddMoveToMaskFirst {Añadir primero el movimiento a la máscara}
translate S OpenAMaskFileFirst {Abrir primero un fichero de máscara}
translate S positions {posiciones}
translate S Moves {Jugadas}

# Finder window:
menuText S FinderFile "Archivo" 0
menuText S FinderFileSubdirs "Mirar en subdirectorios" 0
menuText S FinderFileClose "Cierra visor de archivos" 0
menuText S FinderSort "Ordenar" 0
menuText S FinderSortType "Tipo" 0
menuText S FinderSortSize "Tamaño" 0
menuText S FinderSortMod "Modificado" 0
menuText S FinderSortName "Nombre" 0
menuText S FinderSortPath "Camino" 0
menuText S FinderTypes "Tipos" 0
menuText S FinderTypesScid "Bases de datos Scid" 0
menuText S FinderTypesOld "Bases de datos Scid en antiguo formato" 12
menuText S FinderTypesPGN "Archivos PGN" 9
menuText S FinderTypesEPD "Archivos EPD (libro)" 0
menuText S FinderHelp "Ayuda" 1
menuText S FinderHelpFinder "Ayuda del visor de archivos" 0
menuText S FinderHelpIndex "Indice de la ayuda" 0
translate S FileFinder {Visor de Archivos}
translate S FinderDir {Directorio}
translate S FinderDirs {Directorios}
translate S FinderFiles {Archivos}
translate S FinderUpDir {arriba}
translate S FinderCtxOpen {Abrir}
translate S FinderCtxBackup {Copia de seguridad (Backup)}
translate S FinderCtxCopy {Copia}
translate S FinderCtxMove {Jugada}
translate S FinderCtxDelete {Borrar}
translate S FinderCtxRename {Renombra}
translate S FinderDirOpen {Abrir directorio}

# Player finder:
menuText S PListFile "Archivo" 0
menuText S PListFileUpdate "Actualizar" 0
menuText S PListFileClose "Cierra el buscador de jugadores" 0
menuText S PListSort "Ordenar" 0
menuText S PListSortName "Nombre" 0
menuText S PListSortElo "Elo" 0
menuText S PListSortGames "Partidas" 0
menuText S PListSortOldest "Más antiguo" 10
menuText S PListSortNewest "Más nuevo" 4
menuText S PListSortCountry "País" 0

# Tournament finder:
menuText S TmtFile "Archivo" 0
menuText S TmtFileUpdate "Actualizar" 0
menuText S TmtFileClose "Cierra el visor de torneos" 0
menuText S TmtSort "Ordenar" 0
menuText S TmtSortDate "Fecha" 0
menuText S TmtSortPlayers "Jugadores" 0
menuText S TmtSortGames "Partidas" 0
menuText S TmtSortElo "Elo" 0
menuText S TmtSortSite "Lugar" 0
menuText S TmtSortEvent "Evento" 1
menuText S TmtSortWinner "Ganador" 0
translate S TmtLimit "Límite de lista"
translate S TmtMeanElo "Media de Elo inferior"
translate S TmtNone "No se han encontrado torneos concordantes."

# Graph windows:
menuText S GraphFile "Archivo" 0
menuText S GraphFileColor "Guardar como postscript (color)" 8
menuText S GraphFileGrey "Guardar como postscript (escala de grises)" 8
# ====== AI translated ======
menuText S GraphFilePreview "Añadir las evaluaciones de la vista previa a la partida" 0
menuText S GraphFileClose "Cerrar ventana" 0
menuText S GraphOptions "Opciones" 0
menuText S GraphOptionsWhite "Blancas" 0
menuText S GraphOptionsBlack "Negras" 0
menuText S GraphOptionsDots "Mostrar puntos" 0
# ====== AI translated ======
menuText S GraphOptionsSpelling "Elo del archivo de ortografía" 0
menuText S GraphOptionsBar "Destacar movimiento actual" 0
# ====== AI translated ======
menuText S GraphOptionsLine "Evaluar la jugada actual" 1
menuText S GraphOptionsBoth "Ambos" 0
menuText S GraphOptionsPInfo "Información jugador" 0
translate S GraphFilterTitle "Filtro gráfico: frecuencia por 1000 partidas"
translate S GraphAbsFilterTitle "Filtro gráfico: frecuencia de las partidas"
translate S ConfigureFilter {Configurar Eje-X para Año, Rating y Movimientos}
translate S FilterEstimate "Estimar"
translate S TitleFilterGraph "Scid: filtro gráfico"

# Analysis window:
translate S AddVariation {Añadir variación}
translate S AddAllVariations {Añadir todas las variaciones}
translate S AddMove {Añadir movimiento}
translate S Annotate {Anotar}
translate S ShowAnalysisBoard {Mostrar tablero de análisis}
translate S ShowInfo {Muestra info del motor}
translate S FinishGame {Finalizar partida}
translate S StopEngine {Parar motor}
translate S StartEngine {Iniciar motor}
translate S ExcludeMove {Excluir movimiento}
translate S LockEngine {Bloquea motor en posición actual}
translate S AnalysisCommand {Dirección de análisis}
translate S PreviousChoices {Elección previa}
translate S AnnotateTime {Segundos por movimiento}
translate S AnnotateWhich {¿Qué Lado?}
translate S AnnotateAll {Movimientos de ambos Lados}
translate S AnnotateAllMoves {Todos los movimientos}
translate S AnnotateWhite {Sólo movimientos de las blancas}
translate S AnnotateBlack {Sólo movimientos de las negras}
translate S AnnotateNotBest {Cuando el movimiento no es el mejor}
translate S AnnotateBlundersOnly {Cuando el movimiento es un disparate}
translate S BlundersNotBest {Fallo/No Mejor}
translate S AnnotateTitle {Configurar anotación}
translate S AnnotateMissedMates {Mates omitidos/más cortos}
translate S AnnotateEnd {Al final del juego}
translate S BlundersThreshold {(Umbral)}
translate S ScoreFormat {Formato de puntuación}
translate S CutOff {Corte}
translate S LowPriority {Baja prioridad del procesador}
translate S LogEngines {Tamaño del registro}
translate S LogName {Añadir nombre}
translate S MaxPly {Plies máximos}
translate S ClickHereToSeeMoves {Click aquí para ver movimientos}
translate S ConfigureInformant {Configurar informaciones}
translate S Informant!? {Movimiento interesante}
translate S Informant? {Movimiento malo}
translate S Informant?? {Desastroso}
translate S Informant?! {Movimiento dudoso}
translate S Informant+= {Blancas tienen una ligera ventaja}
translate S Informant+/- {Blancas tienen ventaja}
translate S Informant+- {Blancas tienen una ventaja decisiva}
translate S Informant++- {La partida es considerada ganada}
translate S Book {Libro}
translate S OtherBook {Otros movimientos}
translate S Alphabetical {Alfabético}
translate S TwoBooks {Dos libros}

# Analysis Engine open dialog:
translate S EngineList {Lista de motores de análisis}
translate S EngineKey {Tecla}
translate S EngineType {Protocolo}
translate S EngineName {Nombre}
translate S EngineCmd {Orden}
translate S EngineArgs {Parámetros}
translate S EngineDir {Directorio}
translate S EngineElo {Elo}
translate S EngineTime {Fecha}
translate S EngineNew {Nuevo}
translate S EngineEdit {Editar}
translate S EngineRequired {Los campos en negrita son obligatorios; los demás opcionales}

# Stats window menus:
menuText S StatsFile "Archivo" 0
menuText S StatsFilePrint "Imprimir en Archivo" 0
menuText S StatsFileClose "Cerrar ventana" 0
menuText S StatsOpt "Opciones" 0

# PGN window menus:
menuText S PgnFile "PGN" 0
menuText S PgnFileCopy "Copiar partida al portapapeles" 0
menuText S PgnFilePrint "Salvar partida como" 0
menuText S PgnFileClose "Cerrar" 10
menuText S PgnOpt "Opciones" 0
menuText S PgnOptColor "Color de la presentación" 0
menuText S PgnOptShort "Ordenar Cabecera" 6
menuText S PgnOptSymbols "Anotaciones simbólicas" 1
menuText S PgnOptIndentC "Sangría en comentarios" 0
menuText S PgnOptIndentV "Sangría en variaciones" 7
menuText S PgnOptColumn "Estilo de columna (un movimiento por línea)" 1
menuText S PgnOptSpace "Espacio después de números de movimiento" 18
menuText S PgnOptStripMarks "Ocultar códigos de casilla/flecha" 1
menuText S PgnOptCenter "Jugada actual en el centro" 0
menuText S PgnOptChess "Piezas de ajedrez" 0
menuText S PgnOptScrollbar "Barra de desplazamiento" 0
menuText S PgnOptBoldMainLine "Línea principal en negrita" 4
menuText S PgnColor "Colores" 1
menuText S PgnColorHeader "Encabezamiento..." 0
menuText S PgnColorAnno "Anotaciones..." 0
menuText S PgnColorComments "Comentarios..." 0
menuText S PgnColorVars "Variaciones..." 0
menuText S PgnColorBackground "Fondo..." 0
menuText S PgnColorMain "Línea principal..." 0
menuText S PgnColorCurrent "Color de fondo del movimiento actual..." 1
menuText S PgnColorNextMove "Color de fondo del próximo movimiento..." 0
menuText S PgnHelp "Ayuda" 1
menuText S PgnHelpPgn "Ayuda de PGN" 9
menuText S PgnHelpIndex "Indice de la ayuda" 0
translate S PgnWindowTitle {Planilla - partida %u}

# Crosstable window menus:
menuText S CrosstabFile "Archivo" 0
menuText S CrosstabFileText "Salvar como texto" 8
menuText S CrosstabFileHtml "Salvar como HTML" 8
menuText S CrosstabFileLaTeX "Salvar como LaTeX" 8
menuText S CrosstabFileClose "Cerrar ventana de tabla cruzada" 0
menuText S CrosstabEdit "Editar" 0
menuText S CrosstabEditEvent "Evento" 0
menuText S CrosstabEditSite "Lugar" 0
menuText S CrosstabEditDate "Fecha" 0
menuText S CrosstabOpt "Opciones" 0
menuText S CrosstabOptColorPlain "Texto simple" 0
menuText S CrosstabOptColorHyper "Hipertexto" 0
menuText S CrosstabOptTieWin "Desempate por victorias" 1
menuText S CrosstabOptTieHead "Desempate por head-to-head" 1
menuText S CrosstabOptThreeWin "3 Puntos por victoria" 1
menuText S CrosstabOptAges "Edad en años" 1
menuText S CrosstabOptNats "Nacionalidades" 0
menuText S CrosstabOptTallies "Ganadas/Perdidas/tablas" 0
menuText S CrosstabOptRatings "Elo" 0
menuText S CrosstabOptTitles "Títulos" 0
menuText S CrosstabOptBreaks "Puntuaciones de desempate" 0
menuText S CrosstabOptDeleted "Incluir partidas borradas" 17
menuText S CrosstabOptColors "Colores (sólo en tabla de Suizos)" 0
menuText S CrosstabOptColorRows "Filas de color" 0
menuText S CrosstabOptRowsColor "Filas de tabla cruzada" 0 {Color predeterminado de fila de tabla cruzada}
menuText S CrosstabOptColumnNumbers "Columnas numeradas (sólo en tabla todos contra todos)" 11
menuText S CrosstabOptGroup "Grupos de clasificación" 0
menuText S CrosstabSort "Ordenar" 0
menuText S CrosstabSortName "Por nombre" 4
menuText S CrosstabSortRating "Por Elo" 4
menuText S CrosstabSortScore "Por puntuación" 4
menuText S CrosstabSortCountry "País" 4
menuText S CrosstabType "Sistema" 0
menuText S CrosstabTypeAll "Todos Contra Todos" 0
menuText S CrosstabTypeSwiss "Suizo" 0
menuText S CrosstabTypeKnockout "Rondas" 0
menuText S CrosstabTypeAuto "Auto" 0
menuText S CrosstabHelp "Ayuda" 1
menuText S CrosstabHelpCross "Ayuda de tabla cruzada" 9
menuText S CrosstabHelpIndex "Indice de la ayuda" 0
translate S SetFilter {Poner filtro}
translate S AddToFilter {Añadir al filtro}
translate S Swiss {Suizo}
translate S Category {Categoría}

# Opening report window menus:
menuText S OprepFile "Archivo" 0
menuText S OprepFileText "Imprimir en texto" 9
menuText S OprepFileHtml "Imprimir en HTML..." 9
menuText S OprepFileLaTeX "Imprimir en LaTeX..." 9
menuText S OprepFileOptions "Opciones" 0
menuText S OprepFileClose "Cerrar ventana del informe de la apertura" 0
menuText S OprepFavorites "Favoritos" 1
menuText S OprepFavoritesAdd "Añadir informe" 0
menuText S OprepFavoritesEdit "Editar informe favorito" 0
menuText S OprepFavoritesGenerate "Generar informe" 0
menuText S OprepHelp "Ayuda" 1
menuText S OprepHelpReport "Ayuda del informe de la apertura" 11
menuText S OprepHelpIndex "Índice de la ayuda" 0
menuText S EnableWheelmouse {Activar rueda del ratón } 0

# Header search:
translate S HeaderSearch {Búsqueda por encabezamiento}
translate S EndSideToMove {Bando a mover al final de la partida}
translate S GamesWithNoECO {¿Partidas sin ECO?}
translate S GameLength {Duración:}
translate S FindGamesWith {Encontrar partidas con}
translate S StdStart {Inicio estándar}
translate S Promotions {Promociones}
translate S UnderPromo {Bajo promoción}
translate S Comments {Comentarios}
translate S Variations {Variaciones}
translate S Annotations {Anotaciones}
translate S DeleteFlag {Señal de borrado}
translate S WhiteOpFlag {Apertura de las blancas}
translate S BlackOpFlag {Apertura de las negras}
translate S MiddlegameFlag {Mediojuego}
translate S EndgameFlag {Finales}
translate S NoveltyFlag {Novedad}
translate S PawnFlag {Estructura de peones}
translate S TacticsFlag {Tácticas}
translate S QsideFlag {Juego del lado de dama}
translate S KsideFlag {Juego del lado de rey}
translate S BrilliancyFlag {Genialidad}
translate S BlunderFlag {Error}
translate S UserFlag {Usuario}
translate S PgnContains {PGN contiene texto}
translate S PreComment {Comentario previo al juego}
translate S PostComment {Fin del comentario}

# Game list window:
translate S GlistNumber {Número}
translate S GlistWhite {Blancas}
translate S GlistBlack {Negras}
translate S GlistWElo {B-Elo}
translate S GlistBElo {N-Elo}
translate S GlistEvent {Evento}
translate S GlistSite {Lugar}
translate S GlistRound {Ronda}
translate S GlistDate {Fecha}
translate S GlistYear {Año}
translate S GlistEventDate {Evento-Fecha}
translate S GlistResult {Resultado}
translate S GlistLength {Longitud}
translate S GlistCountry {País}
translate S GlistECO {ECO}
translate S GlistOpening {Movimientos}
translate S GlistEndMaterial {Material final}
translate S GlistDeleted {Borrado}
translate S GlistFlags {Señal}
translate S GlistVariations {Variaciones}
translate S GlistComments {Comentarios}
translate S GlistAnnos {Anotaciones}
translate S GlistStart {Inicio}
translate S GlistGameNumber {Número de partida}
translate S GlistFindText {Encontrar texto}
translate S GlistMoveField {Movimiento}
translate S GlistEditField {Configurar}
translate S GlistAddField {Añadir}
translate S GlistDeleteField {Borrar}
translate S GlistColor {Color}
translate S GlistSort {Ordenar base de datos}
translate S GlistRemoveThisGameFromFilter  {Oculta esta partida}
translate S GlistRemoveGameAndAboveFromFilter  {Oculta partidas por encima}
translate S GlistRemoveGameAndBelowFromFilter  {Oculta partidas por debajo}
translate S GlistDeleteGame {Elimina/Recupera esta partida de la base}
translate S GlistDeleteAllGames {Elimina todas las partidas de la base que aparecen en el filtro}
translate S GlistUndeleteAllGames {Recupera todas las partidas borradas de la base que aparecen en el filtro}
translate S GlistAlignL {Alinear a la izquierda}
translate S GlistAlignR {Alinear a la derecha}
translate S GlistAlignC {Alinear al centro}
translate S GlistMoveFieldUp {Mover arriba}
translate S GlistMoveFieldDown {Mover abajo}
translate S GlistMoveFieldFirst {Mover al principio}
translate S GlistMoveFieldLast {Mover al final}
translate S GlistMoveFieldN {Mover a N}

# Maintenance window:
translate S DatabaseName {Nombre de la base:}
translate S TypeIcon {Tipo de icono}
translate S NumOfGames {Partidas:}
translate S NumDeletedGames {Partidas borradas:}
translate S NumFilterGames {Partidas en el filtro:}
translate S YearRange {Rango de años:}
translate S RatingRange {Rango de Elo:}
translate S Description {Descripción}
translate S Flag {Señal}
translate S CustomFlags {Señales personalizadas}
translate S DeleteCurrent {Borrar partida actual}
translate S DeleteFilter {Borrar partidas filtradas}
translate S DeleteAll {Borrar todas las partidas}
translate S UndeleteCurrent {No borrar partida actual}
translate S UndeleteFilter {No borrar partidas filtradas}
translate S UndeleteAll {No borrar todas las partidas}
translate S DeleteTwins {Borrar partidas dobles}
translate S MarkCurrent {Marcar partida actual}
translate S MarkFilter {Marcar partidas filtradas}
translate S MarkAll {Marcar todas las partidas}
translate S UnmarkCurrent {No marcar partida actual}
translate S UnmarkFilter {No marcar partidas filtradas}
translate S UnmarkAll {No marcar todas las partidas}
translate S Spellchecking {Revisión ortográfica}
translate S MakeCorrections {Hacer Correcciones}
translate S Ambiguous {Ambiguo}
translate S Surnames {Apellidos}
translate S Players {Jugadores}
translate S Events {Eventos}
translate S Sites {Lugares}
translate S Rounds {Rondas}
translate S DatabaseOps {Operaciones con la base de datos}
translate S ReclassifyGames {Reclasificar partidas por ECO...}
translate S CompactDatabase {Compactar base de datos}
translate S SortDatabase {Ordenar base de datos}
translate S AddEloRatings {Añadir clasificación Elo}
translate S AutoloadGame {Autocargar partida}
translate S StripTags {Etiquetas extra}
translate S StripTag {Quitar etiquetas}
translate S AddTag {Añadir etiqueta}
translate S CheckGames {Revisar partidas}
translate S Cleaner {MultiHerramienta}
translate S CleanerHelp {
Scid ejecutará, en la actual base de datos, todas las acciones de mantenimiento que selecciones de la siguiente lista.

Se aplicará el estado actual en la clasificación ECO y el diálogo de borrado de dobles si seleccionas esas funciones.
}
translate S CleanerConfirm {
¡Una vez que la MultiHerramienta de mantenimiento se inicia no puede ser interrumpida!

Esto puede tomar mucho tiempo en una base de datos grande, dependiendo de las funciones que hayas seleccionado y su estado actual.

¿Estás seguro de querer comenzar las funciones de mantenimiento que has seleccionado?
}
translate S TwinCheckUndelete {Pulsar "u" para no borrar ninguna (undelete)}
translate S TwinCheckprevPair {Pareja previa}
translate S TwinChecknextPair {Próxima Pareja}
translate S TwinChecker {Scid: Verificar partidas dobles}
translate S TwinCheckTournament {Partidas en torneo:}
translate S TwinCheckNoTwin {No doble  }
translate S TwinCheckNoTwinfound {No fueron detectados dobles para esta partida.\nto mostrar dobles usando esta ventana debes usar la función "Borrar partidas dobles" }
translate S TwinCheckTag {Compartir etiquetas...}
translate S TwinCheckFound1 {Scid encontró $result partidas dobles}
translate S TwinCheckFound2 {y pone pone sus banderas de borrado}
translate S TwinCheckNoDelete {No hay partidas en esta base para borrar.}
translate S TwinCriteria1 {Tus parámetros para encontrar partidas dobles potencialmente pueden causar partidas no-dobles con movimientos similares a ser marcadas como dobles.}
translate S TwinCriteria2 {Es recomendable que en caso de eligir  "No" para "algunos movimientos", se eleja "Sí"  para los parámetros colores, eventos, lugar, ronda, año y mes.\n¿Quiere continuar y borrar partidas dobles en cualquier caso?}
translate S TwinCriteria3 {Es recomendable especificar "Sí" para al menos dos parámetros de "mismo lugar", "misma ronda" y "mismo año".\n¿Quiere continuar y borrar dobles en todo caso?}
translate S TwinCriteriaConfirm {Scid: Confirmar parámetros para partidas dobles}
translate S TwinChangeTag "Cambiar las siguientes etiquetas de las:\n\n partidas"
translate S AllocRatingDescription "Este comando usará el actual fichero SpellCheck para añadir  puntuaciones ELO y partidas en esta base. En el caso de que un jugador no tenga puntuación pero la tenga en el fichero  spellcheck, su puntuación será añadida."
translate S RatingOverride "¿Sobreescribir puntuaciones existentes no nulas?"
translate S AddRatings "Añadir puntuaciones a:"
translate S AddedRatings {Scid añadió $r puntuaciones Elo en $g partidas.}
translate S NewSubmenu "Nuevo submenú"

# Comment editor:
translate S AnnotationSymbols  {Símbolos de anotación:}
translate S Comment {Comentario:}
translate S InsertMark {Insertar marca}
translate S InsertMarkHelp {
Insertar/quitar marca: Selecciona color, tipo, casilla.
Insertar/quitar flecha: Botón derecho sobre dos casillas.
}

# Nag buttons in comment editor:
translate S GoodMove {Buena jugada}
translate S PoorMove {Mala jugada}
translate S ExcellentMove {Jugada excelente}
translate S Blunder {Error}
translate S InterestingMove {Jugada interesante}
translate S DubiousMove {Jugada dudosa}
translate S WhiteDecisiveAdvantage {Las blancas tienen decisiva ventaja}
translate S BlackDecisiveAdvantage {Las negras tienen decisiva ventaja}
translate S WhiteClearAdvantage {Las blancas tienen clara ventaja}
translate S BlackClearAdvantage {Las negras tienen clara ventaja}
translate S WhiteSlightAdvantage {Las blancas tienen ligera ventaja}
translate S BlackSlightAdvantage {Las negras tienen ligera ventaja}
translate S Equality {Igualdad}
translate S Unclear {Incierto}
translate S Diagram {Diagrama}

# Board search:
translate S BoardSearch {Tablero de búsqueda}
translate S FilterOperation {Operación en filtro actual:}
translate S FilterAnd {Y (Restringir filtro)}
translate S FilterOr {O (Añadir al filtro)}

# Benigno
translate S FilterIgnore {IGNORAR (Reiniciar el filtro)}

translate S SearchType {Tipo de búsqueda}
translate S SearchBoardExact {Posición exacta (todas las piezas en las mismas casillas)}
translate S SearchBoardPawns {Peones (igual material, todos los peones en las mismas casillas)}
translate S SearchBoardFiles {Columnas (igual material, todos los peones en las mismas columnas)}
translate S SearchBoardAny {Cualquiera (igual material, peones y piezas en cualquier parte)}
translate S SearchInRefDatabase {Búsqueda en la base de referencia}
translate S LookInVars {Mirar en variaciones}
translate S CQLLabel {Búsqueda CQL}
translate S CQLComments {Permite comentarios}
translate S CQLStrip {Quita comentarios de la partida}
# ====== AI translated ======
translate S CQLTabMates {Mates y táctica}
# ====== AI translated ======
translate S CQLTabEndings {Finales y material}
# ====== AI translated ======
translate S CQLChecks {Jaques y promoción}
# ====== AI translated ======
translate S CQLPassed {Peones pasados}
# ====== AI translated ======
translate S CQLWeakPawns {Debilidades de peones}
# ====== AI translated ======
translate S CQLHeavy {Torres y damas}
# ====== AI translated ======
translate S CQLMinor {Piezas menores}
# ====== AI translated ======
translate S CQLKing {Rey y enroque}
# ====== AI translated ======
translate S CQLEndType {Mismas piezas}
# ====== AI translated ======
translate S CQLMaterial {Material}
# ====== AI translated ======
translate S CQLSpecial {Finales teóricos}
# ====== AI translated ======
translate S CQLClear {Desmarcar todo}
# ====== AI translated ======
translate S CQLSearching {Buscando:}
# ====== AI translated ======
translate S CQLAnd {Y}
# ====== AI translated ======
translate S CQLEmpty {Marque primero un bloque o escriba una consulta CQL}
# ====== AI translated ======
translate S CQLFound {Encontrado hasta ahora:}
# ====== AI translated ======
translate S CQLWhiteOnly {Solo blancas}
# ====== AI translated ======
translate S CQLOwnQuery {Consulta CQL propia}
# ====== AI translated ======
translate S CQLMates {Mates}
# ====== AI translated ======
translate S CQLTactics {Táctica}
# ====== AI translated ======
translate S CQLPawns {Peones}
# ====== AI translated ======
translate S CQLPieces {Piezas}
# ====== AI translated ======
translate S CQLBothColours {Ambos colores}
# ====== AI translated ======
translate S CQLMoves {Jugadas}
# ====== AI translated ======
translate S CQLTabGame {Partida}
# ====== AI translated ======
translate S CQLResult {Resultado}
# ====== AI translated ======
translate S CQLToMove {Posición}
# ====== AI translated ======
translate S CQLPlayers {Jugadores y año}
# ====== AI translated ======
translate S CQLMateBy {Mate con}
# ====== AI translated ======
translate S CQLPawnFork {Horquilla de peón}
# ====== AI translated ======
translate S CQLPinOnQueen {Clavada contra la dama}
# ====== AI translated ======
translate S CQLPromotion {Promoción}
# ====== AI translated ======
translate S CQLProtectedPassed {Peón pasado protegido en la fila}
# ====== AI translated ======
translate S CQLDoubledPawns {Peones doblados en la columna}
# ====== AI translated ======
translate S CQLBlockedIQP {Peón aislado bloqueado (Cd5)}
# ====== AI translated ======
translate S CQLRooksOnRank {Dos torres en la fila}
# ====== AI translated ======
translate S CQLDoubledRooks {Torres dobladas}
# ====== AI translated ======
translate S CQLRookOpenFile {Torre en columna abierta}
# ====== AI translated ======
translate S CQLBishopPair {Pareja de alfiles vs A+C}
# ====== AI translated ======
translate S CQLKingInCentre {Rey en el centro desde la jugada}
# ====== AI translated ======
translate S CQLKnightEnding {Final de caballos (C vs C)}
# ====== AI translated ======
translate S CQLBishopEnding {Final de alfiles (A vs A)}
# ====== AI translated ======
translate S CQLMaterialPlus {Material de más por}
# ====== AI translated ======
translate S CQLExchangeUp {Calidad de más}
# ====== AI translated ======
translate S CQLQueenVsRook {Dama vs torre}
# ====== AI translated ======
translate S CQLRookPawnVsRook {Torre + peón vs torre}
# ====== AI translated ======
translate S CQLResultWin {Ganada}
# ====== AI translated ======
translate S CQLResultDraw {Tablas}
# ====== AI translated ======
translate S CQLResultLoss {Perdida}
# ====== AI translated ======
translate S CQLWhiteToMove {Le toca jugar}
# ====== AI translated ======
translate S CQLCheck {Rival en jaque}
# ====== AI translated ======
translate S CQLEloBoth {Ambos jugadores con Elo desde}
# ====== AI translated ======
translate S CQLBlockadedPassed {Peón pasado bloqueado en la fila}
# ====== AI translated ======
translate S CQLRookBehindPassed {Torre detrás del peón pasado en la fila}
# ====== AI translated ======
translate S CQLDoubledIsolated {Peones doblados aislados en la columna}
# ====== AI translated ======
translate S CQLCarlsbad {Estructura Carlsbad}
# ====== AI translated ======
translate S CQLHedgehog {Erizo}
# ====== AI translated ======
translate S CQLMaroczy {Bind de Maroczy}
# ====== AI translated ======
translate S CQLStonewall {Stonewall}
# ====== AI translated ======
translate S CQLFrenchChain {Francesa avance (d4 e5)}
# ====== AI translated ======
translate S CQLRookHalfOpen {Torre en columna semiabierta}
# ====== AI translated ======
translate S CQLRookOn7King {Torre en 7.ª, rey en 8.ª}
# ====== AI translated ======
translate S CQLBishopVsKnight {1 alfil vs 1 caballo}
# ====== AI translated ======
translate S CQLFianchetto {Fianchetto (Ag2, enrocado)}
# ====== AI translated ======
translate S CQLKingExposed {Rey enrocado sin peón g/h}
# ====== AI translated ======
translate S CQLLongCastling {Enroque largo}
# ====== AI translated ======
translate S CQLTwoRooksVsQueen {Dos torres vs dama}
# ====== AI translated ======
translate S CQLRookBishopVsRook {Torre + alfil vs torre}
# ====== AI translated ======
translate S CQLBishopVsKnightEnd {1 alfil vs 1 caballo}
# ====== AI translated ======
translate S CQLRookVsPawns {Torre vs peones}
# ====== AI translated ======
translate S CQLQueenVsPawn7 {Dama vs peón en 7.ª}
# ====== AI translated ======
translate S CQLOpposition {Reyes en oposición}
# ====== AI translated ======
translate S CQLEloSide {Elo desde}
# ====== AI translated ======
translate S CQLEloSideBelow {Elo hasta}
# ====== AI translated ======
translate S CQLEloOpponent {Rival con Elo desde}
# ====== AI translated ======
translate S CQLYearFrom {Año desde}
# ====== AI translated ======
translate S CQLYearTo {Año hasta}
# ====== AI translated ======
translate S CQLTabStructures {Estructuras de peones}
# ====== AI translated ======
translate S CQLQueenPawn {Peón dama}
# ====== AI translated ======
translate S CQLFrenchCaro {Francesa, Caro, Española}
# ====== AI translated ======
translate S CQLSicilian {Siciliana}
# ====== AI translated ======
translate S CQLIndianCentre {Indias y centro}
# ====== AI translated ======
translate S CQLSlav {Eslava (c4 d4/c6 d5)}
# ====== AI translated ======
translate S CQLExchangeSlav {Eslava del cambio}
# ====== AI translated ======
translate S CQLNimzoDoubled {Peones c doblados (c3 c4 d4)}
# ====== AI translated ======
translate S CQLBigCentre {Gran centro (d4 e4)}
# ====== AI translated ======
translate S CQLFrenchExchange {Francesa del cambio}
# ====== AI translated ======
translate S CQLCaroAdvance {Caro-Kann avance}
# ====== AI translated ======
translate S CQLCaroClassical {Caro-Kann (d4/c6 e6)}
# ====== AI translated ======
translate S CQLClosedRuy {Española (d4 e4/d6 e5)}
# ====== AI translated ======
translate S CQLRuyExchange {Española del cambio}
# ====== AI translated ======
translate S CQLOpenSicilian {Siciliana abierta}
# ====== AI translated ======
translate S CQLScheveningen {Scheveningen (d6 e6)}
# ====== AI translated ======
translate S CQLSicilianE5 {Siciliana (d6 e5)}
# ====== AI translated ======
translate S CQLDragon {Dragón (d6 g6)}
# ====== AI translated ======
translate S CQLKIDClosed {India de rey cerrada}
# ====== AI translated ======
translate S CQLModernBenoni {Benoni moderna}
# ====== AI translated ======
translate S CQLCzechBenoni {Benoni checa}
# ====== AI translated ======
translate S CQLOpenCentre {Centro abierto}
# ====== AI translated ======
translate S CQLClosedCentre {Centro cerrado}
# ====== AI translated ======
translate S CQLPawnPlay {Juego de peones}
# ====== AI translated ======
translate S CQLPassedOnFile {Peón pasado en la columna}
# ====== AI translated ======
translate S CQLPawnRoller {Tres peones en línea en la fila}
# ====== AI translated ======
translate S CQLPawnStorm {Avalancha de peones g/h}
# ====== AI translated ======
translate S CQLQueensideMajority {Mayoría en el flanco de dama 3 vs 2}
# ====== AI translated ======
translate S CQLPawnsVsPiece {Peones vs pieza menor}
# ====== AI translated ======
translate S CQLArabianMate {Mate árabe (T+C)}
# ====== AI translated ======
translate S CQLEpauletteMate {Mate de la charretera}
# ====== AI translated ======
translate S CQLBishopsVsKnights {2 alfiles vs 2 caballos}
# ====== AI translated ======
translate S CQLPawnsVsQueen {Peones vs dama}
# ====== AI translated ======
translate S CQLRookMinorVsQueen {Torre + pieza menor vs dama}
# ====== AI translated ======
translate S CQLThreeMinorsVsQueen {3 piezas menores vs dama}
# ====== AI translated ======
translate S CQLTwoMinorsVsRook {2 piezas menores vs torre}
# ====== AI translated ======
translate S CQLBishopsVsKnightsEnd {2 alfiles vs 2 caballos}
# ====== AI translated ======
translate S CQLKBNvK {Alfil + caballo vs rey}
# ====== AI translated ======
translate S CQLUnequal {Piezas distintas}
# ====== AI translated ======
translate S CQLCheckmate {Mate}
# ====== AI translated ======
translate S CQLBackRankMate {Mate del pasillo}
# ====== AI translated ======
translate S CQLSmotheredMate {Mate de la coz}
# ====== AI translated ======
translate S CQLStalemate {Ahogado}
# ====== AI translated ======
translate S CQLKnightFork {Horquilla de caballo}
# ====== AI translated ======
translate S CQLPinDiagonal {Clavada en diagonal}
# ====== AI translated ======
translate S CQLPinLine {Clavada en columna/fila}
# ====== AI translated ======
translate S CQLSkewer {Pincho (con jaque)}
# ====== AI translated ======
translate S CQLDoubleCheck {Jaque doble}
# ====== AI translated ======
translate S CQLUnderpromotion {Subpromoción}
# ====== AI translated ======
translate S CQLPassedPawn {Peón pasado en la fila}
# ====== AI translated ======
translate S CQLConnectedPassed {Peones pasados unidos desde la fila}
# ====== AI translated ======
translate S CQLIsolatedPawn {Peón aislado en la columna}
# ====== AI translated ======
translate S CQLHangingPawns {Peones colgantes en}
# ====== AI translated ======
translate S CQLTripledPawns {Peones triplicados}
# ====== AI translated ======
translate S CQLKnightOutpost {Caballo en puesto avanzado}
# ====== AI translated ======
translate S CQLOppCastling {Enroques opuestos}
# ====== AI translated ======
translate S CQLKingWalk {Marcha del rey hasta la fila}
# ====== AI translated ======
translate S CQLPawnEnding {Final de peones}
# ====== AI translated ======
translate S CQLRookEnding {Final de torres (T vs T)}
# ====== AI translated ======
translate S CQLQueenEnding {Final de damas (D vs D)}
# ====== AI translated ======
translate S CQLMinorEnding {Final de piezas menores}
# ====== AI translated ======
translate S CQLOppBishops {Alfiles de distinto color}
# ====== AI translated ======
translate S CQLRookVsMinor {Torre vs pieza menor}

# Material search:
translate S MaterialSearch {Búsqueda de material}
translate S Material {Material}
translate S Patterns {Patrones}
translate S Zero {Cero}
translate S Any {Cualquiera}
translate S CurrentBoard {Tablero actual}
translate S CommonEndings {Finales comunes}
translate S CommonPatterns {Patrones comunes}
translate S MaterialDiff {Diferencia de material}
translate S squares {casillas}
translate S SameColor {Igual color}
translate S OppColor {Color opuesto}
translate S Either {Cualquiera}
translate S MoveNumberRange {Rango de número de movimientos}
translate S MatchForAtLeast {Encuentro de al menos}
translate S HalfMoves {medios movimientos}

# Common endings in material search:
translate S EndingPawns {Finales de peones}
translate S EndingRookVsPawns {Torre vs. peon(es)}
translate S EndingRookPawnVsRook {Torre y 1 peón vs. torre}
translate S EndingRookPawnsVsRook {Torre y peon(es) vs. torre}
translate S EndingRooks {Finales de torre vs. torre}
translate S EndingRooksPassedA {Finales de torre vs. torre con peón pasado}
translate S EndingRooksDouble {Finales de dos torres}
translate S EndingBishops {Finales de alfil vs. alfil}
translate S EndingBishopVsKnight {Finales de alfil vs. caballo}
translate S EndingKnights {Finales de caballo vs. caballo}
translate S EndingQueens {Finales de dama vs. dama}
translate S EndingQueenPawnVsQueen {Dama y 1 peón vs. dama}
translate S BishopPairVsKnightPair {Medio juego de dos alfiles vs. dos caballos}

# Common patterns in material search:
translate S PatternWhiteIQP {PDA blanco}
translate S PatternWhiteIQPBreakE6 {PDA blanco: d4-d5 ruptura vs. e6}
translate S PatternWhiteIQPBreakC6 {PDA blanco: d4-d5 ruptura vs. c6}
translate S PatternBlackIQP {PDA negro}
translate S PatternWhiteBlackIQP {PDA blanco vs. PDA negro}
translate S PatternCoupleC3D4 {Pareja de peones aislados blancos c3+d4}
translate S PatternHangingC5D5 {Peones colgantes negros en c5 y d5}
translate S PatternMaroczy {Centro Maroczy (con peones en c4 y e4)}
translate S PatternRookSacC3 {Sacrificio de torre en c3}
translate S PatternKc1Kg8 {O-O-O vs. O-O (Rc1 vs. Rg8)}
translate S PatternKg1Kc8 {O-O vs. O-O-O (Rg1 vs. Rc8)}
translate S PatternLightFian {Fianchettos de casillas claras (Alfil-g2 vs. Alfil-b7)}
translate S PatternDarkFian {Fianchettos de casillas oscuras (Alfil-b2 vs. Alfil-g7)}
translate S PatternFourFian {Cuatro Fianchettos (Alfiles en b2,g2,b7,g7)}

# Game saving:
translate S Today {Hoy}
translate S ClassifyGame {Clasificar partida}

# Setup position:
translate S EmptyBoard {Tablero vacío}
translate S InitialBoard {Tablero inicial}
translate S SideToMove {Lado que mueve}
translate S MoveNumber {Movimiento número}
translate S Castling {Enroque}
translate S EnPassantFile {Columna al paso}
translate S ClearFen {Quitar FEN}
translate S PasteFen {Pegar FEN}
# ====== AI translated ======
translate S TextCut {Cortar}
translate S TextCopy {Copiar}
translate S TextPaste {Pegar}
translate S SaveAndContinue {Salvar (grabar) y continuar}
translate S DiscardChangesAndContinue {Descartar Cambios}
translate S GoBack {Volver atrás}

# Replace move dialog:
translate S ReplaceMove {Reemplazar movimiento}
translate S AddNewVar {Añadir nueva variación}
translate S NewMainLine {Nueva línea principal}
translate S ReplaceMoveMessage {Ya existe un movimiento.

Por favor, seleccione su opción
La opción Reemplazar movimiento eliminará todos los movimientos posteriores}

# Make database read-only dialog:
translate S ReadOnlyDialog {Si haces que esta base de datos sea de sólo lectura no se permitirán hacer cambios. No se podrán guardar o reemplazar partidas, y no se podrán alterar las señales de borrada. Cualquier ordenación o clasificación por ECO será temporal.

Puedes hacer fácilmente escribible la base de datos otra vez cerrándola y abriéndola.

¿Realmente quieres hacer que esta base de datos sea de sólo lectura?}

# Exit dialog:
translate S ExitDialog {¿Realmente quieres salir de Scid?}
translate S ClearGameDialog {Esta partida ha sido alterada.\n¿Desea guardarla?}
translate S ExitUnsaved {La siguiente base de datos tiene cambios en partidas no guardadas. Si sales ahora se perderán estos cambios.}
translate S ChangeTextDialog {Activar el color del texto globalmente requiere reiniciar.}
translate S ChangeDockDialog {Cambiar el acoplado requiere reiniciar.}
translate S FontSelectDialog "Ejemplo de texto\nHaz doble clic arriva para cambiar la fuente, y selecciona 'ok'\nAaBbCcDdEeFfGgHhIiJjKkLlMm 0123456789. +=-"
translate S ExitNow {¿Salir ahora?}

# Import window:
translate S PasteCurrentGame {Pegar partida actual}
translate S ImportHelp1 \
  {Introducir o pegar una partida en formato PGN en el marco superior.}
translate S ImportHelp2 \
  {Cualquier error importando la partida será mostrado aquí.}
translate S OverwriteExistingMoves {¿SobreEscribir movimientos existentes?}

# ECO Browser:
translate S ECOAllSections {todas las divisiones ECO}
translate S ECOSection {división ECO}
translate S ECOSummary {Resumen de}
translate S ECOFrequency {Frecuencia de los subcódigos para}

# Opening Report:
translate S OprepTitle {Informe de la apertura}
translate S OprepReport {Informe}
translate S OprepGenerated {Generado por}
translate S OprepStatsHist {Estadísticas e Historia}
translate S OprepStats {Estadísticas}
translate S OprepStatAll {Todas las partidas referidas}
translate S OprepStatBoth {Ambos con Elo}
translate S OprepStatSince {Desde}
translate S OprepOldest {Partidas más antiguas}
translate S OprepNewest {Partidas más nuevas}
translate S OprepPopular {Popularidad actual}
translate S OprepFreqAll {Frecuencia durante todos los años: }
translate S OprepFreq1   {Desde el último año hasta hoy:     }
translate S OprepFreq5   {En los últimos 5 años hasta hoy:   }
translate S OprepFreq10  {En los últimos 10 años hasta hoy:  }
translate S OprepEvery {una vez cada %u partidas}
translate S OprepUp {sube un %u%s respecto al total de años}
translate S OprepDown {baja un %u%s respecto al total de años}
translate S OprepSame {no hay cambios respecto al total de años}
translate S OprepMostFrequent {Jugadores más frecuentes}
translate S OprepMostFrequentOpponents {Rivales más frecuentes}
translate S OprepRatingsPerf {Elo y Rendimiento}
translate S OprepAvgPerf {Promedio de Elo y rendimiento}
translate S OprepWRating {Elo de las blancas}
translate S OprepBRating {Elo de las negras}
translate S OprepWPerf {Rendimiento de las blancas}
translate S OprepBPerf {Rendimiento de las negras}
translate S OprepHighRating {Partida con el mayor promedio de Elo}
translate S OprepTrends {Tendencias de Resultados}
translate S OprepResults {Resultado de duraciones y frecuencias}
translate S OprepLength {Duración de la partida}
translate S OprepFrequency {Frecuencia}
translate S OprepWWins {Blancas ganan: }
translate S OprepBWins {Negras ganan:  }
translate S OprepDraws {Tablas:        }
translate S OprepWholeDB {en el conjunto de la base de datos}
translate S OprepShortest {Triunfos más cortos}
translate S OprepMovesThemes {Movimientos y temas}
translate S OprepMoveOrders {Líneas de movimientos que alcanzan la posición del informe}
translate S OprepMoveOrdersOne \
  {Sólo hay una línea de movimientos que alcanza esta posición:}
translate S OprepMoveOrdersAll \
  {Hay %u líneas de movimiento que alcanzan esta posición:}
translate S OprepMoveOrdersMany \
  {Hay %u líneas de movimiento que alcanzan esta posición. Las %u más comunes son:}
translate S OprepMovesFrom {Movimientos desde la posición del informe}
translate S OprepMostFrequentEcoCodes {Aperturas más frecuentes}
translate S OprepThemes {Temas posicionales}
translate S OprepThemeDescription {Frecuencia de los temas en las primeras %u jugadas de cada partida}
translate S OprepThemeSameCastling {Enroque al mismo lado}
translate S OprepThemeOppCastling {Enroque en lados opuestos}
translate S OprepThemeNoCastling {Ambos reyes no enrocados}
translate S OprepThemeKPawnStorm {Avanzada de los peones del rey}
translate S OprepThemeQueenswap {Damas intercambiadas}
translate S OprepThemeWIQP {Peón de dama aislado de las blancas}
translate S OprepThemeBIQP {Peón de dama aislado de las negras}
translate S OprepThemeWP567 {Peones blancos en 5/6/7ª fila}
translate S OprepThemeBP234 {Peones negros en 2/3/4ª fila}
translate S OprepThemeOpenCDE {Columnas c/d/e abiertas}
translate S OprepTheme1BishopPair {Un lado tiene los dos alfiles}
translate S OprepEndgames {Finales}
translate S OprepReportGames {Informe de partidas}
translate S OprepAllGames {Todas las partidas}
translate S OprepEndClass {Tipos de finales según la última posición de las partidas}
translate S OprepTheoryTable {Tabla Teórica}
translate S OprepTableComment {Generado a partir de las %u partidas con mejor Elo.}
translate S OprepExtraMoves {Anotación extra de movimientos en la tabla teórica}
translate S OprepMaxTableGames {Máximas partidas en la tabla teórica}
translate S OprepMaxGames {Número máximo de juegos para estadísticas}
translate S OprepViewHTML {Ver HTML}
translate S OprepViewLaTeX {Ver LaTeX}

# Player Report:
translate S PReportTitle {Informe del jugador}
translate S PReportColorWhite {con las piezas blancas}
translate S PReportColorBlack {con las piezas negras}
translate S PReportBeginning {Empezando con}
translate S PReportMoves {%s después}
translate S PReportOpenings {Aperturas}
translate S PReportClipbase {Vaciar portapapeles y copiar las partidas}

# Piece Tracker window:
translate S TrackerSelectSingle {El botón izquierdo selecciona esta pieza.}
translate S TrackerSelectPair {El botón izquierdo selecciona esta pieza; el botón derecho también selecciona su hermana.}
translate S TrackerSelectPawn {El botón izquierdo selecciona este peón; el botón derecho selecciona los 8 peones.}
translate S TrackerStat {Estadística}
translate S TrackerGames {% de partidas con movimiento a esta casilla}
translate S TrackerTime {% de tiempo en esta casilla}
translate S TrackerMoves {Movimientos}
translate S TrackerMovesStart {Escribe el número del movimiento desde donde debe empezar el rastreo.}
translate S TrackerMovesStop {Escribe el número del movimiento donde debe parar el rastreo.}

# Game selection dialogs:
translate S SelectAllGames {Todas las partidas de la base de datos}
translate S SelectFilterGames {Sólo las partidas filtradas}
translate S SelectTournamentGames {Sólo las partidas del actual torneo}
translate S SelectOlderGames {Sólo partidas antiguas}

# Delete Twins window:
translate S TwinsNote {Para ser dobles, dos partidas deben de tener al menos los mismos dos jugadores, y los criterios que fijes debajo. Cuando un par de dobles es encontrado, la partida más corta es borrada. Sugerencia: es mejor hacer la corrección ortográfica de la base de datos antes de iniciar el borrado de dobles, porque esto mejora su detección.}
translate S TwinsCriteria {Criterios: Las partidas dobles deben tener...}
translate S TwinsWhich {Partidas a examinar}
translate S TwinsColors {¿Jugadores con igual color?}
translate S TwinsEvent {¿Mismo evento?}
translate S TwinsSite {¿Mismo sitio?}
translate S TwinsRound {¿Misma ronda?}
translate S TwinsYear {¿Mismo año?}
translate S TwinsMonth {¿Mismo mes?}
translate S TwinsDay {¿Mismo día?}
translate S TwinsResult {¿Mismo resultado?}
translate S TwinsECO {¿Mismo código ECO?}
translate S TwinsMoves {¿Mismos movimientos?}
translate S TwinsPlayers {Comparando nombres de jugadores:}
translate S TwinsPlayersExact {Encuentro exacto}
translate S TwinsPlayersPrefix {Sólo las primeras 4 letras}
translate S TwinsWhen {Cuando se borren partidas dobles}
translate S TwinsSkipShort {¿Ignorar todas las partidas con menos de 5 movimientos?}
translate S TwinsUndelete {¿Quitar marcas de borrado primero?}
translate S TwinsSetFilter {¿Poner filtro a todas las partidas borradas?}
translate S TwinsComments {¿Saltar siempre partidas con comentarios?}
translate S TwinsVars {¿Saltar siempre partidas con variaciones?}
translate S TwinsDeleteWhich {Qué partida borrar:}
translate S TwinsDeleteShorter {Partida más corta}
translate S TwinsDeleteOlder {Número de partida menor}
translate S TwinsDeleteNewer {Número de partida mayor}
translate S TwinsDelete {Borrar partidas}

# Name editor window:
translate S NameEditType {Tipo de nombre a editar}
translate S NameEditSelect {Partidas a editar}
translate S NameEditReplace {Reemplazar}
translate S NameEditWith {Con}
translate S NameEditMatches {Partidas: Presionar Ctrl+1 a Ctrl+9 para seleccionarla}
translate S MatchPattern {Patrón de coincidencia}

# Classify window:
translate S Classify {Clasificar}
translate S ClassifyWhich {Clasificar por códigos ECO}
translate S ClassifyAll {Todas las partidas (sobreescribir código ECO)}
translate S ClassifyYear {Todas las partidas jugadas en el último año}
translate S ClassifyMonth {Todas las partidas jugadas en el último mes}
translate S ClassifyNew {Sólo las partidas todavía sin código ECO}
translate S ClassifyCodes {Código ECO a usar}
translate S ClassifyBasic {Sólo código básico ("B12", ...)}
translate S ClassifyExtended {Extensiones Scid ("B12j", ...)}

# Compaction:
translate S NameFile {Archivo de nombres}
translate S GameFile {Archivo de partidas}
translate S Names {Nombres}
translate S Unused {No usado}
translate S SizeKb {Tamaño (kb)}
translate S CurrentState {Estado actual}
translate S AfterCompaction {Después de la compactación}
translate S CompactNames {Compactar archivo de nombres}
translate S CompactGames {Compactar archivo de partidas}
# ====== AI translated ======
translate S CompactBoth {Compactar nombres y partidas}
translate S NoUnusedNames "No hay nombres sin usar, por tanto, el fichero de nombres está ya totalmente compactado."
translate S NoUnusedGames "El fichero ya está totalmente compactado."
translate S NameFileCompacted {El fichero de nombre para la base de datos "[file tail [sc_base filename]]" fue compactado.}
translate S GameFileCompacted {El fichero de partidas para la base de datos "[file tail [sc_base filename]]" fue compactado.}

# Sorting:
translate S SortCriteria {Criterio}
translate S AddCriteria {Añadir criterio}
translate S CommonSorts {Ordenaciones comunes}
translate S Sort {Ordenar}

# Exporting:
translate S AddToExistingFile {¿Añadir partidas a un archivo existente?}
translate S ExportComments {¿Exportar comentarios?}
translate S ExportVariations {¿Exportar variaciones?}
translate S IndentComments {¿Sangrar comentarios?}
translate S IndentVariations {¿Sangrar variaciones?}
translate S InsertNewlines {¿Insertar saltos de línea cada 80 caracteres?}
translate S ExportColumnStyle {¿Estilo de columna (un movimiento por línea)?}
translate S ExportSymbolStyle {Estilo de anotación simbólico:}
translate S ExportStripMarks {¿Quitar marca de códigos de casilla/flecha de los comentarios?}

translate S ExportFlags {Exportar Marcas de Scid}

# Goto game/move dialogs:
translate S LoadGameNumber {Entra el número de la partida a cargar:}
translate S GotoMoveNumber {Ir al movimiento número:}

# Copy games dialog:
translate S CopyGames {Copiar partidas}
translate S CopyConfirm {
 Realmente deseas copiar las [::utils::thousands $nGamesToCopy] partidas filtradas
 de la base de datos "$fromName"
 a la base de datos "$targetName"?
}
translate S CopyErr {No se pueden copiar las partidas}
translate S CopyErrSource {la base de datos fuente}
translate S CopyErrTarget {la base de datos de destino}
translate S CopyErrNoGames {no tiene partidas en su filtro}
translate S CopyErrReadOnly {es sólo de lectura}
translate S CopyErrNotOpen {no está abierta}

# Colors:
translate S LightSquares {Casillas claras}
translate S DarkSquares {Casillas oscuras}
translate S SelectedSquares {Casillas seleccionadas}
translate S SelectedOutline {Caja seleccionada}
translate S SuggestedSquares {Sugeridas}
translate S Grid {Cuadrícula}
translate S Previous {Elección}
translate S WhitePieces {Piezas blancas}
translate S BlackPieces {Piezas negras}
translate S WhiteBorder {Borde blancas}
translate S BlackBorder {Borde negras}
translate S ArrowMain   {Flecha línea principal}
translate S ArrowVar    {Flechas de variaciones}
translate S ShowArrows  {Mostrar flechas}

# Novelty window:
translate S FindNovelty {Encontrar novedad}
translate S Novelty {Novedad}
translate S NoveltyInterrupt {Busqueda de novedades interrumpida}
translate S NoveltyNone {Ninguna novedad encontrada para esta partida}
translate S NoveltyHelp {
Scid encontrará el primer movimiento de la actual partida que alcanza una posición no encontrada en la base de datos seleccionada o en el libro de aperturas ECO.
}

# Sounds configuration:
translate S SoundsFolder {Directorio de los archivos de sonido}
translate S SoundsAnnounceOptions {Opciones de anunciamiento de movimientos}
translate S SoundsAnnounceNew {Anunciar nuevos movimientos cuando sean hechos}
translate S SoundsAnnounceForward {Anunciar movimientos cuando avancemos un movimiento}
translate S SoundsAnnounceBack {Anunciar movimiento cuando rectifiquemos o retrocedamos una jugada}

# Upgrading databases:
translate S Upgrading {Actualización}
translate S ConfirmOpenNew {
Este es un formato de base de datos antiguo (Scid 2) que no puede ser abierto con Scid 3, pero ya se ha creado una versión de formato nuevo (Scid 3).

¿Quieres abrir la versión de formato nuevo de la base de datos?
}
translate S ConfirmUpgrade {
Esta es una base de datos en un formato antiguo (Scid 2). Se debe crear una versión de formato nuevo de base de datos antes de poder ser usada en Scid 3.

La actualización creará una nueva versión de la base de datos; esta no corregirá o borrará los archivos originales.

Esto puede tomar un tiempo, pero sólo es necesario hacerlo una vez. Puedes cancelar si toma demasiado tiempo.

¿Quieres actualizar esta base de datos ahora?
}

# Recent files options:
translate S RecentFilesMenu {Número de archivos recientes en el menú Archivo}
translate S RecentFilesExtra {Número de archivos recientes en submenú extra}

# My Player Names options:
translate S MyPlayerNamesDescription {
Escriba una lista de nombres de jugadores preferidos, un nombre por cada línea. Están permitidos los comodines (por ejemplo "?" para un sólo caracter, "*" para varios caracteres).

Cada vez que carge una partida con un jugador de la lista se girará el tablero, si fuese necesario, para ver la partida desde la perspectiva del jugador.
}

# coach
translate S showblunderexists {Mostrar metedura de pata}
translate S showblundervalue {Mostrar valor de la metedura de pata}
translate S showscore {Mostrar marcador}
translate S coachgame {Entrenador}
translate S configurecoachgame {Configurar entrenador}
translate S configuregame {Configuración de partida UCI}
translate S Phalanxengine {Motor Phalanx}
translate S Coachengine {Motor entrenador}
translate S difficulty {Dificultad}
translate S hard {Duro}
translate S easy {Fácil}
translate S Playwith {Juega con}
translate S white {blancas}
translate S black {negras}
translate S both {ambos}
translate S Play {Jugar}
translate S Noblunder {Sin errores}
translate S blunder {Meteduras de pata}
translate S Noinfo {-- Sin información --}
translate S moveblunderthreshold {El movimiento es una metedura de pata si la pérdida de puntuación es mayor que }
translate S limitanalysis {Tiempo límite para análisis del motor}
translate S seconds {segundos}
translate S Abort {Abortar}
translate S Quit {Salir}
translate S Resume {Reanudar}
translate S Restart {Reiniciar}
translate S OutOfOpening {Fuera de apertura}
translate S NotFollowedLine {Tú no sigues la línea}
translate S DoYouWantContinue {¿Quieres continuar?}
translate S CoachIsWatching {Entrenador}
translate S Ponder {Pensar siempre (el motor)}
translate S LimitELO {Limitar fuerza ELO}
translate S DubiousMovePlayedTakeBack {Movimiento dudoso, ¿quieres rectificar?}
translate S WeakMovePlayedTakeBack {Movimiento flojo, ¿quieres rectificar ?}
translate S BadMovePlayedTakeBack {Movimiento malo, ¿quieres rectificar ?}
translate S Iresign {Yo abandono}
translate S yourmoveisnotgood {tu movimiento no es bueno}
translate S EndOfVar {Fin de la variante}
translate S Openingtrainer {Entrenador de aperturas}
translate S DisplayCM {Muestra posibles movimientos}
translate S DisplayCMValue {Muestra valor de posibles movimientos}
translate S DisplayOpeningStats {Muestra estadísticas}
translate S ShowReport {Muestra informe}
translate S NumberOfGoodMovesPlayed {buenos movimientos jugados}
translate S NumberOfDubiousMovesPlayed {dudosos momientos jugados}
translate S NumberOfTimesPositionEncountered {veces encontrada la posición}
translate S PlayerBestMove  {Permite únicamente movimientos mejores}
translate S OpponentBestMove {Oponente juega mejores movimientos}
# ====== AI translated ======
translate S RemoveGames {No repetir una partida}
translate S OnlyFlaggedLines {Sólo líneas marcadas}
translate S resetStats {Reinicia estadísticas}
translate S Movesloaded {Movimientos cargados}
translate S PositionsNotPlayed {Posiciones no jugadas}
translate S PositionsPlayed {Posiciones jugadas}
translate S Success {Éxitos}
translate S DubiousMoves {Movimientos dudosos}
# ====== AI translated ======
translate S NumberOfMovesPlayedNotInRepertoire {jugadas fuera del repertorio}
# ====== AI translated ======
translate S Repertoiretrainingconfiguration {Configuración del entrenador de aperturas}
# ====== AI translated ======
translate S Loadingrepertoire {Cargando el repertorio}
# ====== AI translated ======
translate S Repertoirenotfound {Repertorio no encontrado}
# ====== AI translated ======
translate S NoRepertoireFound {No se encontró ninguna base de repertorio}
# ====== AI translated ======
translate S Movenotinrepertoire {Jugada fuera del repertorio}
# ====== AI translated ======
translate S PositionsInRepertoire {Posiciones en el repertorio}
# ====== AI translated ======
translate S OutOfRepertoire {Fuera del repertorio}
# ====== AI translated ======
translate S NextGame {Partida siguiente}
translate S ResetScores {Reiniciar marcadores (puntuaciones)}
# ====== AI translated ======
translate S YourRating {Su valoración}
# ====== AI translated ======
translate S LichessPuzzles {Problemas de Lichess}
# ====== AI translated ======
translate S PuzzleEasier {Más fácil}
# ====== AI translated ======
translate S PuzzleNormal {Normal}
# ====== AI translated ======
translate S PuzzleHarder {Más difícil}
# ====== AI translated ======
translate S PuzzleHistory {Historial}
# ====== AI translated ======
translate S PuzzleTheme {Tema}
# ====== AI translated ======
translate S PuzzleTries {Intentos}
# ====== AI translated ======
translate S PuzzleSolved {Problema resuelto}
# ====== AI translated ======
translate S WrongMove {Jugada errónea, inténtelo de nuevo}
translate S LoadingBase {Cargando base}
translate S Tactics {Tácticas}
translate S ShowSolution {Mostrar solución}
translate S Next {Siguiente}
translate S ResettingScore {Reiniciando marcador}
translate S LoadingGame {Cargando partida}
translate S MateFound {Mate encontrado}
translate S BestSolutionNotFound {¡NO fue encontrada la mejor solución!}
translate S MateNotFound {Mate no encontrado}
translate S ShorterMateExists {Esiste un mate más corto}
translate S ScorePlayed {Marcador jugado}
translate S Expected {Esperado}
translate S ChooseTrainingBase {Elegir base de entrenamiento}
translate S Thinking {Pensando}
translate S AnalyzeDone {Análisis hecho}
translate S WinWonGame {Gana la partida ganada}
translate S Lines {Líneas}
translate S ConfigureUCIengine {Configurar motor}
translate S SpecificOpening {Apertura específica}
translate S ImportECO {Importar ECO}
translate S StartNewGame {Empezar partida nueva}
translate S FixedLevel {Nivel fijado}
translate S Opening {Abriendo}
translate S RandomLevel {Nivel aleatorio}
translate S StartFromCurrentPosition {Empezar desde la posición actual}
translate S FixedDepth {Profundidad fija}
translate S Nodes {Nodos}
translate S Depth {Profundidad}
translate S Time {Tiempo}
translate S Auto {Auto}
translate S Score {Puntuación}
translate S {Score Combo} {Selector de puntuación}
translate S {Time Combo} {Selector de tiempo}
# ====== TODO To be translated ======
translate S {Time Score} {Time and Score}
translate S SecondsPerMove {Segundos por movimiento}
translate S DepthPerMove {Profundidad por movimiento}
translate S MoveControl {Movimiento del control}
translate S TimeLabel {Tiempo por movimiento}
translate S AddVars {Añadir las variaciones}
translate S AddScores {Añadir valoración o puntuación}
translate S Engine {Motor}
translate S TimeMode {Modo de tiempo}
translate S TimeBonus {Tiempo + bonus}
translate S TimeMin {min}
translate S TimeSec {seg}
translate S AllExercisesDone {Todos los ejercicio hechos}
translate S MoveOutOfBook {Movimiento fuera del libro}
translate S LastBookMove {Último movimiento del libro}
translate S AnnotateSeveralGames {Anotar las partidas}
translate S FindOpeningErrors {Solo errores de apertura en los primeros}
translate S MarkTacticalExercises {Marca ejercicios tácticos}
translate S UseBook {Usar libro de aperturas (Book)}
translate S MultiPV {Variantes múltiples}
translate S Hash {Memoria Hash}
translate S OwnBook {Usar libro (book) del motor}
translate S BookFile {Libro de aperturas}
translate S AnnotateVariations {Procesar variantes}
# ====== AI translated ======
translate S AnnotateBackward {Analizar hacia atrás}
# ====== AI translated ======
translate S AnnotateQuickPasses {Clic derecho: gráfico de evaluación rápido}
translate S ShortAnnotations {Anotaciones cortas}
translate S addAnnotatorTag {Añadir etiqueta de anotador}
# ====== AI translated ======
translate S addAccuracyTags {Añadir etiquetas de precisión}
translate S AddScoreToShortAnnotations {Añadir puntuación para anotaciones cortas}
translate S Export {Exportar}
translate S BookPartiallyLoaded {Libro parcialmente cargado}
translate S AddLine {Añadir línea}
translate S RemLine {Eliminar línea}
translate S Calvar {Cálculo de variantes}
translate S ConfigureCalvar {Configuración}
# Opening names used in tacgame.tcl
translate S Reti {Apertura Reti}
translate S English {Apertura inglesa}
translate S d4Nf6Miscellaneous {1.d4 Cf6 variadas}
translate S Trompowsky {Apertura Trompowsky}
translate S Budapest {Gambito Budapest}
translate S OldIndian {Defensa India Antigua}
translate S BenkoGambit {Gambinko}
translate S ModernBenoni {Defensa Benoni Moderna}
translate S DutchDefence {Defensa Holandesa}
translate S Scandinavian {Defensa Escandinava}
translate S AlekhineDefence {Defensa Alekhine}
translate S Pirc {Defensa Pirc}
translate S CaroKann {Defensa Caro-Kann}
translate S CaroKannAdvance {Defensa Caro-Kann, Variante del Avance}
translate S Sicilian {Defensa Siciliana}
translate S SicilianAlapin {Defensa Siciliana, Variante Alapin}
translate S SicilianClosed {Defensa Siciliana, Variante Cerrada}
translate S SicilianRauzer {Defensa Siciliana, Variante Rauzer}
translate S SicilianDragon {Defensa Siciliana, Variante del Dragon}
translate S SicilianScheveningen {Defensa Siciliana, Variante Scheveningen}
translate S SicilianNajdorf {Defensa Siciliana, Variante Najdorf}
translate S OpenGame {Apertura Abierta}
translate S Vienna {Apertura Vienesa}
translate S KingsGambit {Gambito de Rey}
translate S RussianGame {Partida Rusa}
translate S ItalianTwoKnights {Apertura Italiana, Variante de los Dos Caballos}
translate S Spanish {Apertura Española}
translate S SpanishExchange {Apertura Española, Variante del cambio}
translate S SpanishOpen {Apertura Española}
translate S SpanishClosed {Apertura Española, Variante Cerrada}
translate S FrenchDefence {Defensa Francesa}
translate S FrenchAdvance {Defensa Francesa, Variante del Avance}
translate S FrenchTarrasch {Defensa Francesa, Variante Tarrasch}
translate S FrenchWinawer {Defensa Francesa, Variante Winawer}
translate S FrenchExchange {Defensa Francesa, Variante del cambio}
translate S QueensPawn {Apertura de Peón de Dama}
translate S Slav {Defensa Eslava}
translate S QGA {Gambito de Dama Aceptado}
translate S QGD {Gambito de Dama Declinado}
translate S QGDExchange {Gambito de Dama Declinado, Variante del Cambio}
translate S SemiSlav {Defensa Semi-Eslava del Gambito de Dama Declinado}
translate S QGDwithBg5 {Gambito de Dama Declinado con Ag5}
translate S QGDOrthodox {Gambido de Dama Declinado,  Defensa Ortodoxa}
translate S Grunfeld {Defensa Grünfeld}
translate S GrunfeldExchange {Variante del cambio de la Defensa Grünfeld }
translate S GrunfeldRussian {Variante Rusa de la Defensa Grünfeld}
translate S Catalan {Catalana}
translate S CatalanOpen {Apertura Catalana}
translate S CatalanClosed {Apertura Catalana, Variante Cerrada}
translate S QueensIndian {Defensa India de Dama}
translate S NimzoIndian {Apertura Nimzo-India}
translate S NimzoIndianClassical {Apertura Nimzo-India Clásica}
translate S NimzoIndianRubinstein {Variante Rubinstein de la Nimzo-India}
translate S KingsIndian {India de Rey}
translate S KingsIndianSamisch {Ataque Sämish de la India de Rey}
translate S KingsIndianMainLine {Línea Principal India de Rey}

#fics
translate S ConfigureFics {Configurar FICS}
translate S FICSLogin {Autentificar}
translate S FICSGuest {Autentificación como invitado}
translate S FICSServerPort {Puerto del servidor}
translate S FICSServerAddress {Dirección IP}
translate S FICSRefresh {Refrescar}
translate S FICSTimeseal {Timeseal}
translate S FICSTimesealPort {Puerto Timeseal}
translate S FICSSilence {Silencio}
translate S FICSOffers {Ofertas}
translate S FICSMakeOffer {Hacer oferta}
translate S FICSGames {Partidas}
translate S FICSFindOpponent {Buscar oponente}
translate S FICSTakeback {Retrocede}
translate S FICSTakeback2 {Retrocede 2}
translate S FICSInitTime {Tiempo inicial (min)}
translate S FICSIncrement {Incremento (seg)}
translate S FICSRatedGame {Partida valorada}
translate S FICSAutoColour {automático}
translate S FICSManualConfirm {confirma manualmente}
translate S FICSFilterFormula {Filtrar con fórmula}
translate S FICSIssueSeek {Panel de retos}
translate S FICSAccept {aceptar}
translate S FICSDecline {rechazar}
translate S FICSColour {Color}
translate S FICSSend {enviar}
translate S FICSConnect {Conectar}
translate S FICSShouts {Gritos}
translate S FICSTells {Decir}
translate S FICSOpponent {Información del oponente}
translate S FICSInfo {Información}
translate S FICSDraw {Ofrecer tablas}
translate S FICSRematch {Revancha}
translate S FICSQuit {Salir}
translate S FICSCensor {Censurar}
# ====== AI translated ======
translate S Tournament {Torneo}
# ====== AI translated ======
translate S TourConfigure {Configurar torneo}
# ====== AI translated ======
translate S TourEngineNum {Número de motores}
# ====== AI translated ======
translate S TourName {Nombre del torneo}
# ====== AI translated ======
translate S TourRounds {Número de rondas}
# ====== AI translated ======
translate S TourControl {Control de tiempo por}
# ====== AI translated ======
translate S TourPer {Tiempo por jugada}
# ====== AI translated ======
translate S TourPer2 {Tiempo por partida (segundos)}
# ====== AI translated ======
translate S TourClocks {Mostrar relojes}
# ====== AI translated ======
translate S TourAnimate {Animar jugadas}
# ====== AI translated ======
translate S TourComments {Evaluaciones del motor como comentarios}
# ====== AI translated ======
translate S TourShed {Calendario de partidas}
# ====== AI translated ======
translate S TourPause {Pausa}
# ====== AI translated ======
translate S TourEnd {Terminar}
# ====== AI translated ======
translate S TourWinner {Ganador(es)}
# ====== AI translated ======
translate S TourGame {Partida}
# ====== AI translated ======
translate S TourMove {Jugada}
# ====== AI translated ======
translate S TourBase {Base}
# ====== AI translated ======
translate S TourInc {Incr.}
# ====== AI translated ======
translate S TourSecs {s}

# Correspondence Chess Dialogs:
translate S CCDlgConfigureWindowTitle {Configurar ajedrez por correo}
translate S CCDlgCGeneraloptions {Opciones generales}
translate S CCDlgDefaultDB {Base por defecto:}
translate S CCDlgInbox {Entrante (Carpeta):}
translate S CCDlgOutbox {Saliente (carpeta):}
translate S CCDlgXfcc {Configuración Xfcc:}
translate S CCDlgExternalProtocol {Protocolo externo (p.ej. Xfcc)}
translate S CCDlgFetchTool {Herramienta de traer:}
translate S CCDlgSendTool {Herramienta de envío:}
translate S CCDlgEmailCommunication {Comunicación email}
translate S CCDlgMailPrg {Programa de correo:}
translate S CCDlgBCCAddr {(B)CC Dirección:}
translate S CCDlgMailerMode {Modo:}
translate S CCDlgThunderbirdEg {p.e. Thunderbird, Mozilla Mail, Icedove...}
translate S CCDlgMailUrlEg {p.e. Evolution}
translate S CCDlgClawsEg {p.e. Sylpheed Claws}
translate S CCDlgmailxEg {p.e. mailx, mutt, nail...}
translate S CCDlgAttachementPar {Parámetro Adjunto (Attachment):}
translate S CCDlgInternalXfcc {Usar soporte interno Xfcc}
translate S CCDlgConfirmXfcc {Confirmar jugadas}
translate S CCDlgSubjectPar {Parámetro Sujeto (Subject):}
translate S CCDlgDeleteBoxes {Vaciar Entrante/Saliente}
translate S CCDlgDeleteBoxesText {¿Quieres realmente vaciar tus carpetas Entrante y Saliente para Ajedrez por correspondencia? Esto requiere una nueva sincronización para mostrar el estado último de tus partidas}
translate S CCDlgConfirmMove {Confirmar jugada}
translate S CCDlgConfirmMoveText {Si tú confirmas, la siguiente jugada y comentario será enviado al servidor:}
translate S CCDlgDBGameToLong {Línea principal inconsistente}
translate S CCDlgDBGameToLongError {La línea principal en tu base es más larga que de la partida en la bandeja de entrada. Si la bandeja de entrada contiene la partida actual, algunos movimientos fueron añadidos a la línea principal en la base erróneamente.\nEn este caso acorte la línea principal a la (max) jugada\n}
translate S CCDlgStartEmail {Empezar nueva partida por email}
translate S CCDlgYourName {Tu nombre:}
translate S CCDlgYourMail {Tu dirección email:}
translate S CCDlgOpponentName {Nombre de oponente:}
translate S CCDlgOpponentMail {Dirección email de oponente:}
translate S CCDlgGameID {Partida ID (único):}
translate S CCDlgTitNoOutbox {Scid: Salida del correo de ajedrez}
translate S CCDlgTitNoInbox {Scid: Entrada del correo de ajedrez}
translate S CCDlgTitNoGames {Scid: No hay partidas de ajedrez por correo}
translate S CCErrInboxDir {Carpeta de entrada del correo de ajedrez (Entrante):}
translate S CCErrOutboxDir {Carpeta de salida del correo de ajedrez (Saliente):}
translate S CCErrDirNotUsable {¡No existe o no está accesible!\nPor favor, compruebe y corrija los parámetros.}
translate S CCErrNoGames {¡No contiene ninguna partida!\nPor favor, tráigala primero.}
translate S CCDlgTitNoCCDB {Scid: No es una base de ajedrez por correo}
translate S CCErrNoCCDB {No hay una base del tipo 'Correo' abierta. Por favor, abra una antes de usar funciones de ajedrez por correo.}
translate S CCFetchBtn {Traer partidas desde el servidor y procesar correo entrante}
translate S CCPrevBtn {Ir a partida anterior}
translate S CCNextBtn {Ir a partida siguiente}
translate S CCSendBtn {Enviar movimiento}
translate S CCEmptyBtn {Correos entrante y saliente vacíos}
translate S CCHelpBtn {Ayuda en iconos e indicadores de estatus. \n Para ayuda general, pulse F1}
translate S CCDlgServerName {Nombre del servidor}
translate S CCDlgLoginName  {Nombre de usuario}
translate S CCDlgPassword   {Contraseña}
translate S CCDlgURL        {Xfcc-URL}
translate S CCDlgRatingType {Tipo de puntuación (Rating)}
translate S CCDlgDuplicateGame {El ID de la partida no es único}
translate S CCDlgDuplicateGameError {Esta partida existe más de una vez en tu base. Por favor, borra todos los duplicados y compacta tu fichero de partidas (Fichero/Mantenimiento/Compactar base de datos).}
translate S CCDlgSortOption {Ordenando:}
translate S CCDlgListOnlyOwnMove {Sólo partidas que tienen el movimiento}
translate S CCOrderClassicTxt {Lugar, Evento, Ronda, Resultado, Blancas, Negras}
translate S CCOrderMyTimeTxt {Mi reloj}
translate S CCOrderTimePerMoveTxt {Tiempo por movimiento falta el próximo control de tiempo}
translate S CCOrderStartDate {Empezar fecha}
translate S CCOrderOppTimeTxt {Reloj de los oponentes}
translate S CCDlgConfigRelay {Configurar observaciones ICCF}
translate S CCDlgConfigRelayHelp {Ir a las partidas de la página en http://www.iccf-webchess.com y mostrar la partida a ser observada. Si ves el tablero de ajedrez copia la URL desde tu explorador a la lista. !Una sola URL por línea!\nExample: http://www.iccf-webchess.com/MakeAMove.aspx?id=266452}

# Connect Hardware dialoges
translate S ExtHWConfigConnection {Configurar tablero externo}
translate S ExtHWPort {Puerto}
translate S ExtHWEngineCmd {Comando del motor}
translate S ExtHWEngineParam {Parámetro del motor}
translate S ExtHWShowButton {Mostrar botón}
translate S ExtHWHardware {Tablero}
translate S ExtHWNovag {Novag Citrine}
translate S ExtHWInputEngine {Tablero (Ext)}
translate S ExtHWNoBoard {Sin tablero}

# Input Engine dialogs
translate S IEConsole {Consola tablero (Ext)}
translate S IESending {Movimientos enviados por}
translate S IESynchronise {Sincronizar}
translate S IERotate  {Rotar}
translate S IEUnableToStart {Imposible empezar tablero (Ext):}

# Calculation of Variations
translate S DoneWithPosition {Hecho con la posición}
translate S Board {Tablero}
translate S showGameInfo {Mostrar información de la partida}
translate S autoResizeBoard {Tamaño automático del tablero}
translate S DockTop {Mover arriba}
translate S DockBottom {Mover abajo}
translate S DockLeft {Mover a la izquierda}
translate S DockRight {Mover a la derecha}
translate S Undock {Ventana flotante}
translate S ChangeIcon {Cambiar icono}
translate S More {Más}

# Drag & Drop
translate S CannotOpenUri {No se puede abrir la siguiente URI:}
translate S InvalidUri {Descartar contenido no es una lista URI válida.}
translate S UriRejected	{Los siguientes archivos fueron rechazados:}
translate S UriRejectedDetail {Sólo pueden manejarse los tipos de archivo listados:}
translate S EmptyUriList {Descartar. Contenido está vacío.}
translate S SelectionOwnerDidntRespond {Tiempo excedido durante la operación: el propietario de la selección no respondió.}
translate S PasteAnal {Pegar análisis}
translate S SortOpcodes {Ordenar códigos de operación}
translate S AddPosition {Añadir posición}
translate S FindPos {Encuentra la posición de juego más profunda}
translate S AnalPosition {Analizar posiciones}
translate S StripOpcodes {Separa códigos de operación}
translate S NoMoves {No hay movimientos desde esta posición}
translate S CountBestMoves {Contar los mejores movimientos}


### Formerly hard coded strings
# ====== Machine translated (AI), please check ======
# tcl/edit.tcl
translate S SetupBoard {Preparar posición}
translate S LeftButtonPaste {Botón izquierdo: pegar,}
translate S MiddleSelect {central: seleccionar,}
translate S RightButtonClear {derecho: borrar}
translate S SwapColours {Cambiar colores}
# tcl/end.tcl
translate S UpMove {Turno de    }
translate S SetFileExportText {Texto de exportación para archivos %s}
translate S LaTeXSystemOptions {Opciones del sistema LaTeX}
translate S CommandForS {Comando para %s:}
translate S ResetDefault {Restablecer valores predeterminados}
translate S ConvertNullMovesComments {Convertir jugadas nulas en comentarios}
translate S CharacterEncoding {Codificación de caracteres}
translate S PGNFile {un archivo PGN}
translate S HTMLFile {un archivo HTML}
translate S LaTeXFile {un archivo LaTeX}
translate S AddGames {Añadir partidas a %s}
translate S CreateS {Crear %s}
translate S SaveGameList {Guardar lista de partidas}
translate S Default {Predeterminado}
translate S SetGameInformation {Datos de la partida}
translate S ECOCode2 {Código ECO}
translate S AsLastGame {Como última partida}
translate S TextAtStart {Texto al principio del archivo %s}
translate S TextAtEnd {Texto al final del archivo %s}
# tcl/file.tcl
translate S OpeningReadOnly {Abriendo %s en solo lectura\n}
# tcl/file/bookmark.tcl
translate S NestFolders {Anidar carpetas}
# tcl/file/epd.tcl
translate S EPDFile {Archivo EPD: %s}
translate S EPDFileHasBeen {Este archivo EPD se ha modificado.\n¿Desea guardarlo?}
translate S AnalyzeEPD {Analizar EPD}
translate S AnalyzingWithSecsMove {Analizando con %s (%s s/jugada)}
translate S StripEPDOpcode {Eliminar un código EPD}
translate S EPDOpcodeRemovedFrom {Código EPD a eliminar de %s}
translate S StripEPDField {Eliminar un campo EPD}
# tcl/file/finder.tcl
translate S ScidRename {Scid: renombrar}
translate S NewName {Nuevo nombre}
# tcl/file/maint.tcl
translate S AllocateRatings {Asignar valoraciones}
translate S StrippingCannotUndone {La eliminación de %s no se puede deshacer.}
translate S EnterTagNameValue {Introduzca nombre y valor de la etiqueta}
translate S ScidAddedEloRatings {   Scid añadió %s valoraciones Elo en %s partidas.\n}
translate S NameFileAlreadyCompacted {   El archivo de nombres ya está compactado.\n}
translate S DoneN {   Hecho.\n}
translate S GameFileAlreadyCompacted {   El archivo de partidas ya está compactado.\n}
translate S Done {Hecho.}
translate S ReadWrite {%s (lectura/escritura)}
# tcl/file/recent.tcl
translate S NumberGamesGameHistory {Número de partidas en el historial}
translate S NumberPlayersHistory {Jugadores en el historial}
# tcl/file/spellchk.tcl
translate S ScidSpellcheckTitle {Scid: ortografía %s}
# tcl/game.tcl
translate S ThereNoGameEmpty {  No hay partidas en esa dirección: la base está vacía.}
translate S ThereNoGameCurrent {  No hay más partidas en esa dirección en el filtro.}
translate S GameAlreadyLoaded {  La partida %s ya está cargada.}
# tcl/main.tcl
translate S Promotion {Promoción}
translate S MoveDelay {Retardo entre jugadas}
translate S FicsWarningBoardDoesn {FICS: aviso, el tablero no muestra la posición de la partida actual}
# tcl/menus.tcl
translate S SelectUpTablebaseDirectories {Elija hasta 4 directorios de tablas de finales:}
translate S OptionsSaved {Opciones guardadas en %s}
translate S DefaultBasesCleared {Bases predeterminadas borradas}
translate S DefaultBasesNow {Bases predeterminadas: %s}
# tcl/search/board.tcl
translate S CheckTest {Prueba de jaque}
# tcl/search/header.tcl
translate S FIDETitle {Título FIDE %s}
translate S ResultS {Resultado: %s}
translate S ChooseECORange {Elegir rango ECO}
translate S GameEndAny {Cualquiera}
translate S GameEndCheckmate {Mate}
translate S GameEndStalemate {Ahogado}
# tcl/search/material.tcl
translate S QRBP {(%s = %s - %s; D=9 T=5 A=3 C=3 P=1)}
# tcl/tools/analysis.tcl
translate S SeqCount {Nº jugadas}
translate S MainPVVisualisationLength {Jugadas de la variante principal mostradas en secuencia}
translate S ColourBar {Barra color}
translate S HotKey {Atajo}
translate S MateInS {Mate en %s}
translate S MateInS2 {Mate en %s...}
translate S EngineThinkingTime {Tiempo de reflexión del motor}
translate S Mainboard {Tablero principal}
translate S ScidExeDir {Directorio de scid.exe}
translate S MiddleClickSeeMoves {\n\n\n     Clic central para ver las jugadas\n}
translate S LoadS {Carga CPU: %s }
translate S TBHits {Aciertos TB: %s }
translate S EngineInitWait {Espere unos segundos a que el motor se inicie.\n(Si no aparece ningún análisis, avance o retroceda una jugada.)}
translate S ConfigureEngine {Configurar motor}
translate S BoardArrows {Flechas}
translate S BoardSequential {Secuencia}
translate S BoardPosition {Posición final}
translate S EngineLogTitle {Registro de %s}
# tcl/tools/calvar.tcl
translate S InitialThinkingTime {Tiempo de reflexión inicial}
translate S VariationThinkingTime {Tiempo de reflexión por variante}
# tcl/tools/comp.tcl
translate S STournament {Torneo %s}
translate S SSGames {%s: %s partidas}
translate S SGames {%s partidas}
translate S VResult {%s - %s resultado: %s}
# tcl/tools/correspondence.tcl
translate S CorrespondenceChessOptionsWere {Opciones de ajedrez por correspondencia guardadas en: %s}
# tcl/tools/email.tcl
translate S ScidEmailManager {Scid: gestor de correo}
translate S OpponentList {Lista de rivales}
translate S Edit2 {Editar...}
translate S Delete2 {Borrar...}
translate S LoadGame2 {Cargar partida}
translate S SendEmail {Enviar correo...}
translate S ReceivedToday {Recibido hoy}
translate S SentToday {Enviado hoy}
translate S Settings {Ajustes}
translate S SendEmailUsing {Enviar con:}
translate S SMTPServer {Servidor SMTP:}
translate S SendmailProcess {Proceso sendmail:}
translate S EmailAddressFields {Campos de dirección de correo:}
translate S From {De:}
translate S EmailTimes {Fechas de correo de %s}
translate S From2 {De: }
translate S To {Para: }
translate S Subject {Asunto: }
translate S EmailMessageWasSent {El correo se ha enviado; se añadió una copia a %s}
translate S AddOpponentDetails {Añadir rival}
translate S EditOpponentDetails {Editar rival}
translate S EmailAddress {Correo electrónico: }
translate S GameNumbers {Números de partida: }
translate S Signature {Firma: }
translate S ScidEmailTimes {Scid: fechas de correo}
translate S SendEmail2 {Enviar correo a %s}
# tcl/tools/fics.tcl
translate S ConfigureFics2 {Configurar FICS}
translate S ScidOffersGraphDisabled {Scid: gráfico de ofertas desactivado durante una partida}
translate S ScidSmovesDisabledWhile {Scid: smoves desactivado durante una partida}
translate S ScidFollowDisabledWhile {Scid: follow+ desactivado durante una partida}
translate S ScidFollowNeedsPlayer {Scid: follow+ necesita un nombre de jugador}
translate S OffersDraw {%s ofrece tablas}
translate S FicsOffers {Ofertas de FICS}
translate S SForS {%s para %s}
translate S ExaminingGame {%s: %s - %s (examinando la partida %s)}
translate S NowExaminingGame {Examinando la partida %s}
translate S SSSGame {%s: %s - %s (partida %s: %s)}
translate S AwaitingOffer {Esperando oferta}
translate S SSSecs {%s (%s s)}
translate S NoOffers {Sin ofertas}
# tcl/tools/graphs.tcl
translate S StartYear {Año inicial}
translate S SinceS {Desde %s}
translate S StartELO {Elo inicial}
translate S ScoreGraph {Gráfico de evaluación}
translate S TimeGraphSeconds {Gráfico de tiempo (segundos)}
# tcl/tools/import.tcl
translate S ScidImportPGNGame {Scid: importar partida PGN}
translate S ScidImportingPGNFile {Scid: importando archivo PGN}
translate S ImportingFile {Importando el archivo %s\n}
translate S Successfully { con éxito.}
translate S Undo {Deshacer}
translate S Redo {Rehacer}
translate S SelectAll {Seleccionar todo}
translate S NImportedGame {\n%s partida importada}
translate S NImportedGames {\n%s partidas importadas}
# tcl/tools/inputengine.tcl
translate S ExternalHardwareOptionsWere {Opciones de hardware externo guardadas en: %s}
translate S StoreClock {Guardar reloj}
translate S Setup {Configuración}
# tcl/tools/optable.tcl
translate S GeneratingReport {Generando informe}
translate S AddOpeningReportFavorite {Añadir informe de apertura favorito}
translate S EnterNamePosition {Introduzca un nombre para esta posición}
translate S ExistingFavoriteReportNames {Informes favoritos existentes}
translate S GenerateReports {Generar informes...}
translate S SelectReportType2 {Elija el tipo de informe:}
translate S Full {Completo}
translate S CompactNoTheoryTable {Compacto (sin tabla teórica)}
translate S TheoryTableOnly {Solo tabla teórica}
translate S SelectReportFileFormat {Elija el formato del archivo:}
translate S SaveReportsFolder {Guardar los informes en la carpeta}
translate S GeneratingReports {Generando informes}
translate S GeneratingReportsPleaseWait {Generando informes. Espere, por favor...}
translate S None2 {ninguno}
# tcl/tools/preport.tcl
translate S GeneratePlayerReport {Generar informe de jugador}
translate S Player2 {Jugador:}
translate S Color {Color:}
translate S StartPosition {Posición inicial:}
translate S GameStart2 {Inicio de la partida}
translate S CurrentPosition {Posición actual}
translate S GeneratingReportInformation {Generando datos del informe}
translate S PlayerReportHelp {Ayuda del informe de jugador}
# tcl/tools/sergame.tcl
translate S SWins {Gana %s}
# tcl/tools/tablebase.tcl
translate S NNoSummaryTablebase {\nNo hay resumen para esta tabla de finales.}
translate S UGamesPerMillion {    %5u partidas por millón\n\n}
translate S SideLongest {Bando   Más larga  %     %     %\n}
translate S MoveMateWinDraw {turno     mate   Gana Tablas Pierde\n}
translate S White2 {Blancas    }
translate S Black2 {Negras     }
translate S MutualZugzwangs {Zugzwangs mutuos: }
translate S BlackDrawsWhiteLoses { Negras tablas, blancas pierden: }
translate S WhoeverMovesLoses { Quien mueve pierde:         }
translate S DN {%5d\n}
translate S TrainingModeResultsHidden {\n (Modo de entrenamiento; resultados ocultos)}
translate S OnlineNoResult {En línea: sin resultado}
translate S NSelectedZugzwangPositions {\nPosiciones de zugzwang seleccionadas:}
translate S WonSN {Victoria %s\n}
translate S DrawnSN {Tablas %s\n}
translate S LossSN {Derrota %s\n}
translate S OnlineResultNotFound {En línea: resultado no encontrado\nFEN no válido para Shredder\nPiezas blancas %s Piezas negras %s\n}
translate S OnlineResultNotFound2 {En línea: resultado no encontrado\n}
translate S CursedWin {Victoria (tablas 50 jug.) %s\n}
translate S BlessedLoss {Derrota (tablas 50 jug.) %s\n}
translate S TBNoResult {Sin resultado}
# ====== AI translated ======
# ====== AI translated ======
translate S CloudChessdbTip {Todas las jugadas conocidas con sus probabilidades de ganar, de chessdb.cn (unos 71 mil millones de posiciones)}
# ====== AI translated ======
translate S CloudLichessTip {Hasta 5 variantes de motor de las evaluaciones en la nube de Lichess (unos 320 millones de posiciones)}
# ====== AI translated ======
# ====== AI translated ======
translate S CloudCacheUsed {Caché usada}
# ====== AI translated ======
translate S CloudOff {Sin conexión, no está en la caché}
# ====== AI translated ======
translate S CloudArrow {Flecha al pasar el ratón}
# ====== AI translated ======
translate S CloudMaxAge {Actualizar la caché tras}
# ====== AI translated ======
translate S CloudDay {1 día}
# ====== AI translated ======
translate S CloudDays {%d días}
# ====== AI translated ======
translate S CloudArrowColour {Color de la flecha...}
# ====== AI translated ======
translate S CloudEval {Eval.}
# ====== AI translated ======
translate S CloudLine {Variante}
# ====== AI translated ======
translate S CloudMove {Movim.}
# ====== AI translated ======
translate S CloudScore {Puntu.}
# ====== AI translated ======
translate S CloudClear {Vaciar la caché}
# ====== AI translated ======
translate S CloudClearAsk {¿Borrar todas las posiciones recibidas de los servidores?\nLas posiciones que vienen con Scid se conservan.}
# ====== AI translated ======
translate S CloudOnlineTip {Preguntar al servidor por las posiciones que no están en la caché}
# ====== AI translated ======
translate S CloudOnline {En línea}
# ====== AI translated ======
translate S CloudCache {Caché}
# ====== AI translated ======
translate S CloudOffline {Sin conexión/caché}
# ====== AI translated ======
translate S CloudWait {Conectando con el servidor}
# ====== AI translated ======
translate S CloudNoConnection {Sin conexión}
# ====== AI translated ======
translate S CloudUnknown {Posición desconocida}
# ====== TODO To be translated ======
translate S CloudTraining {Training: play for the side to move}
# ====== TODO To be translated ======
translate S CloudTrainingMode {Training with Lichess Masters/Games}
# ====== TODO To be translated ======
translate S CloudTrainingMost {Most frequent move}
# ====== TODO To be translated ======
translate S CloudTrainingRandom {Random, as often as played}
# ====== TODO To be translated ======
translate S CloudOutOfBook {Out of book}
# ====== TODO To be translated ======
translate S CloudBlocked {Too many requests, Lichess asks to wait a minute}
# ====== TODO To be translated ======
translate S CloudFilter {Lichess Games filter...}
# ====== TODO To be translated ======
translate S CloudDownload {Download Lichess games}
# ====== TODO To be translated ======
translate S CloudDownloadUser {Lichess user name:}
# ====== TODO To be translated ======
translate S CloudDownloadMax {Newest games (empty: all):}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate S CloudDownloadStart {Download}
# ====== TODO To be translated ======
translate S CloudDownloading {Downloading: %d KB}
# ====== TODO To be translated ======
translate S CloudDownloadNoUser {Lichess user not found}
# ====== TODO To be translated ======
translate S CloudBroadcast {Lichess broadcasts}
# ====== TODO To be translated ======
translate S CloudBroadcastMonths {Monthly databases: all official Lichess broadcasts since 2020}
# ====== TODO To be translated ======
translate S CloudBroadcastFrom {From}
# ====== TODO To be translated ======
translate S CloudBroadcastTo {to}
# ====== TODO To be translated ======
translate S CloudBroadcastTours {Tournaments}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate S CloudBroadcastName {Tournament}
# ====== TODO To be translated ======
translate S CloudBroadcastPlayers {Top players}
# ====== TODO To be translated ======
translate S CloudBroadcastGet {Download selected}
# ====== TODO To be translated ======
translate S CloudBroadcastTotal {Total: %s MB, %s games}
# ====== TODO To be translated ======
translate S CloudBroadcastSelected {Selected tournaments: %d, games: %s}
# ====== TODO To be translated ======
translate S CloudBroadcastPreview {Players}
# ====== TODO To be translated ======
translate S CloudBroadcastAllPlayers {All players}
# ====== TODO To be translated ======
translate S CloudBroadcastPerf {Performance}
# ====== TODO To be translated ======
translate S CloudBroadcastHead {# Ti Name Elo Fed Pts Perf +/-}
# ====== TODO To be translated ======
translate S CloudBroadcastAge {%d years}
# ====== TODO To be translated ======
translate S CloudBroadcastRank {Rank}
# ====== TODO To be translated ======
translate S CloudBroadcastPoints {Points}
# ====== TODO To be translated ======
translate S CloudBroadcastGamesHead {# Col Res Moves Ti Opponent Elo Fed +/-}
# ====== TODO To be translated ======
# ====== TODO To be translated ======
# ====== TODO To be translated ======
translate S CloudBroadcastOngoing {Ongoing}
# ====== TODO To be translated ======
translate S CloudBroadcastPast {Finished}
# ====== TODO To be translated ======
translate S CloudBroadcastStandings {Standings}
# ====== TODO To be translated ======
translate S CloudBroadcastStandingsTip {The official standings of the tournament in the web browser}
# ====== TODO To be translated ======
translate S CloudBroadcastGroup {No players yet: this part has no games yet. It belongs to "%s":}
# ====== TODO To be translated ======
translate S CloudBroadcastLive {live}
# ====== TODO To be translated ======
translate S CloudBroadcastNoPlayers {Lichess has no list of players for this tournament.}
# ====== TODO To be translated ======
translate S CloudBroadcastFound {%d tournaments from Lichess}
# ====== TODO To be translated ======
translate S CloudBroadcastImport {importing}
# ====== TODO To be translated ======
translate S CloudBroadcastDone {Download finished}
# ====== TODO To be translated ======
translate S CloudBroadcastSkipped {Chess960 games left out: %d}
# ====== TODO To be translated ======
translate S CloudBroadcastZstd {The program zstd is needed to unpack the monthly databases.\nPlease install it (on Linux the package "zstd").}
# ====== TODO To be translated ======
translate S CloudDownloadReadOnly {The current database is read-only or not open.}
# ====== TODO To be translated ======
translate S CloudSpeeds {Time control}
# ====== TODO To be translated ======
translate S CloudRatings {Average rating}
# ====== TODO To be translated ======
translate S CloudRapid {Rapid}
# ====== TODO To be translated ======
translate S CloudClassical {Classical}
# ====== TODO To be translated ======
translate S CloudCorrespondence {Correspondence}
# ====== TODO To be translated ======
translate S CloudToken {Lichess token...}
# ====== TODO To be translated ======
translate S CloudNoToken {Lichess token missing}
# ====== TODO To be translated ======
translate S CloudTokenBad {Lichess token not accepted}
# ====== TODO To be translated ======
translate S CloudTokenNeeded {The Lichess opening explorer needs a free personal token. Click here to enter it.}
# ====== TODO To be translated ======
translate S CloudTokenHelp {The Lichess opening explorer only answers with a personal token.\n\n"Create token" opens the Lichess page for it (log in first).\nDo not tick any of the boxes there, just click the button at the bottom.\nThen copy the token (it starts with lip_) into this field.\n\nWithout ticked boxes, the token can only read public data.\n\nThe token also makes "Download Lichess Games" faster:\n30 instead of 20 games a second, 60 for your own games.}
# ====== TODO To be translated ======
translate S CloudTokenCreate {Create token...}
translate S WhiteDrawsBlackLoses { Blancas tablas, negras pierden: }
# tcl/tools/tacgame.tcl
translate S FischerChess {Ajedrez Fischer}
translate S RandomPawns {Peones aleatorios}
translate S PhalanxRandomPawns {Phalanx (peones aleatorios %s)}
# tcl/tools/uci.tcl
translate S UCIConfigure {Configuración UCI %s}
# tcl/utils/date.tcl
translate S ScidChooseDate {Scid: elegir fecha}
# tcl/utils/font.tcl
translate S ScidFont {Scid: fuente %s}
translate S Sample {Ejemplo}
translate S FontStyle {Estilo de fuente}
# tcl/utils/selectcolor.tcl
translate S PickFromScreen {Tomar de la pantalla}
translate S BaseColours {Colores básicos}
translate S UserColours {Colores propios}
translate S ColourSelectors {Selectores de color}
# tcl/utils/sound.tcl
translate S ScidSoundOptions {Scid: opciones de sonido}
translate S ScidCouldNotFind {Scid no encontró el paquete Snack. Sonido desactivado.}
translate S PlayTickTockSound {Sonido de tic-tac en lugar de la jugada}
translate S SoundSystem {Sistema de sonido}
translate S SnackSoundDevice {Dispositivo Snack}
translate S SoundCommand {Comando audio}
translate S SoundNone {Sin sonido}
translate S SoundUseCommand {Comando}
# tcl/windows/book.tcl
translate S STuning {Ajuste de %s}
translate S MovesOtherBookPositions {Jugadas que llevan a otras posiciones del libro}
# tcl/windows/eco.tcl
translate S GamesClassified {%s / %s partidas clasificadas}
# tcl/windows/gamelist.tcl
translate S ScidMoveGame {Scid: ir a la partida N}
translate S MoveGame {Ir a la partida N}
translate S AddColumn {Añadir columna}
translate S RemoveColumn {Quitar columna}
# tcl/windows/switcher.tcl
translate S SwitcherColour {Color del selector de bases}
translate S CurrentGameColour {Color de la partida actual}
translate S ChooseDatabaseType {Elegir tipo de base}
translate S BaseTypeNames {{Desconocido} {Base temporal} {Portapapeles} {Archivo PGN} {Mis partidas} {Base grande} {Ajedrez por correspondencia} {Ajedrez de computadoras} {Índice de partidas} {Colección de un jugador} {Torneo} {Internet} {Partidas de GM} {Partidas de MI} {Partidas blitz} {Táctica} {Finales} {Aperturas con blancas} {Aperturas con negras} {Aperturas con ambos colores} {Teoría: 1.c4} {Teoría: 1.d4} {Teoría: 1.d4 d5} {Teoría: gambito de dama rehusado} {Teoría: eslava} {Teoría: 1.d4 Cf6} {Teoría: 1.e4} {Teoría: siciliana} {Teoría: siciliana 1.e4 c5 2.Cf3 d6 3.d4} {Teoría: Caro-Kann} {Teoría: francesa} {Teoría: partidas abiertas}}
# tcl/windows/tree.tcl
translate S MoveComment {Comentario de jugada}
translate S PositionComment {Comentario de posición}

}
# end of spanish.tcl
