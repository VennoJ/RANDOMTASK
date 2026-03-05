function Get-TaskData {
    param ([string]$Path)
    if (-Not (Test-Path -Path $Path)) {
        Write-Warning "Andmefaili ei leitud: $Path"
        return $null
    }
    $jsonContent = Get-Content -Path $Path -Raw
    return (ConvertFrom-Json -InputObject $jsonContent)
}
