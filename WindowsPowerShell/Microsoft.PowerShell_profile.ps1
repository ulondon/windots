function prompt {
    $p = Split-Path -leaf -path (Get-Location)
    "$p> "
}
 
# Shows navigable menu of all options when hitting Tab
Set-PSReadlineKeyHandler -Key Tab -Function MenuComplete

# Autocompletion for arrow keys
Set-PSReadlineKeyHandler -Key UpArrow -Function HistorySearchBackward
Set-PSReadlineKeyHandler -Key DownArrow -Function HistorySearchForward

# Add C# compiler to path (csc.exe)
$env:PATH += ";$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319"

# Add C++ compiler to path (cl.exe)
# TODO: automatic get version folder name
# $env:PATH += ";C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.36.32532\bin\Hostx64\x64"
$env:PATH += ";$env:PROGRAMFILES\Microsoft Visual Studio\2022\Community\VC\Tools\MSVC\14.44.35207\bin\Hostx64\x64"
$env:MW_MINGW64_LOC = "C:\Users\UriL\scoop\apps\gcc\current"

# Add MyUtils to PATH & py-repos to PYTHONPATH
. "$env:ONEDRIVE\Documents\WindowsPowerShell\MyPaths.ps1"

# Aliases
. "$env:ONEDRIVE\Documents\WindowsPowerShell\AliasX.ps1" # unix friendly aliases
. "$env:ONEDRIVE\Documents\WindowsPowerShell\Alias.ps1"  # misc aliases
