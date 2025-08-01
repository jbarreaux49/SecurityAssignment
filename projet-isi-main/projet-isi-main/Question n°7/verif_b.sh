#!/bin/bash


#Il est important d'avoir créer filea, fileb et filec avant !
# Retour de l'appel avec "$?"


#dir_b
echo "Lecture du fichier fileb.txt dans dir_b"
cat ./dir_b/fileb.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Modification d'un fichier dans dir_b"
echo "test jb" >> ./dir_b/fileb.txt 
if [ $? -eq 0 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "On va créer un fichier  filebbis dans dir_b"
touch ./dir_b/filebbis.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Créer un nouveau répertoire dans le dossier dir_b"
mkdir ./dir_b/repetoirenew
if [ $? -eq 0 ]; then 
    echo "Accpeté"
else
    echo "Erreur"
fi

echo "Suprimer un fichier dans le dossier dir_b"
rm -r ./dir_b/fileb.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Renommer un fichier dans le dossier dir_b"
mv ./dir_b/filebbis.txt dir_b/new_filec.txt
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

echo "Renommer un fichier dans le dossier dir_c"
mv ./dir_c/filec.txt dir_c/new_filec.txt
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


#dir_a

echo "Lecture d'un fichier contenu dans le repertoire dir_a"
cat ./dir_a/filea.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi


echo "Modifier les fichiers du dossier dir_a"
echo "test fichier dir_a" >> ./dir_a/filea.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi


echo "Suprimer les fichiers du dossier dir_a"
rm -r ./dir_a/filea.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else 
    echo "Erreur"
fi

echo "Créer un fichier dans le dossier dir_a"
touch ./dir_a/fileabis.txt
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi
