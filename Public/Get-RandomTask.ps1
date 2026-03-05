<#
.SYNOPSIS
    Tagastab juhusliku(d) ulesande(d) JSON failist.

.DESCRIPTION
    Kask loeb ulesandeid Data\tasks.json failist, voimaldab neid filtreerida teema (Topic) 
    ja raskusastme (Difficulty) jargi ning tagastab soovitud arvu juhuslikke ulesandeid.

.PARAMETER Topic
    Filtreerib ulesanded teema jargi (lubatud vaartused: loops, functions, strings, files, OOP, arrays, objects).

.PARAMETER MinDifficulty
    Minimaalne raskusaste (1-5). Vaikimisi 1.

.PARAMETER MaxDifficulty
    Maksimaalne raskusaste (1-5). Vaikimisi 5.

.PARAMETER Count
    Mitut juhuslikku ulesannet soovid (vaikimisi 1).

.PARAMETER AsText
    Tagastab ulesande lihtsa ja loetava tekstina, mitte PowerShell'i objektina.

.PARAMETER IncludeHint
    Tootab koos -AsText parameetriga, lisades tekstivaljundisse ka vihje.

.PARAMETER Path
    Tee tasks.json failini. Vaikimisi otsitakse mooduli asukohast Data kaustast.

.EXAMPLE
    Get-RandomTask -Topic "loops"

.EXAMPLE
    Get-RandomTask -MinDifficulty 2 -MaxDifficulty 4 -Count 2 -AsText -IncludeHint
#>
function Get-RandomTask {
    [CmdletBinding()]
    param (
        [ValidateSet('loops', 'functions', 'strings', 'files', 'OOP', 'arrays', 'objects')]
        [string]$Topic,

        [ValidateRange(1, 5)]
        [int]$MinDifficulty = 1,

        [ValidateRange(1, 5)]
        [int]$MaxDifficulty = 5,

        [int]$Count = 1,

        [switch]$AsText,
        [switch]$IncludeHint,

        [string]$Path = (Join-Path -Path $PSScriptRoot -ChildPath "..\Data\tasks.json")
    )

    $rawData = Get-TaskData -Path $Path
    if (-not $rawData) { return }

    # Normaliseeri andmed
    $normalizedTasks = $rawData | ForEach-Object { Normalize-Task -TaskRecord $_ }

    # Filtreeri teema jargi
    if ($PSBoundParameters.ContainsKey('Topic')) {
        $normalizedTasks = $normalizedTasks | Where-Object { $_.Topic -eq $Topic }
    }
    
    # Filtreeri raskusastme jargi
    $normalizedTasks = $normalizedTasks | Where-Object { 
        $_.Difficulty -ge $MinDifficulty -and $_.Difficulty -le $MaxDifficulty 
    }

    if (-not $normalizedTasks) {
        Write-Warning "Antud filtritele ei vasta uhtegi ulesannet."
        return
    }

    # Vali juhuslik(ud)
    $randomTasks = $normalizedTasks | Get-Random -Count $Count

    # Valjundi vormindamine
    if ($AsText) {
        foreach ($t in $randomTasks) {
            $text = "====================================`n"
            $text += "ULESANNE: $($t.Title) (Teema: $($t.Topic) | Raskus: $($t.Difficulty))`n"
            $text += "Aeg: $($t.EstimatedTimeMin) min | Autor: $($t.Author)`n"
            $text += "------------------------------------`n"
            $text += "$($t.Task)`n"
            
            if ($IncludeHint -and $t.Hint) {
                $text += "`n[VIHJE]: $($t.Hint)"
            }
            if ($t.OutputExample) {
                $text += "`n[NAIDE]: $($t.OutputExample)"
            }
            $text += "`n===================================="
            Write-Output $text
        }
    } else {
        return $randomTasks
    }
}