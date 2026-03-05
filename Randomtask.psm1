$privateFiles = Get-ChildItem -Path (Join-Path -Path $PSScriptRoot -ChildPath "Private") -Filter "*.ps1"
foreach ($file in $privateFiles) { . $file.FullName }

$publicFiles = Get-ChildItem -Path (Join-Path -Path $PSScriptRoot -ChildPath "Public") -Filter "*.ps1"
foreach ($file in $publicFiles) { . $file.FullName }

Export-ModuleMember -Function 'Get-RandomTask'
