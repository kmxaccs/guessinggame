
#!/bin/bash

# Fonction pour compter les fichiers du dossier actuel
compter_fichiers() {
    find . -maxdepth 1 -type f | wc -l
}

# Stocker le nombre correct de fichiers
nombre_correct=$(compter_fichiers)

# Message de bienvenue
echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers se trouvent dans le dossier actuel ?"

# Demander une réponse jusqu'à ce qu'elle soit correcte
while true
do
    read -r -p "Votre estimation : " estimation

    if [[ ! "$estimation" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre valide."

    elif (( estimation < nombre_correct ))
    then
        echo "Trop petit ! Essayez encore."

    elif (( estimation > nombre_correct ))
    then
        echo "Trop grand ! Essayez encore."

    else
        echo "Félicitations ! Vous avez trouvé la bonne réponse !"
        break
    fi
done
