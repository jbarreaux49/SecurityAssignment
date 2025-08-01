#!/bin/bash


#Il est important d'avoir créer filea, fileb et filec avant !

echo "Lecture d'un fichier dans dir_c"
cat dir_c/filec.txt
if [ $? -eq 0 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Lecture dans  dir_a"
cat dir_a/filea.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Lecture dans  dir_b"
cat dir_b/fileb.txt 
if [ $? -eq 1 ]; then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Créer un fichier dans le dossier dir_c"
touch dir_c/filecbis.txt
if [ $? -eq 0 ] 
then 
    echo "Accepté"
else
    echo "Erreur"
fi

echo "Modifier fichier du dossier dir_c"
echo "hello" >> dir_c/filec.txt 
if [ $? -eq 0 ]
then 
    echo "Accepté"
else 
    echo "Refusé"
fi

echo "Suprimer les fichiers des dossiers dir_a"
rm -r dir_a/fileabis.txt 
if [ $? -eq 0 ]
then 
    echo "Accepté"
else 
    echo "Refusé"
fi

echo "Suprimer les fichiers des dossiers dir_b"
rm -r dir_b/filebbis.txt 
if [ $? -eq 0 ]
then 
    echo "Accepté"
else 
    echo "Refusé"
fi

echo "Suprimer les fichiers des dossiers dir_c"
rm -r dir_c/filecbis.txt 
if [ $? -eq 0 ]
then 
    echo "Accepté"
else 
    echo "Refusé"
fi
