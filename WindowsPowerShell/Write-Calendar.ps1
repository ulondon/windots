function Write-Calendar {
    # Use -3 to show previous, current and next month side by side.
    # (Declared as a positional string, not [switch], because PowerShell's
    # parser treats a bare "-3" token as a negative number literal rather
    # than a parameter name, so a normal [switch]+alias('3') won't bind.)
    param(
        [Parameter(Position = 0)]
        [string]$Option
    )

    $today = Get-Date
    $threeMonth = ($Option -eq '-3' -or $Option -eq '3')

    if ($threeMonth) {
        $dates = -1, 0, 1 | ForEach-Object { $today.AddMonths($_) }
    } else {
        $dates = @($today)
    }

    Show-CalendarMonths -Dates $dates -Today $today
}

function Show-CalendarMonths {
    param($Dates, $Today)

    # ANSI escape codes for bold + bright color highlighting of today
    $esc = [char]27
    $todayStart = "$esc[1;92m"   # bold, bright green
    $todayEnd   = "$esc[0m"

    $monthGrids = foreach ($d in $Dates) {
        $year = $d.Year
        $month = $d.Month
        $firstOfMonth = Get-Date -Year $year -Month $month -Day 1
        $daysInMonth = [DateTime]::DaysInMonth($year, $month)
        $startOffset = [int]$firstOfMonth.DayOfWeek

        $cells = @()
        for ($i = 0; $i -lt $startOffset; $i++) {
            $cells += [pscustomobject]@{ Text = "   "; IsToday = $false }
        }
        for ($day = 1; $day -le $daysInMonth; $day++) {
            $isToday = ($year -eq $Today.Year -and $month -eq $Today.Month -and $day -eq $Today.Day)
            $cells += [pscustomobject]@{ Text = ([string]::Format("{0,3}", $day)); IsToday = $isToday }
        }
        while ($cells.Count % 7 -ne 0) {
            $cells += [pscustomobject]@{ Text = "   "; IsToday = $false }
        }

        $weeks = @()
        for ($i = 0; $i -lt $cells.Count; $i += 7) {
            $weeks += , ($cells[$i..($i + 6)])
        }

        [pscustomobject]@{
            Header = $firstOfMonth.ToString('MMMM yyyy')
            Weeks  = $weeks
        }
    }

    $maxWeeks = ($monthGrids | ForEach-Object { $_.Weeks.Count } | Measure-Object -Maximum).Maximum
    $colWidth = 21

    # Month/year headers
    foreach ($g in $monthGrids) {
        $pad = [Math]::Max(0, [int](($colWidth - $g.Header.Length) / 2))
        $text = (" " * $pad) + $g.Header
        Write-Host ("{0,-$colWidth}" -f $text) -NoNewline -ForegroundColor Cyan
        Write-Host "  " -NoNewline
    }
    Write-Host ""

    # Weekday headers
    foreach ($g in $monthGrids) {
        Write-Host (" Su Mo Tu We Th Fr Sa") -NoNewline -ForegroundColor Yellow
        Write-Host "  " -NoNewline
    }
    Write-Host ""

    for ($w = 0; $w -lt $maxWeeks; $w++) {
        foreach ($g in $monthGrids) {
            if ($w -lt $g.Weeks.Count) {
                foreach ($cell in $g.Weeks[$w]) {
                    if ($cell.IsToday) {
                        Write-Host -NoNewline "$todayStart$($cell.Text)$todayEnd"
                    } else {
                        Write-Host -NoNewline $cell.Text
                    }
                }
            } else {
                Write-Host -NoNewline (" " * $colWidth)
            }
            Write-Host "  " -NoNewline
        }
        Write-Host ""
    }
}
