# Rendu "Les droits d’accès dans les systèmes UNIX"

## Binome

- Barreaux, Jules, email: jules.barreaux.etu@univ-lille.fr

- Lefranc, Néo, email: neo.lefranc.etu@univ-lille.fr

## Question 1

On ajoute l'utilisateur avec sudo adduser toto. Et on peut modifier l'utilisateur pour ajouter le groupe avec sudo usermod -aG ubuntu toto.

Avec les permissions "r--rw-r--" pour toto et le groupe ubuntu, si je suis actuellement sur le compte de toto et que je souhaite l'ouvrir en écriture, il n'y aura pas de problèmes. Car même si les 3 premiers caractères qui définissent les permissions de la personne qui possède le fichier sont "r--" et ne permettent pas l'écriture, le groupe auquel appartient le fichier est ubuntu. Or, toto appartient au groupe ubuntu.

On remarque que les permissions de groupe sont "rw-", ce qui signifie que les personnes appartenant au groupe ubuntu ont la permission d'écrire sur ce fichier. Donc, au final, toto aura la possibilité d'écrire dans ce fichier.

## Question 2

La permission "x" pour un répertoire permet à l'utilisateur de voir le contenu du répertoire ainsi que le contenu éventuel de ses sous-répertoires. Il peut également naviguer dans ces sous-répertoires.

Et chmod g-x pour enlever la permission seulement au groupe.

En repassant sur l'utilistauer toto on a "Permission denied" quand on essaye d'entrer dans le répertoire. Ce qui s'explique par le fait que toto n'est pas le créateur du fichier, et que le groupe de toto est ubuntu. Or la permission "x" est désactivé pour le groupe (ubuntu). Il est donc normal d'avoir ce message.

On fait touch data.txt pour créer le fichier.

Comme toto n'a pas la permission "x" sur mydir, lorsque l'on exécute la commande "ls -al mydir", on obtient le détail des fichiers présents à l'intérieur, mais les informations de permissions des fichiers sont masquées avec des points d'interrogation.

Cela s'explique par le fait que sans la permission d'exécution sur un répertoire, on n'a pas accès aux informations précises des fichiers contenus dans le répertoire, même si la permission de lecture est activée.
 

## Question 3

On a les utilisateurs toto et ubuntu:
toto: uid=1003(toto) gid=1002(ubuntu) groups=1002(ubuntu)
ubuntu: uid=1002(ubuntu) gid=1002(ubuntu) groups=1002(ubuntu)

En executant le fichier C avec l'utilisateur toto on obtient le résultat suivant:
EUID = 1003, EGID = 1002, RUID = 1003 RGID = 1002
Cannot open file: Permission denied

Maintenant si on fait: chmod u+s executable

On obtient le résultat suivant:

toto@penguin:/home/barreauxjules/ISI-TP1$ ./a.out ./mydir/data.txt 
EUID = 1002, EGID = 1002, RUID = 1003 RGID = 1002
File opens correctly
File content 

Avant début l'utilisateur "toto" ne peut pas ouvrir le fichier "data.txt" en raison des restrictions d'accès basées sur les UID et les droits du fichier.
En utilisant chmod u+s sur l'exécutable, lorsque "toto" l'exécute, il s'exécute avec les droits de l'utilisateur propriétaire ("ubuntu" avec UID 1002), permettant ainsi l'accès au fichier.
Le fichier s'ouvre avec succès dans le deuxième cas en raison du changement d'EUID. 
En bref  le programme s'exécute avec les droits de l'utilisateur propriétaire de l'exécutable (qui est "ubuntu" avec UID 1002), au lieu des droits de l'utilisateur qui a lancé le programme ("toto" avec UID 1003).


## Question 4

Après avoir fait chmod u+s print.py et en utilisant l'executable avec toto on obtient:

python3 print.py 
EUID = 1003 EGID =  1002 RUID =  1003 RGID =  1002


## Question 5

Pour visualiser le contenu de etc/passwd on fait cat etc/passwd.

La commande chfn permet de changer les informations d'un utilisateur, mot de passe nom, nom complet ect.

Le résultat de la commande ls -al /usr/bin/chfn 

toto@penguin:/$ ls -la /usr/bin/chfn 
-rwsr-xr-x 1 root root 54096 Jul 27  2018 /usr/bin/chfn

On peut voir que le setuid est activé. L'utilisateur root à toute les permissions.

Avant et après modification:
toto:x:1003:1002:,,,:/home/toto:/bin/bash
toto:x:1003:1002:,,07,:/home/toto:/bin/bash

## Question 6

Les mots de passe sont stockés dans /etc/shadow et non dans /etc/passwd, car l'accès à /etc/passwd est moins sécurisé. En revanche, /etc/shadow va restreindre l'accès aux informations avec un système de hachage de mots de passe.

De plus, /etc/shadow sera accessible uniquement à l'utilisateur root, ce qui garantit une meilleure protection des informations sensibles.

## Question 7

Voir script dans répertoire 

## Question 8

Le programme et les scripts dans le repertoire *question8*.

## Question 9

Le programme et les scripts dans le repertoire *question9*.

## Question 10

Les programmes *groupe_server* et *groupe_client* dans le repertoire
*question10* ainsi que les tests. 


