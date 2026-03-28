#Requires AutoHotkey v2.0
#SingleInstance Force

; RU: ДИРЕКТИВЫ КОМПИЛЯТОРА (Для Ahk2Exe)
; EN: COMPILER DIRECTIVES (For Ahk2Exe)
;@Ahk2Exe-SetMainIcon icon.ico
;@Ahk2Exe-SetDescription Media Optimizer GUI
;@Ahk2Exe-SetVersion 2.5

; RU: ПРОВЕРКА ИКОНКИ ДЛЯ НЕ СКОМПИЛИРОВАННОГО СКРИПТА
; EN: ICON CHECK FOR UNCOMPILED SCRIPT
if FileExist(A_ScriptDir "\icon.ico") {
    TraySetIcon(A_ScriptDir "\icon.ico")
}

; RU: НАСТРОЙКИ И ЛОКАЛИЗАЦИЯ
; EN: SETTINGS AND LOCALIZATION
global IniFile := A_ScriptDir "\settings.ini"
global CurrentLang := "ru"

try {
    CurrentLang := IniRead(IniFile, "Settings", "Language", "ru")
}

; RU: Цветовая палитра интерфейса
; EN: Interface color palette
global C_Bg := "1E1E1E"
global C_Txt := "E0E0E0"
global C_TxtMuted := "888888"
global C_RedBtn := "CC1118"
global C_RedBorder := "A31515"
global C_InputBg := "161616"

; RU: Глобальный массив словаря
; EN: Global dictionary array
global AppStrings := Map(
    "ru", Map(
        "AppTitle", "Media Optimizer GUI 2.5",
        "SrcPath", "Источник:",
        "DestPath", "Назначение:",
        "Browse", "Обзор",
        "Modes", "Режимы обработки",
        "Photos", "Фото",
        "Videos", "Видео",
        "Others", "Другое",
        "Compress", "Сжать",
        "Copy", "Копировать",
        "Skip", "Пропустить",
        "VidSet", "Настройки видео",
        "Codec", "Кодек",
        "VidPx", "Режим видео",
        "Bitrate", "Битрейт",
        "Suffix", "Суффикс",
        "AudioMode", "Режим аудио",
        "ImgSet", "Настройки фото",
        "ImgPx", "Разрешение фото",
        "Quality", "Качество",
        "Options", "Опции",
        "DelOrig", "Удалить оригиналы",
        "AutoOpen", "Открыть папку",
        "AutoOff", "Выключить ПК",
        "StartBtn", "СТАРТ",
        "Waiting", "Ожидание...",
        "DragHere", "Перетащите сюда файлы или нажмите для выбора",
        "SelectFiles", "Выбрать...",
        "MenuFile", "Файл",
        "MenuOpen", "Открыть",
        "MenuExit", "Выход",
        "MenuLang", "Язык",
        "MenuHelp", "Помощь",
        "MenuHelpText", "Справка",
        "DepTitle", "Отсутствуют компоненты",
        "Done", "Готово!",
        "ProcFinished", "Очередь обработки завершена!",
        "Error", "Ошибка",
        "InvalidSrc", "Неверная исходная папка.",
        "FailDest", "Не удалось создать папку назначения.",
        "Processing", "Обработка: ",
        "ManDirReq", "Пожалуйста, установите ffmpeg и magick",
        "RestartReq", "Установка завершена. Перезапуск.",
        "ShowLogs", "Показать логи",
        "FileProc", "Обработка файлов",
        "SelectAll", "Выбрать все",
        "Cancel", "Отмена",
        "Save", "Сохранить",
        "LogFound", "Обнаружено папок: ",
        "LogFiles", ", файлов: ",
        "LogToProc", ", к обработке: ",
        "LogSkip", "[ПРОПУСК]",
        "LogExist", "[ПРОПУЩЕН СУЩЕСТВУЮЩИЙ]",
        "LogCompress", "[СЖАТИЕ]",
        "LogCopy", "[КОПИЯ]",
        "LogErr", "[ОШИБКА] Не удалось обработать ",
        "LogCopyFallback", ". Попытка копирования...",
        "LogCopyOk", "[КОПИЯ ВМЕСТО ОШИБКИ] Успешно скопирован.",
        "LogCrit", "[КРИТИЧЕСКАЯ ОШИБКА] Копирование также не удалось.",
        "LogDone", "=== ОБРАБОТКА ЗАВЕРШЕНА ===",
        "HelpContent", "Media Optimizer v2.5`n`n"
        . "Утилита для пакетного сжатия и конвертации фото и видео с сохранением исходной структуры папок.`n`n"
        . "Базовые параметры командной строки (CLI):`n"
        . "-source / -src 'путь' : исходная папка для обработки`n"
        . "-dest / -dst 'путь' : папка назначения (по умолчанию создается папка optimized)`n"
        . "-process_photos / -pp N : режим для фото (1=сжимать, 0=копировать, -1=пропускать)`n"
        . "-process_videos / -pv N : режим для видео (1=сжимать, 0=копировать, -1=пропускать)`n"
        . "-copy_others / -co N : режим для прочих файлов (1=копировать, 0=пропускать)`n"
        . "-photo_px / -ppx N : максимальная сторона фото в пикселях`n"
        . "-video_px / -vpx N : целевая меньшая сторона видео в пикселях`n"
        . "-video_mode / -vm N : кодек видео (1=H.264, 2=H.265)`n"
        . "-video_bitrate / -vb 'X' : максимальный битрейт видео (например: 20M, 15M, 5M)`n"
        . "-jpg_quality / -jq N : качество JPG (2-31, чем меньше тем лучше)`n"
        . "-suffix / -s 'X' : суффикс для добавления к имени файла`n"
        . "-autoopen / -ao N : автоматически открыть папку по завершении (1 или 0)`n"
        . "-delete / -del N : удалить исходные файлы после обработки (1 или 0)`n"
        . "-autooff / -off N : автоматическое выключение ПК (1 или 0)`n"
        . "-noenc : принудительно отключить аппаратное ускорение видеокарты`n`n"
        . "Дополнительные форматы (CLI):`n"
        . "-ext_ffmpeg / -ef 'ext1,ext2' : произвольные форматы фото для FFmpeg (напр. bmp,ico)`n"
        . "-ext_magick / -em 'ext1,ext2' : произвольные форматы фото для ImageMagick (напр. cr2,dng)`n"
        . "-ext_video / -ev 'ext1,ext2' : произвольные видео форматы (напр. flv,rmvb)`n`n"
        . "ПРИМЕРЫ ЗАПУСКА:`n`n"
        . "1) Базовое сжатие фото и видео с сохранением в подпапку:`nmediaoptimizer.exe -src 'D:\Media' -pv 1 -pp 1`n`n"
        . "2) Только конвертация RAW фото через ImageMagick с удалением оригиналов:`nmediaoptimizer.exe -src 'C:\Photo' -pv -1 -co -1 -em 'dng,cr2' -del 1`n`n"
        . "3) Максимальное сжатие видео H.265 с битрейтом 5M и пропуском фото:`nmediaoptimizer.exe -src 'E:\Vid' -pp -1 -co -1 -pv 1 -vm 2 -vb '5M'`n`n"
        . "4) Безопасная замена видео на месте (без суффикса, с удалением исходников):`nmediaoptimizer.exe -src 'D:\Archive' -pv 1 -pp -1 -co -1 -s '' -del 1`n`n"
        . "5) Конвертация кастомных форматов видео (FLV, RMVB) в современный MP4:`nmediaoptimizer.exe -src 'D:\OldVideos' -ev 'flv,rmvb' -pv 1`n`n"
        . "6) Создание превью фото 1280px с сильным сжатием (качество 15):`nmediaoptimizer.exe -src 'C:\Pic' -pv -1 -pp 1 -ppx 1280 -jq 15`n`n"
        . "7) Режим чистого бэкапа (копирование всего без сжатия):`nmediaoptimizer.exe -src 'D:\Work' -dst 'F:\Backup' -pp 0 -pv 0 -co 1`n`n"
        . "8) Замена аудио во всех видео на MP3 128k:`nmediaoptimizer.exe -src 'C:\Vids' -acodec mp3 -abitrate 128`n`n"
        . "9) Использование процессора (CPU) вместо видеокарты для лучшей совместимости:`nmediaoptimizer.exe -src 'D:\V' -noenc`n`n"
        . "10) Тихий автозапуск (Drag&Drop на ярлык): если перетащить файлы на ярлык, они обработаются в фоне в той же папке, и программа закроется без диалогов. ПК не выключится, если не добавить -off 1 в свойства ярлыка.",
        "TT_Src", "Укажите папку с исходными файлами",
        "TT_Dest", "Укажите папку для сохранения",
        "TT_Drop", "Перетащите файлы сюда",
        "TT_ModesPhoto", "Действие для изображений",
        "TT_ModesVideo", "Действие для видеофайлов",
        "TT_ModesOther", "Действие для остальных файлов",
        "TT_Start", "Запустить процесс обработки",
        "TT_OptBtn", "Открыть окно настроек",
        "TT_ImgPx", "Максимальное разрешение фото",
        "TT_Quality", "Степень сжатия изображений",
        "TT_Codec", "Формат кодирования видео",
        "TT_VidPx", "Максимальное разрешение видео",
        "TT_Bitrate", "Ограничение битрейта видео",
        "TT_Audio", "Параметры сжатия аудио",
        "TT_Suffix", "Суффикс для обработанных файлов",
        "TT_AutoOpen", "Открыть папку после завершения",
        "TT_DelOrig", "Удалить оригинальные файлы",
        "TT_AutoOff", "Выключить ПК после завершения",
        "TT_Ext", "Форматы для обработки"
    ),
    "en", Map(
        "AppTitle", "Media Optimizer GUI 2.5",
        "SrcPath", "Source Path:",
        "DestPath", "Dest Path:",
        "Browse", "Browse",
        "Modes", "Processing Modes",
        "Photos", "Photos",
        "Videos", "Videos",
        "Others", "Others",
        "Compress", "Compress",
        "Copy", "Copy",
        "Skip", "Skip",
        "VidSet", "Video Settings",
        "Codec", "Codec",
        "VidPx", "Video Mode",
        "Bitrate", "Bitrate",
        "Suffix", "Suffix",
        "AudioMode", "Audio Mode",
        "ImgSet", "Photo Settings",
        "ImgPx", "Photo Res",
        "Quality", "Quality",
        "Options", "Options",
        "DelOrig", "Delete originals",
        "AutoOpen", "Open folder",
        "AutoOff", "Shutdown PC",
        "StartBtn", "START",
        "Waiting", "Waiting...",
        "DragHere", "Drag and drop files here or click to browse",
        "SelectFiles", "Select...",
        "MenuFile", "File",
        "MenuOpen", "Open",
        "MenuExit", "Exit",
        "MenuLang", "Language",
        "MenuHelp", "Help",
        "MenuHelpText", "Help Dialog",
        "DepTitle", "Missing Dependencies",
        "Done", "Done!",
        "ProcFinished", "Processing queue finished!",
        "Error", "Error",
        "InvalidSrc", "Invalid Source Path.",
        "FailDest", "Failed to create destination folder.",
        "Processing", "Processing: ",
        "ManDirReq", "Please install ffmpeg and magick",
        "RestartReq", "Installation finished. Restarting.",
        "ShowLogs", "Show Logs",
        "FileProc", "File Processing",
        "SelectAll", "Select All",
        "Cancel", "Cancel",
        "Save", "Save",
        "LogFound", "Found folders: ",
        "LogFiles", ", files: ",
        "LogToProc", ", to process: ",
        "LogSkip", "[SKIP]",
        "LogExist", "[SKIPPED EXISTING]",
        "LogCompress", "[COMPRESS]",
        "LogCopy", "[COPY]",
        "LogErr", "[ERROR] Failed to process ",
        "LogCopyFallback", ". Attempting to copy...",
        "LogCopyOk", "[COPY INSTEAD OF ERROR] Successfully copied.",
        "LogCrit", "[CRITICAL ERROR] Copying also failed.",
        "LogDone", "=== PROCESSING FINISHED ===",
        "HelpContent", "Media Optimizer v2.5`n`n"
        . "Utility for batch compression and conversion of media files keeping original folder structure.`n`n"
        . "Command line arguments (CLI):`n"
        . "-source / -src 'path' : source folder`n"
        . "-dest / -dst 'path' : destination folder (creates optimized by default)`n"
        . "-process_photos / -pp N : action for photos (1=compress, 0=copy, -1=skip)`n"
        . "-process_videos / -pv N : action for videos (1=compress, 0=copy, -1=skip)`n"
        . "-copy_others / -co N : action for other files (1=copy, 0=skip)`n"
        . "-photo_px / -ppx N : maximum photo resolution`n"
        . "-video_px / -vpx N : maximum video resolution on smaller side`n"
        . "-video_mode / -vm N : video encoding format (1=H.264, 2=H.265)`n"
        . "-video_bitrate / -vb 'X' : video bitrate limit (e.g. 20M, 15M, 5M)`n"
        . "-jpg_quality / -jq N : JPG quality (2-31, lower is better)`n"
        . "-suffix / -s 'X' : suffix for processed files`n"
        . "-autoopen / -ao N : open destination folder when done (1 or 0)`n"
        . "-delete / -del N : delete original files (1 or 0)`n"
        . "-autooff / -off N : shutdown computer when done (1 or 0)`n"
        . "-noenc : forcefully disable hardware acceleration`n`n"
        . "Custom Formats (CLI):`n"
        . "-ext_ffmpeg / -ef 'ext1,ext2' : custom photo formats for FFmpeg (e.g. bmp,ico)`n"
        . "-ext_magick / -em 'ext1,ext2' : custom photo formats for ImageMagick (e.g. cr2,dng)`n"
        . "-ext_video / -ev 'ext1,ext2' : custom video formats (e.g. flv,rmvb)`n`n"
        . "EXAMPLES:`n`n"
        . "1) Basic photo and video compression into a subfolder:`nmediaoptimizer.exe -src 'D:\Media' -pv 1 -pp 1`n`n"
        . "2) Convert RAW photos via ImageMagick and delete originals:`nmediaoptimizer.exe -src 'C:\Photo' -pv -1 -co -1 -em 'dng,cr2' -del 1`n`n"
        . "3) Max compression for videos (H.265, 5M) skipping photos:`nmediaoptimizer.exe -src 'E:\Vid' -pp -1 -co -1 -pv 1 -vm 2 -vb '5M'`n`n"
        . "4) Safe in-place video replacement (no suffix, delete originals):`nmediaoptimizer.exe -src 'D:\Archive' -pv 1 -pp -1 -co -1 -s '' -del 1`n`n"
        . "5) Convert custom legacy video formats (FLV, RMVB) to MP4:`nmediaoptimizer.exe -src 'D:\OldVideos' -ev 'flv,rmvb' -pv 1`n`n"
        . "6) Generate low-quality 1280px photo previews:`nmediaoptimizer.exe -src 'C:\Pic' -pv -1 -pp 1 -ppx 1280 -jq 15`n`n"
        . "7) Clean backup mode (copy everything without compression):`nmediaoptimizer.exe -src 'D:\Work' -dst 'F:\Backup' -pp 0 -pv 0 -co 1`n`n"
        . "8) Replace audio in all videos to MP3 128k:`nmediaoptimizer.exe -src 'C:\Vids' -acodec mp3 -abitrate 128`n`n"
        . "9) Use CPU instead of GPU hardware acceleration for better compatibility:`nmediaoptimizer.exe -src 'D:\V' -noenc`n`n"
        . "10) Silent Auto-run (Shortcut Drag&Drop): dropping files onto the executable shortcut processes them in the background in the same folder and exits silently. It will NOT shutdown the PC unless -off 1 is added to the shortcut properties.",
        "TT_Src", "Source folder containing files",
        "TT_Dest", "Destination folder for processed files",
        "TT_Drop", "Drag and drop files here",
        "TT_ModesPhoto", "Action for images",
        "TT_ModesVideo", "Action for video files",
        "TT_ModesOther", "Action for other files",
        "TT_Start", "Start processing media files",
        "TT_OptBtn", "Open advanced settings",
        "TT_ImgPx", "Maximum photo resolution",
        "TT_Quality", "Image compression level",
        "TT_Codec", "Video encoding format",
        "TT_VidPx", "Maximum video resolution",
        "TT_Bitrate", "Video bitrate limit",
        "TT_Audio", "Audio compression parameters",
        "TT_Suffix", "Suffix for processed files",
        "TT_AutoOpen", "Open destination folder when done",
        "TT_DelOrig", "Delete original files",
        "TT_AutoOff", "Shutdown computer when done",
        "TT_Ext", "File formats to process"
    )
)

; RU: Функция локализации по ключу
; EN: Localization function by key
L(key) {
    if AppStrings[CurrentLang].Has(key)
        return AppStrings[CurrentLang][key]
    return key
}

; RU: ГЛОБАЛЬНЫЕ ПЕРЕМЕННЫЕ состояния и путей
; EN: GLOBAL VARIABLES for state and paths
global FfmpegPath := ""
global FfprobePath := ""
global MagickPath := ""
global UseNvenc := false
global ForceNoEnc := false

global CmdAudioCodec := ""
global CmdAudioBitrate := ""

global CmdExtFfmpeg := ""
global CmdExtMagick := ""
global CmdExtVideo := ""

global PhotoExtList := ["jpg", "jpeg", "png", "gif", "tiff", "webp", "heic", "heif", "avif", "svg"]
global VideoExtList := ["mp4", "mkv", "mov", "avi", "wmv", "ts", "webm"]
global ActivePhotoExts := ""
global ActiveVideoExts := ""

global SimplePhotosList := ""
global ComplexPhotosList := ""
global VideosList := ""

global DroppedFilesMode := false
global ShortcutDropMode := false
global CmdAutoOffExplicit := -1
global SpecificFilesList := []
global IsProcessing := false
global LastProcessedFile := ""

; RU: СИСТЕМА ВСПЛЫВАЮЩИХ ПОДСКАЗОК
; EN: TOOLTIP SYSTEM
global ToolTips := Map()
OnMessage(0x0200, OnMouseMove)

AddToolTip(hwnd, text) {
    if (hwnd && text != "")
        ToolTips[hwnd] := text
}

OnMouseMove(wParam, lParam, msg, hwnd) {
    static PrevHwnd := 0
    if (hwnd == PrevHwnd)
        return
    PrevHwnd := hwnd
    if ToolTips.Has(hwnd) {
        ToolTip(ToolTips[hwnd])
    } else {
        ToolTip()
    }
}

; RU: ФУНКЦИИ ЧТЕНИЯ И ЗАПИСИ НАСТРОЕК
; EN: SETTINGS READ AND WRITE FUNCTIONS
LoadSetting(key, defaultVal) {
    try return IniRead(IniFile, "Settings", key, defaultVal)
    return defaultVal
}

SafeLoadInt(key, defaultVal) {
    val := LoadSetting(key, defaultVal)
    val := RegExReplace(String(val), "\D", "")
    if (val != "" && IsInteger(val))
        return Integer(val)
    return Integer(defaultVal)
}

SaveConfig(ctrl, *) {
    try IniWrite(ctrl.Value, IniFile, "Settings", ctrl.Name)
}

SavePathConfig(name, val) {
    try IniWrite(val, IniFile, "Settings", name)
}

; RU: ПРИМЕНЕНИЕ ТЕМНОЙ ТЕМЫ ДЛЯ ОКОН И МЕНЮ
; EN: APPLY DARK THEME TO WINDOWS AND MENUS
ApplyTheme(guiObj) {
    global C_Bg, C_Txt
    guiObj.BackColor := C_Bg
    guiObj.SetFont("c" C_Txt)
    
    if (VerCompare(A_OSVersion, "10.0.17763") >= 0) {
        attr := (VerCompare(A_OSVersion, "10.0.18985") >= 0) ? 20 : 19
        isDark := 1
        DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", guiObj.Hwnd, "Int", attr, "Int*", isDark, "Int", 4)
    }

    bgr := 0x1E1E1E
    bgr_converted := ((bgr & 0xFF0000) >> 16) | (bgr & 0x00FF00) | ((bgr & 0x0000FF) << 16)
    hBrush := DllCall("CreateSolidBrush", "UInt", bgr_converted, "Ptr")
    
    hMenu := DllCall("GetMenu", "Ptr", guiObj.Hwnd, "Ptr")
    if (hMenu) {
        cbSize := (A_PtrSize == 8) ? 40 : 28
        mi := Buffer(cbSize, 0)
        NumPut("UInt", cbSize, mi, 0)
        NumPut("UInt", 0x00000002, mi, 4)
        NumPut("Ptr", hBrush, mi, 16)
        DllCall("SetMenuInfo", "Ptr", hMenu, "Ptr", mi)
        DllCall("DrawMenuBar", "Ptr", guiObj.Hwnd)
    }
}

; RU: СОЗДАНИЕ КАСТОМНЫХ КНОПОК
; EN: CREATION OF CUSTOM BUTTONS
CreateCustomBtn(guiObj, x, y, w, h, text, bgColor, textColor, borderColor, callback, fontOpts := "") {
    if (borderColor != "") {
        guiObj.Add("Text", "x" x " y" y " w" w " h" h " Background" borderColor)
        btn := guiObj.Add("Text", "x" (x+1) " y" (y+1) " w" (w-2) " h" (h-2) " Background" bgColor " c" textColor " Center +0x200", text)
    } else {
        btn := guiObj.Add("Text", "x" x " y" y " w" w " h" h " Background" bgColor " c" textColor " Center +0x200", text)
    }
    if (fontOpts != "") {
        btn.SetFont(fontOpts)
    }
    btn.OnEvent("Click", callback)
    return btn
}

; RU: СОЗДАНИЕ ГРУППИРУЮЩИХ РАМОК
; EN: CREATION OF GROUP BOXES
CreateGroupBox(guiObj, x, y, w, h, title, titleW) {
    global C_RedBorder, C_Bg, C_TxtMuted
    guiObj.Add("Text", "x" x " y" y " w" w " h" h " Background" C_RedBorder)
    guiObj.Add("Text", "x" (x+1) " y" (y+1) " w" (w-2) " h" (h-2) " Background" C_Bg)
    titleCtrl := guiObj.Add("Text", "x" (x+15) " y" (y-7) " w" titleW " h15 Background" C_Bg " c" C_TxtMuted " Center", title)
    return titleCtrl
}

; RU: ЗАГРУЗКА РАСШИРЕНИЙ И РАЗДЕЛЕНИЕ НА ПРОСТЫЕ И СЛОЖНЫЕ
; EN: LOAD EXTENSIONS AND SEPARATE INTO SIMPLE AND COMPLEX
LoadActiveExtensions() {
    global ActivePhotoExts := "", ActiveVideoExts := ""
    global SimplePhotosList := "", ComplexPhotosList := ""
    global CmdExtFfmpeg, CmdExtMagick, CmdExtVideo
    
    for ext in PhotoExtList {
        if (SafeLoadInt("Ext_" ext, 1)) {
            ActivePhotoExts .= ext ","
            if (ext = "heic" || ext = "heif" || ext = "avif" || ext = "svg" || ext = "flif" || ext = "bpg") {
                ComplexPhotosList .= ext ","
            } else {
                SimplePhotosList .= ext ","
            }
        }
    }
    for ext in VideoExtList {
        if (SafeLoadInt("Ext_" ext, 1))
            ActiveVideoExts .= ext ","
    }
    
    if (CmdExtFfmpeg != "")
        SimplePhotosList .= "," StrLower(CmdExtFfmpeg)
    if (CmdExtMagick != "")
        ComplexPhotosList .= "," StrLower(CmdExtMagick)
    if (CmdExtVideo != "")
        ActiveVideoExts .= "," StrLower(CmdExtVideo)
    
    global SimplePhotosList := Trim(SimplePhotosList, ",")
    global VideosList := Trim(ActiveVideoExts, ",")
    
    complexFallback := "heif,avif,svg,flif,bpg"
    global ComplexPhotosList := Trim(ComplexPhotosList, ",")
    if (ComplexPhotosList == "")
        ComplexPhotosList := complexFallback
    else
        ComplexPhotosList .= "," complexFallback
}
LoadActiveExtensions()

; RU: ИНИЦИАЛИЗАЦИЯ ГЛАВНОГО ОКНА
; EN: MAIN WINDOW INITIALIZATION
global MainGui := Gui("+Resize -MaximizeBox", L("AppTitle"))
ApplyTheme(MainGui)
MainGui.OnEvent("DropFiles", GuiDropFiles)
MainGui.OnEvent("Close", (*) => ExitApp())

MyMenuBar := MenuBar()
FileMenu := Menu()
FileMenu.Add(L("MenuOpen"), (*) => BrowseSource())
FileMenu.Add(L("MenuExit"), (*) => ExitApp())
MyMenuBar.Add(L("MenuFile"), FileMenu)

LangMenu := Menu()
LangMenu.Add("Русский", SetLangRu)
LangMenu.Add("English", SetLangEn)
MyMenuBar.Add(L("MenuLang"), LangMenu)

HelpMenu := Menu()
HelpMenu.Add(L("MenuHelpText"), ShowHelpDialog)
MyMenuBar.Add(L("MenuHelp"), HelpMenu)
MainGui.MenuBar := MyMenuBar

SetLangRu(*) {
    IniWrite("ru", IniFile, "Settings", "Language")
    Reload()
}

SetLangEn(*) {
    IniWrite("en", IniFile, "Settings", "Language")
    Reload()
}

; RU: ЭЛЕМЕНТЫ ГЛАВНОГО ОКНА (Пути и Drop-зона)
; EN: MAIN WINDOW ELEMENTS (Paths and Drop zone)
tSrc := MainGui.Add("Text", "x15 y15 w80 c" C_TxtMuted, L("SrcPath"))
AddToolTip(tSrc.Hwnd, L("TT_Src"))
global SourceEdit := MainGui.Add("Edit", "x100 y10 w300 vSourcePath Background" C_InputBg " c" C_Txt, LoadSetting("SourcePath", ""))
AddToolTip(SourceEdit.Hwnd, L("TT_Src"))
CreateCustomBtn(MainGui, 410, 10, 50, 23, L("Browse"), C_InputBg, C_Txt, C_RedBorder, (*) => BrowseSource(), "s9")

tDest := MainGui.Add("Text", "x15 y45 w80 c" C_TxtMuted, L("DestPath"))
AddToolTip(tDest.Hwnd, L("TT_Dest"))
global DestEdit := MainGui.Add("Edit", "x100 y40 w300 vDestPath Background" C_InputBg " c" C_Txt, LoadSetting("DestPath", ""))
AddToolTip(DestEdit.Hwnd, L("TT_Dest"))
CreateCustomBtn(MainGui, 410, 40, 50, 23, L("Browse"), C_InputBg, C_Txt, C_RedBorder, (*) => BrowseDest(), "s9")

DropBorder := MainGui.Add("Text", "x10 y80 w450 h120 Background" C_RedBorder)
MainGui.Add("Text", "x12 y82 w446 h116 Background" C_Bg)
DropText := MainGui.Add("Text", "x10 y100 w450 c" C_Txt " Center BackgroundTrans", L("DragHere"))
AddToolTip(DropBorder.Hwnd, L("TT_Drop"))
AddToolTip(DropText.Hwnd, L("TT_Drop"))
CreateCustomBtn(MainGui, 155, 140, 160, 30, L("SelectFiles"), C_RedBtn, C_Txt, "", (*) => BrowseSource(), "s11")

; RU: ЭЛЕМЕНТЫ ГЛАВНОГО ОКНА (Режимы)
; EN: MAIN WINDOW ELEMENTS (Modes)
tModesP := MainGui.Add("Text", "x15 y220 w100 c" C_Txt, L("Photos"))
AddToolTip(tModesP.Hwnd, L("TT_ModesPhoto"))
MainGui.Add("Text", "x119 y214 w162 h23 Background" C_RedBorder)
global PhotosModeDrop := MainGui.Add("DropDownList", "x120 y215 w160 AltSubmit vPhotosMode Background" C_InputBg " c" C_Txt " Choose" SafeLoadInt("PhotosMode", 1), [L("Compress"), L("Copy"), L("Skip")])
AddToolTip(PhotosModeDrop.Hwnd, L("TT_ModesPhoto"))
PhotosModeDrop.OnEvent("Change", SaveConfig)

tModesV := MainGui.Add("Text", "x15 y255 w100 c" C_Txt, L("Videos"))
AddToolTip(tModesV.Hwnd, L("TT_ModesVideo"))
MainGui.Add("Text", "x119 y249 w162 h23 Background" C_RedBorder)
global VideosModeDrop := MainGui.Add("DropDownList", "x120 y250 w160 AltSubmit vVideosMode Background" C_InputBg " c" C_Txt " Choose" SafeLoadInt("VideosMode", 3), [L("Compress"), L("Copy"), L("Skip")])
AddToolTip(VideosModeDrop.Hwnd, L("TT_ModesVideo"))
VideosModeDrop.OnEvent("Change", SaveConfig)

tModesO := MainGui.Add("Text", "x15 y290 w100 c" C_Txt, L("Others"))
AddToolTip(tModesO.Hwnd, L("TT_ModesOther"))
MainGui.Add("Text", "x119 y284 w162 h23 Background" C_RedBorder)
global OthersModeDrop := MainGui.Add("DropDownList", "x120 y285 w160 AltSubmit vOthersMode Background" C_InputBg " c" C_Txt " Choose" SafeLoadInt("OthersMode", 2), [L("Compress"), L("Copy"), L("Skip")])
AddToolTip(OthersModeDrop.Hwnd, L("TT_ModesOther"))
OthersModeDrop.OnEvent("Change", SaveConfig)

; RU: КНОПКИ УПРАВЛЕНИЯ
; EN: CONTROL BUTTONS
global OptionsBtn := CreateCustomBtn(MainGui, 10, 335, 130, 40, L("Options"), C_Bg, C_Txt, C_RedBorder, (*) => OpenSettingsGui(), "s11")
AddToolTip(OptionsBtn.Hwnd, L("TT_OptBtn"))

global StartBtn := CreateCustomBtn(MainGui, 150, 335, 310, 40, L("StartBtn"), C_RedBtn, C_Txt, "", StartProcessingWrapper, "s12 w700")
AddToolTip(StartBtn.Hwnd, L("TT_Start"))

global CurrentFileText := MainGui.Add("Text", "x10 y395 w450 h20 c" C_TxtMuted, L("Waiting"))
global ProgBar := MainGui.Add("Progress", "x10 y420 w450 h5 c" C_RedBtn " Background" C_Bg " vProgBar", 0)

global ToggleLogBtn := MainGui.Add("Text", "x10 y440 w450 h25 c" C_TxtMuted " Center +0x200", L("ShowLogs"))
ToggleLogBtn.OnEvent("Click", ToggleLogs)

global LogEdit := MainGui.Add("Edit", "x10 y440 w450 h130 ReadOnly vLogEdit Background" C_InputBg " c" C_TxtMuted " Hidden")

; RU: ЛОГИКА ОТОБРАЖЕНИЯ ЛОГОВ
; EN: LOG DISPLAY LOGIC
ToggleLogs(*) {
    if (LogEdit.Visible) {
        LogEdit.Visible := false
        ToggleLogBtn.Move(10, 440, 450, 25)
        MainGui.Show("AutoSize")
    } else {
        LogEdit.Visible := true
        ToggleLogBtn.Move(10, 580, 450, 25)
        MainGui.Show("AutoSize")
    }
}

; RU: ОКНО СПРАВКИ
; EN: HELP DIALOG
global HelpGui
ShowHelpDialog(*) {
    global MainGui, HelpGui, C_Bg, C_Txt, C_RedBorder, C_InputBg
    HelpGui := Gui("+Owner" MainGui.Hwnd " -MaximizeBox -MinimizeBox", L("MenuHelpText"))
    ApplyTheme(HelpGui)
    
    HelpGui.Add("Edit", "x15 y15 w620 h500 ReadOnly Multi +VScroll -E0x200 Background" C_InputBg " c" C_Txt, L("HelpContent"))
    
    CreateCustomBtn(HelpGui, 270, 530, 110, 35, "OK", C_Bg, C_Txt, C_RedBorder, CloseHelpDialog, "s11")
    
    HelpGui.Show("w650 h580")
    MainGui.Opt("+Disabled")
    HelpGui.OnEvent("Close", CloseHelpDialog)
}

CloseHelpDialog(*) {
    global MainGui, HelpGui
    MainGui.Opt("-Disabled")
    HelpGui.Destroy()
}

; RU: ПАРСИНГ АРГУМЕНТОВ КОМАНДНОЙ СТРОКИ
; EN: PARSING COMMAND LINE ARGUMENTS
ParseCommandLineArgs() {
    autoStart := false
    i := 1
    global DroppedFilesMode, ShortcutDropMode, CmdAutoOffExplicit, SpecificFilesList, ForceNoEnc
    global CmdAudioCodec, CmdAudioBitrate, CmdExtFfmpeg, CmdExtMagick, CmdExtVideo
    SpecificFilesList := []
    
    while (i <= A_Args.Length) {
        arg := A_Args[i]
        if (arg = "-auto" || arg = "-a") {
            autoStart := true
        } else if (arg = "-noenc") {
            ForceNoEnc := true
        } else if (arg = "-acodec") {
            if (i < A_Args.Length)
                CmdAudioCodec := A_Args[++i]
        } else if (arg = "-abitrate") {
            if (i < A_Args.Length)
                CmdAudioBitrate := A_Args[++i]
        } else if (arg = "-ext_ffmpeg" || arg = "-ef") {
            if (i < A_Args.Length)
                CmdExtFfmpeg := A_Args[++i]
        } else if (arg = "-ext_magick" || arg = "-em") {
            if (i < A_Args.Length)
                CmdExtMagick := A_Args[++i]
        } else if (arg = "-ext_video" || arg = "-ev") {
            if (i < A_Args.Length)
                CmdExtVideo := A_Args[++i]
        } else if (arg = "-autooff" || arg = "-off") {
            if (i < A_Args.Length)
                CmdAutoOffExplicit := Integer(A_Args[++i])
        } else if (arg = "-source" || arg = "-src") {
            if (i < A_Args.Length)
                SavePathConfig("SourcePath", A_Args[++i])
        } else if (arg = "-dest" || arg = "-d") {
            if (i < A_Args.Length)
                SavePathConfig("DestPath", A_Args[++i])
        } else if FileExist(arg) {
            if InStr(FileExist(arg), "D") {
                SavePathConfig("SourcePath", arg)
                SavePathConfig("DestPath", arg)
                ShortcutDropMode := true
                autoStart := true
            } else {
                SpecificFilesList.Push(arg)
                DroppedFilesMode := true
                ShortcutDropMode := true
                autoStart := true
            }
        }
        i++
    }
    
    if (SpecificFilesList.Length > 0 && ShortcutDropMode) {
        SplitPath(SpecificFilesList[1], , &dir)
        SavePathConfig("SourcePath", dir)
        SavePathConfig("DestPath", dir)
    }
    
    if (CmdAudioCodec != "") {
        ac := StrLower(CmdAudioCodec)
        ab := StrLower(CmdAudioBitrate)
        mode := 3
        if (ac = "mp3") {
            mode := (InStr(ab, "48")) ? 1 : 2
        } else if (ac = "aac") {
            mode := (InStr(ab, "256")) ? 4 : 3
        }
        IniWrite(mode, IniFile, "Settings", "AudioMode")
    }
    
    return autoStart
}

; RU: ОКНО НАСТРОЕК (с увеличенными отступами)
; EN: SETTINGS WINDOW (with increased spacing)
CloseSettings(*) {
    global SettingsGui, MainGui
    MainGui.Opt("-Disabled")
    SettingsGui.Destroy()
}

OpenSettingsGui() {
    global SettingsGui := Gui("+Resize -MaximizeBox +Owner" MainGui.Hwnd, L("Options"))
    global C_Bg, C_Txt, C_TxtMuted, C_RedBorder, C_InputBg, C_RedBtn
    ApplyTheme(SettingsGui)
    
    gbPhoto := CreateGroupBox(SettingsGui, 10, 15, 280, 125, L("ImgSet"), 120)
    AddToolTip(gbPhoto.Hwnd, L("TT_ImgSet"))
    
    SettingsGui.Add("Text", "x20 y45 w120 c" C_TxtMuted, L("ImgPx"))
    global LastPhotoPx := SafeLoadInt("MaxPhotoPx", 4320)
    SettingsGui.Add("Text", "x139 y39 w82 h23 Background" C_RedBorder)
    
    global MaxPhotoPxEdit := SettingsGui.Add("Edit", "x140 y40 w80 Number Limit5 vMaxPhotoPx Background" C_InputBg " c" C_Txt, LastPhotoPx)
    global MaxPhotoPxUD := SettingsGui.Add("UpDown", "Range10-30000 vMaxPhotoPxUD", LastPhotoPx)
    AddToolTip(MaxPhotoPxEdit.Hwnd, L("TT_ImgPx"))
    MaxPhotoPxUD.OnEvent("Change", PhotoPxUD_Change)
    MaxPhotoPxEdit.OnEvent("Change", PhotoPxEdit_Change)
    
    SettingsGui.Add("Text", "x20 y80 w100 c" C_TxtMuted, L("Quality"))
    global PhotoQualValue := SafeLoadInt("PhotoQuality", 80)
    SettingsGui.Add("Text", "x118 y78 w134 h24 Background" C_RedBorder)
    SettingsGui.Add("Text", "x119 y79 w132 h22 Background" C_Bg)
    global QualSlider := SettingsGui.Add("Slider", "x120 y80 w130 h20 Range1-100 vPhotoQuality AltSubmit Background" C_Bg " c" C_RedBorder " +Thick20", PhotoQualValue)
    AddToolTip(QualSlider.Hwnd, L("TT_Quality"))
    global QualText := SettingsGui.Add("Text", "x255 y80 w30 vQualText c" C_Txt, PhotoQualValue "%")
    QualSlider.OnEvent("Change", (*) => QualText.Value := QualSlider.Value "%")
    
    gbVideo := CreateGroupBox(SettingsGui, 300, 15, 280, 140, L("VidSet"), 120)
    AddToolTip(gbVideo.Hwnd, L("TT_VidSet"))
    
    SettingsGui.Add("Text", "x310 y45 w90 c" C_TxtMuted, L("Codec"))
    SettingsGui.Add("Text", "x399 y39 w152 h23 Background" C_RedBorder)
    global VideoCodecDrop := SettingsGui.Add("DropDownList", "x400 y40 w150 AltSubmit vVideoCodec Background" C_InputBg " c" C_Txt " Choose" SafeLoadInt("VideoCodec", 2), ["H.264", "H.265"])
    AddToolTip(VideoCodecDrop.Hwnd, L("TT_Codec"))
    
    SettingsGui.Add("Text", "x310 y80 w90 c" C_TxtMuted, L("VidPx"))
    
    global LastVidPx := SafeLoadInt("MaxVideoPx", 1080)
    SettingsGui.Add("Text", "x399 y74 w62 h23 Background" C_RedBorder)
    global MaxVideoPxEdit := SettingsGui.Add("Edit", "x400 y75 w60 Number Limit5 vMaxVideoPx Background" C_InputBg " c" C_Txt, LastVidPx)
    global MaxVideoPxUD := SettingsGui.Add("UpDown", "Range10-20000 vMaxVideoPxUD", LastVidPx)
    AddToolTip(MaxVideoPxEdit.Hwnd, L("TT_VidPx"))
    MaxVideoPxUD.OnEvent("Change", VidPxUD_Change)
    MaxVideoPxEdit.OnEvent("Change", VidPxEdit_Change)
    
    vbr_saved := LoadSetting("VideoBitrate", "20M")
    SettingsGui.Add("Text", "x469 y74 w82 h23 Background" C_RedBorder)
    global VideoBitrateEdit := SettingsGui.Add("ComboBox", "x470 y75 w80 vVideoBitrate Background" C_InputBg " c" C_Txt, ["5M","10M","15M","20M","25M","30M","35M","40M","45M","50M"])
    
    AddToolTip(VideoBitrateEdit.Hwnd, L("TT_Bitrate"))
    VideoBitrateEdit.Text := vbr_saved
    
    SettingsGui.Add("Text", "x310 y115 w90 c" C_TxtMuted, L("AudioMode"))
    SettingsGui.Add("Text", "x399 y109 w152 h23 Background" C_RedBorder)
    global AudioModeDrop := SettingsGui.Add("DropDownList", "x400 y110 w150 AltSubmit vAudioMode Background" C_InputBg " c" C_Txt " Choose" SafeLoadInt("AudioMode", 3), ["48 Kbit/s MP3", "128 Kbit/s MP3", "192 Kbit/s AAC", "256 Kbit/s AAC"])
    AddToolTip(AudioModeDrop.Hwnd, L("TT_Audio"))
    
    gbFiles := CreateGroupBox(SettingsGui, 10, 165, 280, 260, L("FileProc"), 140)
    AddToolTip(gbFiles.Hwnd, L("TT_Ext"))
    
    SettingsGui.Add("Text", "x20 y185 w110 c" C_Txt " Center", L("Photos"))
    SettingsGui.Add("Text", "x150 y185 w110 c" C_Txt " Center", L("Videos"))
    
    global ExtCheckboxes := []
    yPosPhoto := 205
    for ext in PhotoExtList {
        chk := SettingsGui.Add("CheckBox", "x25 y" yPosPhoto " w90 +0x20 vExt_" ext " Checked" SafeLoadInt("Ext_" ext, 1) " c" C_Txt " Background" C_Bg, "." ext)
        AddToolTip(chk.Hwnd, L("TT_Ext"))
        ExtCheckboxes.Push(chk)
        yPosPhoto += 15
    }
    yPosVideo := 205
    for ext in VideoExtList {
        chk := SettingsGui.Add("CheckBox", "x155 y" yPosVideo " w90 +0x20 vExt_" ext " Checked" SafeLoadInt("Ext_" ext, 1) " c" C_Txt " Background" C_Bg, "." ext)
        AddToolTip(chk.Hwnd, L("TT_Ext"))
        ExtCheckboxes.Push(chk)
        yPosVideo += 15
    }
    
    CreateCustomBtn(SettingsGui, 20, 385, 260, 25, L("SelectAll"), C_Bg, C_Txt, C_RedBorder, ToggleAllExts, "s10")
    
    gbOpts := CreateGroupBox(SettingsGui, 300, 165, 280, 180, L("Options"), 80)
    AddToolTip(gbOpts.Hwnd, L("TT_Options"))
    
    tSuf := SettingsGui.Add("Text", "x310 y190 w90 c" C_TxtMuted, L("Suffix"))
    AddToolTip(tSuf.Hwnd, L("TT_Suffix"))
    SettingsGui.Add("Text", "x399 y184 w152 h23 Background" C_RedBorder)
    
    global SuffixEdit := SettingsGui.Add("Edit", "x400 y185 w150 Limit50 vSuffix Background" C_InputBg " c" C_Txt, LoadSetting("Suffix", "_resized"))
    AddToolTip(SuffixEdit.Hwnd, L("TT_Suffix"))
    
    global AutoOpenCheck := SettingsGui.Add("CheckBox", "x310 y230 w260 vAutoOpen Checked" SafeLoadInt("AutoOpen", 0) " c" C_Txt " Background" C_Bg, L("AutoOpen"))
    AddToolTip(AutoOpenCheck.Hwnd, L("TT_AutoOpen"))
    
    global DeleteOrigCheck := SettingsGui.Add("CheckBox", "x310 y255 w260 vDeleteOrig Checked" SafeLoadInt("DeleteOrig", 0) " c" C_Txt " Background" C_Bg, L("DelOrig"))
    AddToolTip(DeleteOrigCheck.Hwnd, L("TT_DelOrig"))
    
    global AutoOffCheck := SettingsGui.Add("CheckBox", "x310 y280 w260 vAutoOff Checked" SafeLoadInt("AutoOff", 0) " c" C_Txt " Background" C_Bg, L("AutoOff"))
    AddToolTip(AutoOffCheck.Hwnd, L("TT_AutoOff"))
    
    CreateCustomBtn(SettingsGui, 300, 387, 135, 35, L("Cancel"), C_Bg, C_Txt, C_RedBorder, CloseSettings, "s11")
    CreateCustomBtn(SettingsGui, 445, 387, 135, 35, L("Save"), C_RedBtn, C_Txt, "", SaveSettingsDialog, "s11 w700")
    
    SettingsGui.Show("w590 h440")
    MainGui.Opt("+Disabled")
    SettingsGui.OnEvent("Close", CloseSettings)
}

; RU: ЛОГИКА КНОПКИ "ВЫБРАТЬ ВСЕ" В НАСТРОЙКАХ
; EN: "SELECT ALL" BUTTON LOGIC IN SETTINGS
ToggleAllExts(*) {
    global SettingsGui, PhotoExtList, VideoExtList
    allChecked := true
    
    for ext in PhotoExtList {
        propName := "Ext_" ext
        if (SettingsGui[propName].Value == 0) {
            allChecked := false
            break
        }
    }
    
    if (allChecked) {
        for ext in VideoExtList {
            propName := "Ext_" ext
            if (SettingsGui[propName].Value == 0) {
                allChecked := false
                break
            }
        }
    }
    
    newState := allChecked ? 0 : 1
    
    for ext in PhotoExtList {
        propName := "Ext_" ext
        SettingsGui[propName].Value := newState
    }
    for ext in VideoExtList {
        propName := "Ext_" ext
        SettingsGui[propName].Value := newState
    }
}

; RU: СОХРАНЕНИЕ НАСТРОЕК С ОЧИСТКОЙ (Суффикс без спецсимволов)
; EN: SAVE SETTINGS WITH SANITIZATION (Suffix without special chars)
SaveSettingsDialog(*) {
    global SettingsGui
    try {
        saved := SettingsGui.Submit(false)
        
        cleanPhotoPx := RegExReplace(String(saved.MaxPhotoPx), "\D", "")
        IniWrite(cleanPhotoPx != "" ? cleanPhotoPx : "4320", IniFile, "Settings", "MaxPhotoPx")
        
        cleanVideoPx := RegExReplace(String(saved.MaxVideoPx), "\D", "")
        IniWrite(cleanVideoPx != "" ? cleanVideoPx : "1080", IniFile, "Settings", "MaxVideoPx")
        
        cleanBitrate := StrReplace(String(saved.VideoBitrate), " ", "")
        IniWrite(cleanBitrate, IniFile, "Settings", "VideoBitrate")
        
        cleanSuffix := RegExReplace(String(saved.Suffix), "[^a-zA-Z0-9а-яА-ЯёЁ\-_]", "")
        cleanSuffix := SubStr(cleanSuffix, 1, 50)

        IniWrite(saved.PhotoQuality, IniFile, "Settings", "PhotoQuality")
        IniWrite(saved.VideoCodec, IniFile, "Settings", "VideoCodec")
        IniWrite(saved.AudioMode, IniFile, "Settings", "AudioMode")
        IniWrite(cleanSuffix, IniFile, "Settings", "Suffix")
        IniWrite(saved.AutoOpen, IniFile, "Settings", "AutoOpen")
        IniWrite(saved.DeleteOrig, IniFile, "Settings", "DeleteOrig")
        IniWrite(saved.AutoOff, IniFile, "Settings", "AutoOff")
        
        for ext in PhotoExtList {
            propName := "Ext_" ext
            val := saved.HasProp(propName) ? saved.%propName% : 0
            IniWrite(val, IniFile, "Settings", propName)
        }
        for ext in VideoExtList {
            propName := "Ext_" ext
            val := saved.HasProp(propName) ? saved.%propName% : 0
            IniWrite(val, IniFile, "Settings", propName)
        }
        
        LoadActiveExtensions()
        CloseSettings()
    } catch as err {
        MsgBox("Error saving settings: " err.Message)
    }
}

; RU: ЛОГИКА ИЗМЕНЕНИЯ СЧЕТЧИКОВ И ПОЛЕЙ ВВОДА
; EN: LOGIC FOR SPINBOXES AND EDIT FIELDS
VidPxUD_Change(ctrl, *) {
    global LastVidPx
    val := RegExReplace(String(ctrl.Value), "\D", "")
    if (val == "")
        val := 0
    val := Integer(val)
    if (val == LastVidPx)
        return
    delta := (val > LastVidPx) ? 1 : -1
    step := Ceil((LastVidPx * 0.01) / 10) * 10
    if (step == 0)
        step := 10
    newVal := LastVidPx + (delta * step)
    if (newVal < 10)
        newVal := 10
    if (newVal > 20000)
        newVal := 20000
    ctrl.Value := newVal
    LastVidPx := newVal
}

VidPxEdit_Change(ctrl, *) {
    global LastVidPx
    cleanVal := RegExReplace(String(ctrl.Value), "\D", "")
    if (cleanVal != "") {
        val := Integer(cleanVal)
        if (val > 20000) {
            val := 20000
            ctrl.Value := val
        }
        LastVidPx := val
    }
}

PhotoPxUD_Change(ctrl, *) {
    global LastPhotoPx
    val := RegExReplace(String(ctrl.Value), "\D", "")
    if (val == "")
        val := 0
    val := Integer(val)
    if (val == LastPhotoPx)
        return
    delta := (val > LastPhotoPx) ? 1 : -1
    step := Ceil((LastPhotoPx * 0.01) / 10) * 10
    if (step == 0)
        step := 10
    newVal := LastPhotoPx + (delta * step)
    if (newVal < 10)
        newVal := 10
    if (newVal > 30000)
        newVal := 30000
    ctrl.Value := newVal
    LastPhotoPx := newVal
}

PhotoPxEdit_Change(ctrl, *) {
    global LastPhotoPx
    cleanVal := RegExReplace(String(ctrl.Value), "\D", "")
    if (cleanVal != "") {
        val := Integer(cleanVal)
        if (val > 30000) {
            val := 30000
            ctrl.Value := val
        }
        LastPhotoPx := val
    }
}

; RU: ЗАПУСК GUI С УВЕЛИЧЕННОЙ ВЫСОТОЙ (отступ под кнопкой Опции)
; EN: LAUNCH GUI WITH INCREASED HEIGHT (padding under Options button)
AutoStartFlag := ParseCommandLineArgs()

MainGui.Show("w470 h480")

if (AutoStartFlag) {
    SetTimer(StartProcessingWrapper, -500)
}

; RU: ДОБАВЛЕНИЕ СООБЩЕНИЙ В ЛОГ
; EN: ADDING MESSAGES TO LOG
AppendLog(msg) {
    currentText := LogEdit.Value
    LogEdit.Value := currentText . (currentText != "" ? "`r`n" : "") . msg
    SendMessage(0x0115, 7, 0, LogEdit)
}

; RU: ПРОВЕРКА ЗАВИСИМОСТЕЙ И ПОИСК АППАРАТНОГО УСКОРЕНИЯ NVENC
; EN: CHECK DEPENDENCIES AND SEARCH FOR NVENC HARDWARE ACCELERATION
CheckDependencies() {
    global FfmpegPath := FindExecutable("ffmpeg.exe")
    global FfprobePath := FindExecutable("ffprobe.exe")
    global MagickPath := FindExecutable("magick.exe")
    
    if (!FfmpegPath || !FfprobePath || !MagickPath) {
        isWin10OrNewer := VerCompare(A_OSVersion, "10.0") >= 0
        if (isWin10OrNewer) {
            res := MsgBox(L("ManDirReq"), L("DepTitle"), "YesNo Icon?")
            if (res = "Yes") {
                RunWingetInstall()
                return false
            }
        }
        res2 := MsgBox(L("ManDirReq"), L("DepTitle"), "YesNo Icon?")
        if (res2 = "Yes") {
            Run("https://github.com/BtbN/FFmpeg-Builds/releases")
            Run("https://github.com/ImageMagick/ImageMagick/releases")
        }
        return false
    } else {
        CheckNvenc()
        return true
    }
}

CheckNvenc() {
    global UseNvenc, ForceNoEnc
    if (ForceNoEnc) {
        UseNvenc := false
        return
    }
    tempOut := A_Temp "\ahk_nvenc_" A_TickCount ".txt"
    cmd := '"' FfmpegPath '" -hide_banner -encoders'
    fullCmd := A_ComSpec ' /c "' cmd ' > "' tempOut '""'
    RunWait(fullCmd, , "Hide")
    out := ""
    try out := FileRead(tempOut)
    try FileDelete(tempOut)
    if InStr(out, "h264_nvenc") && InStr(out, "hevc_nvenc") {
        UseNvenc := true
    }
}

FindExecutable(exeName) {
    if FileExist(A_ScriptDir "\" exeName)
        return A_ScriptDir "\" exeName
    if FileExist(A_ScriptDir "\bin\" exeName)
        return A_ScriptDir "\bin\" exeName
        
    paths := EnvGet("PATH")
    Loop Parse, paths, ";"
    {
        if (A_LoopField = "")
            continue
        testPath := RTrim(A_LoopField, "\") "\" exeName
        if FileExist(testPath)
            return testPath
    }
    return ""
}

RunWingetInstall() {
    RunWait(A_ComSpec " /c winget install --id Gyan.FFmpeg -e --accept-package-agreements --accept-source-agreements", , "Max")
    RunWait(A_ComSpec " /c winget install --id ImageMagick.ImageMagick -e --accept-package-agreements --accept-source-agreements", , "Max")
    MsgBox(L("RestartReq"), L("Done"), "Iconi")
    Reload()
}

; RU: ВЫБОР ПАПОК ИСТОЧНИКА И НАЗНАЧЕНИЯ
; EN: SELECT SOURCE AND DESTINATION FOLDERS
BrowseSource() {
    selected := DirSelect("*" SourceEdit.Value, 0, L("SrcPath"))
    if (selected != "") {
        SourceEdit.Value := selected
        SavePathConfig("SourcePath", selected)
        global DroppedFilesMode := false
    }
}

BrowseDest() {
    selected := DirSelect("*" DestEdit.Value, 1, L("DestPath"))
    if (selected != "") {
        DestEdit.Value := selected
        SavePathConfig("DestPath", selected)
    }
}

; RU: ОБРАБОТКА DRAG AND DROP ФАЙЛОВ
; EN: DRAG AND DROP FILES PROCESSING
GuiDropFiles(GuiObj, CtrlObj, FileArray, X, Y) {
    global IsProcessing, DroppedFilesMode, SpecificFilesList
    if (IsProcessing)
        return
        
    if (FileArray.Length == 1 && DirExist(FileArray[1])) {
        SourceEdit.Value := FileArray[1]
        SavePathConfig("SourcePath", FileArray[1])
        DroppedFilesMode := false
    } else {
        SpecificFilesList := []
        for file in FileArray {
            if (!DirExist(file))
                SpecificFilesList.Push(file)
        }
        if (SpecificFilesList.Length > 0) {
            SplitPath(SpecificFilesList[1], , &ParentDir)
            SourceEdit.Value := ParentDir
            DestEdit.Value := ParentDir
            SavePathConfig("SourcePath", ParentDir)
            SavePathConfig("DestPath", ParentDir)
            DroppedFilesMode := true
            SetTimer(StartProcessingWrapper, -100)
        }
    }
}

; RU: ЛОГИКА ФИЛЬТРАЦИИ И ВЫБОРА ДЕЙСТВИЯ (Сжатие, Копия, Пропуск)
; EN: FILTERING LOGIC AND ACTION SELECTION (Compress, Copy, Skip)
GetAction(filePath, conf) {
    SplitPath(filePath, , , &fileExt, &nameNoExt)
    fileExtLower := StrLower(fileExt)
    
    currentSuffix := LoadSetting("Suffix", "_resized")
    
    if (currentSuffix != "" && InStr(nameNoExt, currentSuffix))
        return "Skip"
        
    if InStr("," SimplePhotosList ",", "," fileExtLower ",")
        return (conf.PhotosMode == 1) ? "Compress" : (conf.PhotosMode == 2) ? "Copy" : "Skip"
    else if InStr("," ComplexPhotosList ",", "," fileExtLower ",")
        return (conf.PhotosMode == 1) ? "Compress" : (conf.PhotosMode == 2) ? "Copy" : "Skip"
    else if InStr("," VideosList ",", "," fileExtLower ",")
        return (conf.VideosMode == 1) ? "Compress" : (conf.VideosMode == 2) ? "Copy" : "Skip"
    else
        return (conf.OthersMode == 1) ? "Compress" : (conf.OthersMode == 2) ? "Copy" : "Skip"
}

; RU: ГЛАВНЫЙ ПРОЦЕСС ОБРАБОТКИ ОЧЕРЕДИ
; EN: MAIN PROCESSING QUEUE PROCEDURE
StartProcessingWrapper(*) {
    global IsProcessing, UseNvenc, ForceNoEnc
    if (IsProcessing)
        return

    if (!CheckDependencies()) {
        return
    }

    IsProcessing := true
    LogEdit.Value := ""
    
    nvencStatus := ForceNoEnc ? "-noenc" : (UseNvenc ? "NVENC" : "CPU")
    AppendLog("GPU: " nvencStatus)
    
    SetTimer(ProcessQueue, -10)
}

ProcessQueue() {
    global IsProcessing, DroppedFilesMode, SpecificFilesList, LastProcessedFile, ShortcutDropMode
    saved := MainGui.Submit(false)
    
    LastProcessedFile := ""
    ProgBar.Value := 0
    CurrentFileText.Value := L("Waiting")
    
    srcPath := RTrim(saved.SourcePath, "\")
    destPath := RTrim(saved.DestPath, "\")
    
    if (srcPath == "" || !DirExist(srcPath)) {
        MsgBox(L("InvalidSrc"), L("Error"), "IconX")
        IsProcessing := false
        return
    }
    
    if (destPath == "") {
        if (DroppedFilesMode || ShortcutDropMode) {
            destPath := srcPath
        } else {
            destPath := srcPath "\optimized"
        }
    }
    
    totalDirs := 0
    totalFiles := 0
    totalToProcess := 0
    queue := []
    
    if (DroppedFilesMode) {
        for filePath in SpecificFilesList {
            totalFiles++
            queue.Push(filePath)
            if (GetAction(filePath, saved) != "Skip")
                totalToProcess++
        }
    } else {
        Loop Files, srcPath "\*.*", "FDR"
        {
            if InStr(A_LoopFileAttrib, "D") {
                totalDirs++
            } else {
                totalFiles++
                queue.Push(A_LoopFilePath)
                if (GetAction(A_LoopFilePath, saved) != "Skip")
                    totalToProcess++
            }
        }
    }
    
    AppendLog(L("LogFound") totalDirs L("LogFiles") totalFiles L("LogToProc") totalToProcess)
    
    if (totalToProcess == 0) {
        FinishProcessing(destPath)
        return
    }
    
    currentIndex := 0
    totalInQueue := queue.Length
    
    for filePath in queue {
        currentIndex++
        ProcessSingleFile(filePath, srcPath, destPath, saved, currentIndex, totalInQueue)
        ProgBar.Value := Round((currentIndex / totalInQueue) * 100)
    }
    
    FinishProcessing(destPath)
}

; RU: ОБРАБОТКА ОДИНОЧНОГО ФАЙЛА (ImageMagick для сложных, FFmpeg для остальных)
; EN: SINGLE FILE PROCESSING (ImageMagick for complex, FFmpeg for rest)
ProcessSingleFile(filePath, srcRoot, destRoot, conf, idx, total) {
    global LastProcessedFile, UseNvenc, CmdAudioCodec, CmdAudioBitrate
    
    prefix := "[" idx "/" total "] "
    SplitPath(filePath, &fileName, &fileDir, &fileExt, &nameNoExt)
    
    action := GetAction(filePath, conf)
    if (action == "Skip") {
        AppendLog(prefix L("LogSkip") " " filePath)
        return
    }
    
    fileExtLower := StrLower(fileExt)
    category := "Other"
    if InStr("," SimplePhotosList ",", "," fileExtLower ",")
        category := "SimplePhoto"
    else if InStr("," ComplexPhotosList ",", "," fileExtLower ",")
        category := "ComplexPhoto"
    else if InStr("," VideosList ",", "," fileExtLower ",")
        category := "Video"
    
    fileDirClean := RTrim(fileDir, "\")
    srcRootClean := RTrim(srcRoot, "\")
    relativeDir := ""
    
    if (InStr(fileDirClean, srcRootClean) == 1) {
        relativeDir := SubStr(fileDirClean, StrLen(srcRootClean) + 2)
    }
    
    outDir := destRoot
    if (relativeDir != "")
        outDir .= "\" relativeDir
        
    if (!DirExist(outDir)) {
        DirCreate(outDir)
        AppendLog(outDir)
    }
        
    currentSuffix := LoadSetting("Suffix", "_resized")
    
    currentDelOrig := SafeLoadInt("DeleteOrig", 0)
    currentMaxPhotoPx := SafeLoadInt("MaxPhotoPx", 4320)
    currentPhotoQual := SafeLoadInt("PhotoQuality", 80)
    currentVideoCodec := SafeLoadInt("VideoCodec", 2)
    currentMaxVideoPx := SafeLoadInt("MaxVideoPx", 1080)
    currentVideoBitrate := StrReplace(LoadSetting("VideoBitrate", "20M"), " ", "")
    currentAudioMode := SafeLoadInt("AudioMode", 3)

    DoInPlaceReplace := (currentSuffix == "" && currentDelOrig == 1 && srcRootClean == destRoot)
    
    finalOutExt := fileExtLower
    if (action == "Compress") {
        if (category == "SimplePhoto" || category == "ComplexPhoto")
            finalOutExt := "jpg"
        if (category == "Video")
            finalOutExt := "mp4"
    }
    
    finalOutName := nameNoExt currentSuffix "." LTrim(finalOutExt, ".")
    outPath := outDir "\" finalOutName
    tempPath := A_Temp "\" finalOutName
    
    if (DoInPlaceReplace) {
        targetWorkingPath := tempPath
        finalDestLog := filePath
    } else {
        targetWorkingPath := outPath
        finalDestLog := outPath
        if FileExist(targetWorkingPath) {
            AppendLog(prefix L("LogExist") " " filePath)
            return
        }
    }
    
    CurrentFileText.Value := L("Processing") fileName
    actStr := (action == "Compress") ? L("LogCompress") : L("LogCopy")
    AppendLog(prefix actStr " " filePath " > " finalDestLog)
    
    Success := false
    
    if (action == "Copy") {
        try {
            FileCopy(filePath, targetWorkingPath, true)
            Success := true
        }
    } else if (action == "Compress") {
        if (category == "SimplePhoto") {
            ffQual := Round(32 - (currentPhotoQual * 0.31))
            if (ffQual < 1)
                ffQual := 1
            if (ffQual > 31)
                ffQual := 31
                
            filter := "scale='if(gt(max(iw,ih)," currentMaxPhotoPx "),if(gt(iw,ih)," currentMaxPhotoPx ",-2),iw)':'if(gt(max(iw,ih)," currentMaxPhotoPx "),if(gt(iw,ih),-2," currentMaxPhotoPx "),ih)'"
            cmd := '"' FfmpegPath '" -hide_banner -loglevel error -y -i "' filePath '" -threads 0 -sws_flags lanczos+accurate_rnd -vf "' filter '" -q:v ' ffQual ' "' targetWorkingPath '"'
            RunWait(A_ComSpec " /c `"" cmd "`"", , "Hide")
            Success := FileExist(targetWorkingPath)
        } 
        else if (category == "ComplexPhoto") {
            imQual := (currentPhotoQual < 10) ? 10 : currentPhotoQual
            cmd := '"' MagickPath '" "' filePath '" -resize "' currentMaxPhotoPx 'x' currentMaxPhotoPx '^>" -quality ' imQual ' "' targetWorkingPath '"'
            RunWait(A_ComSpec " /c `"" cmd "`"", , "Hide")
            Success := FileExist(targetWorkingPath)
        }
        else if (category == "Video") {
            filter := "fps=30,scale='if(gt(iw,ih),-2," currentMaxVideoPx ")':'if(gt(iw,ih)," currentMaxVideoPx ",-2)'"
            
            bufSizeStr := currentVideoBitrate
            if RegExMatch(currentVideoBitrate, "i)^(\d+)([a-z]*)$", &m)
                bufSizeStr := (Integer(m[1]) * 2) . m[2]
                
            codecParams := ""
            if (currentVideoCodec == "H.264" || currentVideoCodec == 1) {
                if (UseNvenc)
                    codecParams := "-c:v h264_nvenc -preset p6 -tune hq -rc vbr -cq 20 -b:v 0 -maxrate " currentVideoBitrate " -bufsize " bufSizeStr " -profile:v high -spatial-aq 1"
                else
                    codecParams := "-c:v libx264 -preset medium -crf 20 -maxrate " currentVideoBitrate " -bufsize " bufSizeStr " -pix_fmt yuv420p"
            } else {
                if (UseNvenc)
                    codecParams := "-c:v hevc_nvenc -preset p6 -tune hq -rc vbr -cq 24 -b:v 0 -maxrate " currentVideoBitrate " -bufsize " bufSizeStr " -profile:v main -spatial-aq 1"
                else
                    codecParams := "-c:v libx265 -preset medium -crf 24 -maxrate " currentVideoBitrate " -bufsize " bufSizeStr " -pix_fmt yuv420p"
            }
                
            audioParams := ""
            if (CmdAudioCodec != "") {
                acodec := (StrLower(CmdAudioCodec) == "mp3") ? "libmp3lame" : "aac"
                abitrate := (CmdAudioBitrate != "") ? CmdAudioBitrate : "192k"
                if (!InStr(abitrate, "k") && !InStr(abitrate, "M") && !InStr(abitrate, "m"))
                    abitrate .= "k"
                audioParams := "-c:a " acodec " -b:a " abitrate " -ac 2"
            } else {
                if (currentAudioMode == 1)
                    audioParams := "-c:a libmp3lame -b:a 48k -ac 2"
                else if (currentAudioMode == 2)
                    audioParams := "-c:a libmp3lame -b:a 128k -ac 2"
                else if (currentAudioMode == 3)
                    audioParams := "-c:a aac -b:a 192k -ac 2"
                else if (currentAudioMode == 4)
                    audioParams := "-c:a aac -b:a 256k -ac 2"
                else
                    audioParams := "-c:a aac -b:a 192k -ac 2"
            }
            
            cmd := '"' FfmpegPath '" -y -hide_banner -stats -i "' filePath '" -vf "' filter '" ' codecParams ' ' audioParams ' "' targetWorkingPath '"'
            
            fullCmd := A_ComSpec " /c `"" cmd "`""
            RunWait(fullCmd)
            
            Success := FileExist(targetWorkingPath)
        }
    }
    
    if (Success) {
        if (DoInPlaceReplace) {
            try FileDelete(filePath)
            Sleep(1000)
            try FileMove(targetWorkingPath, filePath, 1)
            LastProcessedFile := filePath
        } else {
            if (currentDelOrig == 1)
                try FileDelete(filePath)
            LastProcessedFile := targetWorkingPath
        }
    } else {
        AppendLog(prefix L("LogErr") fileName L("LogCopyFallback"))
        try {
            FileCopy(filePath, outDir "\" fileName, true)
            AppendLog(prefix L("LogCopyOk"))
        } catch {
            AppendLog(prefix L("LogCrit"))
        }
    }
}

; RU: ЗАВЕРШЕНИЕ ОБРАБОТКИ
; EN: FINISH PROCESSING
FinishProcessing(destPath) {
    global IsProcessing, LastProcessedFile, DroppedFilesMode, SpecificFilesList, ShortcutDropMode, CmdAutoOffExplicit
    
    CurrentFileText.Value := L("Done")
    AppendLog(L("LogDone"))
    ProgBar.Value := 100
    
    IsProcessing := false
    StartBtn.Enabled := true
    OptionsBtn.Enabled := true
    
    currentAutoOpen := SafeLoadInt("AutoOpen", 0)
    currentAutoOff := SafeLoadInt("AutoOff", 0)
    
    if (ShortcutDropMode) {
        if (CmdAutoOffExplicit == 1) {
            Run("Shutdown /s /t 60")
        }
        ExitApp()
    }
    
    DroppedFilesMode := false
    SpecificFilesList := []
    
    if (currentAutoOpen == 1) {
        if (LastProcessedFile != "" && FileExist(LastProcessedFile)) {
            Run("explorer.exe /select,`"" LastProcessedFile "`"")
        } else if (DirExist(destPath)) {
            Run("explorer.exe `"" destPath "`"")
        }
    }
    
    if (currentAutoOff == 1) {
        Run("Shutdown /s /t 60")
        ExitApp()
    } else {
        MsgBox(L("ProcFinished"), L("Done"), "Iconi")
    }
}
