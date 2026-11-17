param(
    [string]$fitxerGrups = ".\Dades\grups.csv",
    [string]$rutaDefecte = "DC=Musiccloud,DC=local"
)

function New-Grups($fitxer, $base) {
    if (-not (Test-Path $fitxer)) { return }
    $dades = Import-Csv $fitxer

    foreach ($d in $dades) {
        if ($d.RutaOU) {
            $desti = $d.RutaOU
        } else {
            $desti = $base
        }
        try { $null = Get-ADOrganizationalUnit -Identity $desti -ErrorAction Stop } catch { return }
    }

    foreach ($d in $dades) {
        if ($d.RutaOU) {
            $desti = $d.RutaOU
        } else {
            $desti = $base
        }
        if (-not (Get-ADGroup -Identity $d.NomGrup -ErrorAction SilentlyContinue)) {
            New-ADGroup $d.NomGrup -Path $desti -GroupScope Global -ErrorAction SilentlyContinue | Out-Null
        }
    }
}

New-Grups $fitxerGrups $rutaDefecte