
[Setup]
AppName=ExpresseurV3
AppVersion=3.63
DefaultDirName={autopf}\ExpresseurV3
DefaultGroupName=ExpresseurV3
UninstallDisplayIcon={app}\expresseur.ico
OutputDir="..\expresseurV3_VC\setup"
OutputBaseFilename=ExpresseurV3_63_setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "..\expresseurV3_VC\basslua\x64\Release\expresseur.exe"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\expresscmd.exe"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\bass.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\bassmix.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\bassmidi.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\bassasio.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\lua53.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\libserialport.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\luabass.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\basslua.dll"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\*.jpg"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\*.png"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\*.lua"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\*.ly"; DestDir: "{app}";
Source: "..\expresseurV3_VC\basslua\x64\Release\*.wav"; DestDir: "{app}";
Source: "expresseur\expresseur.ico"; DestDir: "{app}";
Source: "example\*.mxl"; DestDir: "{app}\example\";
Source: "example\*.txt"; DestDir: "{app}\example\";
Source: "example\*.png"; DestDir: "{app}\example\";
Source: "example\*.txb"; DestDir: "{app}\example\";
Source: "ressources\*.sf2"; DestDir: "{app}\ressources\";
Source: "ressources\*.txt"; DestDir: "{app}\ressources\";
Source: "C:\Users\frevo\Documents\lilypond\lilypond-2.26.0\*"; DestDir: "{app}\lilypond"; Flags: recursesubdirs createallsubdirs
Source: "..\expresseurV3_VC\VC_redist.x64.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Icons]
Name: "{group}\ExpresseurV3"; Filename: "{app}\expresseur.exe"

[Run]
Filename: "{tmp}\VC_redist.x64.exe"; Parameters: "/install /quiet /norestart"; StatusMsg: "Installation des composants C++ en cours..."; Flags: waituntilterminated
