#fase 1
#Comanda principal: New-ADOrganizationalUnit -Name Grups -Path "OU=MusicCloud,DC=Musiccloud,DC=local"

#Parts variables i fixes:  
#Variables: -Name i -Path
#Fixes: Cap

#Fitxer d'entrada: Dades\ous.csv, variables: NomOU, Ruta

#Dades correctes despres de capçalera: 
#NomOU,Ruta
#MusicCloud,DC=Musiccloud,DC=local
#Grups,OU=MusicCloud,DC=Musiccloud,DC=local

#situacions no normals:
# - Ruta del fitxer no es valid
# - Ruta OU no es valida
# - La OU ja existeix

# que fara el programa en cada situacio error

# - No es pot llegir el fitxer: cancelar el programa
# - Ruta OU no es valida: saltar la fila i continuar amb les seguents
# - L'OU ja existeix: saltar fila i continuar sense tornar a crear
# - En tots els casos: no es mostra cap error pantalla (try/catch)

$dades = import-csv "dades/ous.csv"
foreach ($linia in $dades) {
    New-ADOrganizationalUnit -Name $linia.NomOU  -Path $linia.Ruta
}


$OUS=Get-ADOrganizationalUnit -filter * |  where-object {$_.distinguishedname 
-notLike "*Domain*"} #elimini totes les OUS de el resultat de aquesta comanda  