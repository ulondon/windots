function Get-ChildItemNameColor { 
  param ($dir = ".") 
  $origFg = $Host.UI.RawUI.ForegroundColor

  foreach ($Item in (Get-ChildItem -Path $dir)) {
    if ($Item.Name.StartsWith(".")) {
      continue;
    }

    if ($Item.Name.StartsWith("_")) {
      continue;
    }

    if ($Item.LinkType -eq 'SymbolicLink') {
      Write-Host $Item.Name -ForegroundColor "Cyan" -NoNewline;
      Write-Host " -> " -NoNewline;
      Write-Host $Item.Target
      continue
    }

    if ($Item.Mode.StartsWith("d")) {
      $Host.UI.RawUI.ForegroundColor = "Blue"
    } else {
      Switch ($Item.Extension) { 
        ".Exe"  {$Host.UI.RawUI.ForegroundColor = "Yellow"} 
        ".ps1"  {$Host.UI.RawUI.ForegroundColor= "Yellow"} 
        ".cmd"  {$Host.UI.RawUI.ForegroundColor = "Green"} 
        ".msh"  {$Host.UI.RawUI.ForegroundColor = "Red"} 
        ".vbs"  {$Host.UI.RawUI.ForegroundColor = "Red"} 
        Default {$Host.UI.RawUI.ForegroundColor = $origFg} 
      } 
    }
    $Item.Name
    # echo ($Item.LinkType -eq 'SymbolicLink')
    $Host.UI.RawUI.ForegroundColor = $origFg
  }  
}
