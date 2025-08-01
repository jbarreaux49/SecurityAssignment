#!/bin/bash


#Il est important d'avoir créer filea, fileb et filec avant !

# Retour de l'appel avec "$?"


#dir_a
echo "Lecture du fichier filea.txt dans dir_a"
cat ./dir_a/filea.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi


echo "On va créer un fichier  fileabis dans dir_a"
touch ./dir_a/fileabis.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Renommer un fichier dans le dossier dir_a"
mv ./dir_a/filea.txt dir_c/new_filea.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Créer un nouveau répertoire dans le dossier dir_a"
mkdir ./dir_a/repetoirenew
if [ $? -eq 0 ]; then 
    echo "Accpeté"
else
    echo "Erreur"
fi

echo "Suprimer un fichier dans le dossier dir_a"
rm -r ./dir_a/new_filea.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

#dir_c

echo "Lecture du fichier filec dans dir_c"
cat ./dir_c/filec.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi


echo "Modification d'un fichier dans dir_c"
echo "test jb" >> ./dir_c/filec.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Suprimer un fichier dans le dossier dir_c"
rm -r ./dir_c/filec.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Créer un fichier dans le dossier dir_c"
touch ./dir_c/filecbis.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Renommer un fichier dans le dossier dir_c"
mv ./dir_c/filec.txt dir_c/new_filec.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

#dir_b

echo "Modifier les fichiers du dossier dir_b"
echo "test fichier dir_b" >> ./dir_b/fileb.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Lecture d'un fichier contenu dans le repertoire dir_b"
cat ./dir_b/fileb.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Suprimer les fichiers du dossier dir_b"
rm -r ./dir_b/fileb.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Créer un fichier dans le dossier dir_b"
touch ./dir_b/filebbis.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi
