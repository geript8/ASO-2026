param(
    [string]$fitxerOUs = ".\Dades\ous.csv",
    [string]$fitxerGrups = ".\Dades\grups.csv",
    [string]$rutaDefecte = "DC=Musiccloud,DC=local"
)

function New-OUs($fitxer, $base) {
    if (-not (Test-Path $fitxer)) { return }
    foreach ($o in (Import-Csv $fitxer)) {
        if ($o.Ruta) {
            $desti = $o.Ruta
        } else {
            $desti = $base
        }
        try {
            if (-not (Get-ADOrganizationalUnit -Identity "OU=$($o.NomOU),$desti" -ErrorAction SilentlyContinue)) {
                New-ADOrganizationalUnit $o.NomOU -Path $desti -ErrorAction Stop | Out-Null
            }
        } catch {}
    }
}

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

New-OUs $fitxerOUs $rutaDefecte
New-Grups $fitxerGrups $rutaDefecte