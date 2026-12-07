#! /bin/sh

parcourir() {
	# ici:
	# - ls -l $1 = afficher les contenus du $1
	# - tr -s ' ' = supprimer les répetitions consecutives (-s) de ' ';
	# c'est nécessaire pour cut
	# - grep '^d' = ne laisser que les lignes commençantes par 'd',
	# c-à-d ceux qui designent des répertoires
	# - cut -d ' ' -f9 = ne laisser que le 9me champ (nom) des lignes
	# filtrées de ls -l

	# pour chaque sous-répertoire:
	for srep in $(ls -l $1 | tr -s ' ' | grep '^d' | cut -d ' ' -f9)
	do
		# affiche son nom propre
		echo "$2 `basename $srep`"
       		# parcours récursif de $rep
		parcourir $1/$srep "|  $2"
	done		
}

# validation des arguments
if [ $# -ne 1 ]
then
	echo "Usage : $0 [répertoire_à_parcourir]"
	exit 1
fi

# validation des droits
if [ ! -d $1 -o ! -r $1 -o ! -x $1 ]
then
	echo "$1 : répertoire inaccessible ou manque des droits"
	exit 2
fi

basename $1
parcourir $1 '+-'
