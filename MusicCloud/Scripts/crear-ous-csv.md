param(
    [Parameter(Mandatory=$false)]
    [string]$fitxer = ".\Dades\ous.csv",

    [Parameter(Mandatory=$false)]
    [string]$rutaDefecte = "DC=Musiccloud,DC=local"
)

function Nou-OUSFitxer {
    param(
        [string]$csv,
        [string]$rutaBase
    )
}

Nou-OUSFitxer -csv $fitxer -rutaBase $rutaDefecte
