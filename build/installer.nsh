; Installs WinFsp together with PahladTech TeleDisco (needed for the drive without size limit).
; Only installs if it does not exist yet. Windows asks for administrator permission for WinFsp.
!macro customInstall
  IfFileExists "$PROGRAMFILES32\WinFsp\bin\winfsp-x64.dll" teledisco_winfsp_ok 0
  IfFileExists "$PROGRAMFILES64\WinFsp\bin\winfsp-x64.dll" teledisco_winfsp_ok 0
  IfFileExists "$INSTDIR\resources\vendor\winfsp.msi" 0 teledisco_winfsp_ok
    DetailPrint "Installing WinFsp (drive component)..."
    ExecWait '"$SYSDIR\msiexec.exe" /i "$INSTDIR\resources\vendor\winfsp.msi" /passive /norestart' $0
    DetailPrint "WinFsp: code $0"
  teledisco_winfsp_ok:
!macroend
