# Make cd resolve symlinks
if (Test-Path alias:cd) {del alias:cd -Force}
function cd {
  $tgt = $((Get-Item $Args).Target)
  if ($tgt -eq $null) {
    Set-Location -Path "$Args"
  } else {
    Set-Location -Path $tgt
  }
}

if (Test-Path alias:ls) {del alias:ls -Force}
# function ls {Get-ChildItem -Path ${Args} -Name }
. "C:\Users\UriL\OneDrive - silentium\Documents\WindowsPowerShell\Get-ChildItemNameColor.ps1"
set-alias ls Get-ChildItemNameColor # -force -option allscope
Set-Alias -Name 'l' -Value ls

function which {(Get-Command ${Args}).Path } # doesn't work for functions/aliases

# windows redirect op > and tee functions results in a fuckin binary file
function redir {Out-File -FilePath ${Args} -Encoding ASCII }

# Resolve-Path without the excessive title and blank lines
function realpath {
  $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath("${Args}")
}

# Get-Location without the excessive title and blank lines
if (Test-Path alias:pwd) {del alias:pwd -Force}
function pwd {echo $pwd.Path}

# Microsoft is a disease
# function grep {Select-String -Pattern $Args}
# function grep {
#   [CmdletBinding()]
#   Param([Parameter(ValueFromPipelineByPropertyName)] $PArgs)
#   process {
#     Select-String -Pattern $PArgs
#   }
# }
# Set-Alias -Name 'g' -Value grep

# https://stackoverflow.com/questions/868264/du-in-powershell
# http://langexplr.blogspot.com/2007/03/implementation-of-du-s-in-powershell.html
function du1($dir=".") {
  gci $dir |
  %{$f=$_; gci -r $_.FullName |
    measure-object -property length -sum |
    select  @{Name="Name"; Expression={$f}},
            @{Name="Sum (MB)";
            Expression={"{0:N3}" -f ($_.sum / 1MB) }}, Sum } |
  sort Sum -desc |
  format-table -Property Name,"Sum (MB)", Sum -autosize
}

# TODO: remove the extra header and empty lines
if (Test-Path alias:diff) {del alias:diff -Force}
function diff($file1, $file2) {
    Compare-Object -ReferenceObject (Get-Content $file1) -DifferenceObject (Get-Content $file2)
}

# TODO: change the -Path to $Arg[0]
function touch {
    param(
        [string]$Path
    )
    if (-not (Test-Path -Path $Path)) {
        New-Item -Path $Path -ItemType File | Out-Null
    } else {
        (Get-Item $Path).LastWriteTime = Get-Date
    }
}

# mkdir without the pesky output
if (Test-Path alias:mkdir) {del alias:mkdir -Force}
function mkdir {
    # New-Item -Path "${Args[0]}" -ItemType Directory | Out-Null
    New-Item -Path "$Args" -ItemType Directory | Out-Null
}

function Remove-All($Path) {
    Remove-Item -Path $Path -Recurse -Force
    # Walkaround -Recurse issues according
    # (Get-ChildItem -Path $Path -Recurse) | ForEach-Object { $_.Delete() }
}
if (Test-Path alias:rmf) {del alias:rmf -Force}
Set-Alias -Name 'rmf' -Value Remove-All

. "$(Split-Path $PROFILE)\Write-Calendar.ps1"
if (Test-Path alias:cal) {del alias:cal -Force}
Set-Alias -Name 'cal' -Value Write-Calendar

. "$(Split-Path $PROFILE)\Get-Head.ps1"
if (Test-Path alias:head) {del alias:head -Force}
Set-Alias -Name 'head' -Value Get-Head
