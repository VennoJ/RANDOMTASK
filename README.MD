# RandomTask Moodul

PowerShell moodul juhuslike programmeerimisülesannete pärimiseks. Toetab filtreerimist teema ja raskusastme järgi. Ühildub nii Windows PowerShell 5.1 kui ka PowerShell 7-ga.

## Paigaldamine kasutaja tasemel

1. Leia oma PowerShell moodulite kaust:
   - **Windows PowerShell 5.1:** `$env:USERPROFILE\Documents\WindowsPowerShell\Modules`
   - **PowerShell 7:** `$env:USERPROFILE\Documents\PowerShell\Modules`
2. Kopeeri `RandomTask` kaust (koos kõigi failide ja alamkaustadega) vastavasse `Modules` kataloogi.
3. Ava PowerShell ja sisesta: `Import-Module RandomTask`

## Kasutamise näited

**1. Lihtne kasutus (1 juhuslik objekt):**
```powershell
Get-RandomTask