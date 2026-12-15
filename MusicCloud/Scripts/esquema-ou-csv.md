Scripts simples
1.Determinar quina comanda necessito per cumplir l'objectiu
	Executar la comanda
	Examinar el resultat de la mateixa

Objectiu principal: crear uo, comanda: New-ADOrganizationalUnit 

Si la ruta no existeix o la OU ja esta creada, surtira error.
    
2.Necessito altres comandes?
Si:
Get-ADObject - Comprobar si la ruta existeix
Get-ADOrganizationalUnit - Comprovar si la OU existeix
Import-CSV - llegir dades dins fitxer CSV

3.Haig de guardar el resultat en alguna variable? 
Sí, en una variable, ex:$dades
4.Quines operacions faig sobre la variable?
Faig servir el try /catch i -ErrorAction -Stop perque no mostri l'error per pantalla

Bucle foreach per recorrer variable dades fila per fila

Scripts complexos
Convertir l'enunciat en scripts més simples. No vol dir fer el script, sino redactar un script més simple

- Entrar Dades d'entrada
- Comprovacio fitxer csv
- Llegir el fitxer
- Recorrer fila per fila cada linia del CSV
- Posaro tot dins una funcio
