; Langue par défaut de l'application, choisie dans l'installateur (français / anglais).
; L'appli lit %APPDATA%\entrainement-clavier-apex\lang.txt (dossier userData d'Electron).
; Le fichier est écrit lors d'une installation interactive, ou s'il n'existe pas encore :
; une mise à jour silencieuse ne doit pas écraser le choix fait dans l'appli.
!macro customInstall
  StrCpy $0 "fr"
  ${If} $LANGUAGE == ${LANG_ENGLISH}
    StrCpy $0 "en"
  ${EndIf}
  ${IfNot} ${Silent}
    CreateDirectory "$APPDATA\${APP_PACKAGE_NAME}"
    FileOpen $1 "$APPDATA\${APP_PACKAGE_NAME}\lang.txt" w
    FileWrite $1 "$0"
    FileClose $1
  ${ElseIfNot} ${FileExists} "$APPDATA\${APP_PACKAGE_NAME}\lang.txt"
    CreateDirectory "$APPDATA\${APP_PACKAGE_NAME}"
    FileOpen $1 "$APPDATA\${APP_PACKAGE_NAME}\lang.txt" w
    FileWrite $1 "$0"
    FileClose $1
  ${EndIf}
!macroend
