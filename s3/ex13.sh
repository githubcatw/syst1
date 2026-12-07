#! /bin/sh

afficher() {
    rep="$1"
    # parcourir ce répertoire sous présumption qu'on a le droit de le faire
    # (en affichant seulement les sous-répertoires que l'on peut parcourir)
    i=1
    for sousrep in `ls -l "$rep" | grep '^dr.x' | tr -s ' ' | cut -f9 -d ' '`
    do
        echo "$i : $sousrep"
        i=`expr $i + 1`
    done
    # afficher les cas particuliers
    echo << FIN
0 : répertoire courant
-1 : monter d'un répertoire
-2 : se términer
FIN
}

fermer=""
rep=`pwd`

while [ "$fermer" != "oui" ]
do
    echo $rep
    afficher $rep
    # lire le choix d'utilisateur
    echo "Votre choix : \c" # \c supprime le \n qui est ajouté par défaut au fin
                            # remarque: si cela affiche le \c, utilisez "echo -e"
    read choix
    # agir
    case $choix in
        # -2 => fermer
        '-2')
            fermer=oui
            ;;
        # 0 => ne rien faire
        0)
            ;;
        # -1 => monter d'un répertoire
        '-1')
            # obtenons la profondeur (depth) en utilisant wc
            # le tr traduit chaque / en espace, ce qui signifie un mot pour wc
            prof=`echo $rep | tr '/' ' ' | wc -w`
            # enfin, on peut utiliser cut pour jeter le dernière nom
            # (1-$prof affiche tout )
            rep=`echo $rep | cut -f 1-$prof -d '/'`
            ;;
        # tous autres cas
        *)
            # trouver le rep. dont on a besoin
            # même chaîne des commandes qu'en "afficher"
            rep="$rep/`ls -l "$rep" | grep '^dr.x' | tr -s ' ' | cut -f9 -d ' ' | head -n $choix | tail -n 1`"
            ;;
    esac
done
