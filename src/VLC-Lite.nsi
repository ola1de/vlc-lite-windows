; VLC Lite for Dell Chromebook 3100 (16GB) - 24 Dec 2026
; Lite pack built by Omotoso Omotayo Olawande - github.com/ola1de
; Player: VLC 3.0.24 by VideoLAN (GPL), stripped to essentials (~72 MB installed vs ~192 MB full)
Unicode True
SetCompressor /SOLID lzma
RequestExecutionLevel admin

!include "MUI2.nsh"
!include "FileFunc.nsh"
!include "LogicLib.nsh"
!include "x64.nsh"

Name "VLC Lite"
BrandingText "Built by Omotoso Omotayo Olawande - github.com/ola1de"
OutFile "VLC-Lite-OneClick-24Dec2026.exe"
InstallDir "$PROGRAMFILES64\VLC Lite"
VIProductVersion "3.0.24.1"
VIAddVersionKey "ProductName" "VLC Lite"
VIAddVersionKey "CompanyName" "Omotoso Omotayo Olawande"
VIAddVersionKey "FileDescription" "Lightweight VLC 3.0.24 for small-storage PCs - about 72 MB installed"
VIAddVersionKey "FileVersion" "3.0.24.1"
VIAddVersionKey "LegalCopyright" "VLC: VideoLAN (GPL). Lite pack: Omotoso Omotayo Olawande."

Var PowerShell
Var EngineExit

!define MUI_ABORTWARNING
!define MUI_WELCOMEPAGE_TITLE "VLC Lite - made for your 16GB Dell"
!define MUI_WELCOMEPAGE_TEXT "Full VLC needs about 192 MB. This lite build needs about 72 MB and keeps the normal VLC window, hardware decoding, MP4/MKV/AVI/WebM, MP3/FLAC/Opus, AV1 and subtitles.$\r$\n$\r$\nFirst, a black window frees space safely: hibernation file, temp files, Recycle Bin and the Windows Update download cache. Your documents, downloads and programs are not touched.$\r$\n$\r$\nRemoved to save space: language packs (English kept), converting, recording, streaming-out, Chromecast, Blu-ray, webcam capture and video effects.$\r$\n$\r$\nBuilt by Omotoso Omotayo Olawande - github.com/ola1de$\r$\nFor Coffee (BTC): bc1qylg5s8eta989ltn6ggyvrqfk0ptjztv3h5q3ty"
!define MUI_FINISHPAGE_TITLE "VLC Lite is installed"
!define MUI_FINISHPAGE_TEXT "Open it from the Desktop or Start menu shortcut, or double-click a video file and choose VLC Lite.$\r$\n$\r$\nIf Windows still says no space for other things, tell Muse - there are bigger wins left on a 16GB Windows install.$\r$\n$\r$\nBuilt by Omotoso Omotayo Olawande - github.com/ola1de"
!define MUI_FINISHPAGE_RUN "$INSTDIR\vlc.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Open VLC Lite now"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_LANGUAGE "English"

Function .onInit
  SetShellVarContext all
  SetRegView 64
  ; Always launch real 64-bit PowerShell (Sysnative), never the 32-bit one.
  StrCpy $PowerShell "$WINDIR\System32\WindowsPowerShell\v1.0\powershell.exe"
  IfFileExists "$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe" 0 +2
    StrCpy $PowerShell "$WINDIR\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
FunctionEnd

Section "VLC Lite" SecMain
  SetOutPath "$INSTDIR"
  File "Free-Space.ps1"
  File "README-LITE.txt"
  DetailPrint "Freeing space safely first - watch the black window..."
  ExecWait '"$PowerShell" -NoProfile -ExecutionPolicy Bypass -File "$INSTDIR\Free-Space.ps1"' $EngineExit
  DetailPrint "Installing VLC Lite (about 72 MB)..."
  File /r "payload\*.*"
  CreateShortcut "$DESKTOP\VLC Lite.lnk" "$INSTDIR\vlc.exe" "" "$INSTDIR\vlc.ico"
  CreateDirectory "$SMPROGRAMS\VLC Lite"
  CreateShortcut "$SMPROGRAMS\VLC Lite\VLC Lite.lnk" "$INSTDIR\vlc.exe" "" "$INSTDIR\vlc.ico"
  ; Open-With registration for common media types (does not steal defaults)
  WriteRegStr HKLM "Software\Classes\VLCLite.media" "" "Media file (VLC Lite)"
  WriteRegStr HKLM "Software\Classes\VLCLite.media\DefaultIcon" "" "$INSTDIR\vlc.ico"
  WriteRegStr HKLM "Software\Classes\VLCLite.media\shell\open\command" "" '"$INSTDIR\vlc.exe" --started-from-file "%1"'
  WriteRegStr HKLM "Software\Classes\.mp4\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.mkv\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.avi\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.mov\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.webm\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.wmv\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.mpg\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.mpeg\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.3gp\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.ts\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.m2ts\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.flv\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.mp3\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.flac\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.wav\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.ogg\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.m4a\OpenWithProgids" "VLCLite.media" ""
  WriteRegStr HKLM "Software\Classes\.aac\OpenWithProgids" "VLCLite.media" ""
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite" "DisplayName" "VLC Lite"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite" "Publisher" "Omotoso Omotayo Olawande"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite" "DisplayVersion" "3.0.24 Lite"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite" "DisplayIcon" "$INSTDIR\vlc.ico"
  DetailPrint "Done. VLC Lite is in $INSTDIR"
SectionEnd

Section "Uninstall"
  SetShellVarContext all
  SetRegView 64
  Delete "$DESKTOP\VLC Lite.lnk"
  RMDir /r "$SMPROGRAMS\VLC Lite"
  DeleteRegKey HKLM "Software\Classes\VLCLite.media"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\VLCLite"
  RMDir /r "$INSTDIR"
SectionEnd
