#! /bin/sh

resultat=""
# lecture de f_anglais.txt ligne par ligne
n_langlais=`wc -l f_anglais.txt | cut -f1 -d ' '`
i_langlais=1
while [ $i_langlais -le $n_langlais ]
do
    # lire la $i_langlaisè ligne
    ligne=`head -n $i_langlais f_anglais.txt | tail -n 1`
    # parcourir les mots de cette ligne
    for mot in $ligne
    do
        # !!!! AUCUN BESOIN DU TOUT D'UN TROISIÉME BOUCLE !!!!
	# !!!! UTILISE GREP ET RIEN D'AUTRE (comme sed) !!!!
        # trouver la traduction du mot AVEC GREP
        # ATTENTION '^$mot ' EMPÉCHE LE SHELL D'INTERPRETER $mot
        traduction=`grep "^$mot " dico.txt | cut -f2 -d ' '`
        # ajouter cette traduction
        if [ "$resultat" == "" ]
        then
            # pour que la sortie soit correcte, si le résultat est vide,
            # la traduction doit être affectée elle-même (sans espace)
            resultat="$traduction"
        else
            resultat="$resultat $traduction"
        fi
    done
    # ajouter le resultat
    echo "$resultat" >> f_francais.txt
    # vider le resultat
    resultat=""
    i_langlais=`expr $i_langlais + 1`
done
