param(
    [string]$fitxerOUs = ".\Dades\ous.csv",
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

New-OUs $fitxerOUs $rutaDefecte