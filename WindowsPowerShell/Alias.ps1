function .. {cd ..}
function ... {cd ..\..}
function .... {cd ..\..\..}

# When I become dyslexic
Set-Alias -Name 'snv' -Value svn

function svnbranch($repo="KLM") {
  svn ls http://dev-pc:82/svn/$repo/branches
}
# Set-Alias -Name 'snvbranch' -Value svnbranch

function svndiff() {svn diff $Args | diff-so-fancy | less -ir}
# Set-Alias -Name 'snvdiff' -Value svndiff

function svndiffg() {svn diff $Args --diff-cmd meld}
# Set-Alias -Name 'snvdiffg' -Value svndiffg

function svnmod() {
    svn st | rg -v '\?' | bat
}

function svncf() {
    svn ci -F zcommit.txt
}

# Code Grepping
function gch() {
    rg -i "$Args" -g '*.c' -g '*.h' -g '*.ti' -g '*.cpp' -g '*.hpp'
}

if (Test-Path alias:gm) {del alias:gm -Force}
function gm() {
    rg -i "$Args" -g '*.m'
}

function gpy() {
    rg -i "$Args" -g '*.py'
}

function Grep-CSharp() {
    rg -i "$Args" -g '*.cs' -g '*.cshtml' -g '*.razor'
}
if (Test-Path alias:gcs) {del alias:gcs -Force}
Set-Alias -Name 'gcs' -Value Grep-CSharp


# Git
function Git-Commit-MsgFile() {
    $MsgFile = "$env:ONEDRIVE\Documents\Work\zCurrent\changes\zcommit.txt"
    git commit -F $MsgFile
}
Set-Alias -Name 'ci' -Value Git-Commit-MsgFile

function Git-Push-Branch($branch) {
    # TODO: use git to determine which branch I'm on and use it
    # TODO: option to add --force-with-lease
    git push -u origin $branch
}
Set-Alias -Name 'pb' -Value Git-Push-Branch

function Git-Difftool-Meld() {
    # No args: diff of unstaged changes
    # args: <hash1> <hash2>
    git difftool --tool=meld --dir-diff $Args
}
Set-Alias -Name 'gdiff' -Value Git-Difftool-Meld

function Git-Branch() {
    git branch -avv
}
Set-Alias -Name 'gb' -Value Git-Branch

function Git-Worktree-List() {
    git worktree list
}
Set-Alias -Name 'gwl' -Value Git-Worktree-List

function Convert-MD-HTML-Pandoc() {
    $FileIn  = $Args[0]
    if ($Args.Count -gt 1) {
        $FileOut = $Args[1]
    } else {
        $FileOut = [System.IO.Path]::ChangeExtension($FileIn, "html")
    }

    # $Extra = @(
    #     "-V", "maxwidth=100%",
    #     "-V", "margin-left=20px",
    #     "-V", "margin-right=20px"
    # )
    # pandoc.exe -f gfm -t html -s $FileIn -o $FileOut @Extra
    pandoc -f gfm -t html -s $FileIn -o  $FileOut --css=C:\Users\UriL\CurrWork\changes\style.css
}
Set-Alias -Name 'panmd2h' -Value Convert-MD-HTML-Pandoc
