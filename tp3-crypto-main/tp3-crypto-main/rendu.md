# Question 1

Ayanat travaillé sur le sujet avant le TP avant le cours j'ai réalisé un chiffrement qui n'était pas adapté à l'utilisation d'un XOR ! Je n'ai pas eu le temps de faire les modificaitions et j'ai donc gardé cela tel quel.

J'ai oublié de séparer les mot de passe dans l'implétentation 1 donc vos 2 clés USB ont le même mot de passe ! 


On a donc 2 responsables, A et B. Ils possèdent un mot de passe unique et une clé USB qui leur est propre.

Le matériel utilisé comprend donc 2 clés USB, une mémoire RAM et un disque dur.

Sur la clé USB0, on a la clé0 et sur la clé USB1, la clé1.

Dans la mémoire RAM, une KeyMaster permet de décrypter le fichier crypté contenu dans le disque.

Dans la RAM, on va à l'initialisation trouver 2 "morceaux de clé" qui correspondent à une moitié de keymaster que l'on va appeler sous-clé_user_0 et sous-clé_user_1.

Ces 2 sous-clés vont être cryptées. Sous-clé_user_0 va être cryptée par la clé1 (présente sur la clé USB 1) et on va la stocker sur la clé USB de l'utilisateur A, donc USB0. Ainsi, pour décrypter ce morceau de la clé keyMaster, on va avoir besoin que l'autre utilisateur (qui ne possède pas la clé USB) rentre son mot de passe.

Inversement, la sous-clé_user_1 va être cryptée par la clé 0 (présente sur la clé USB0) et on va stocker cette clé cryptée sur la clé USB1. Ainsi, pour accéder à ce morceau de la clé, l'autre utilisateur devra rentrer son mot de passe.

Une fois cela fait il faudra bien sûr détruire de la RAM sous_clé_0, ainsi que sous_clé_1 et KeyMaster qui permet de décrypter le fichier contenu dans le disque.

Ainsi, une fois que les 2 utilisateurs seront à côté, ils vont entrer sur le PC de l'autre leur mot de passe, ce qui va permettre de décrypter keymaster grace au 2 clés et ainsi de décrypter le fichier contenu sur le disque. On peut supposer l'utilisation de l'opérateur XOR pour retrouver notre clé keyMaster. Dans la mesure ou XOR va faire que si'lon ne possède que l'une des 2 clés on ne pourra pas brut force.

Cette solution respecte les points I,II,III, dans la mesure ou l'administrateur n'a pas accès au moyen de décrypter le fichier depuis le serveur. De même le disque n'a pas d'impacts sur le processus de sécurité dans le sens ou le fichier et crypté et on ne peut le décrypter sans les clés possedés par les utilisateurs.

De plus même si un des responsables décide de trahir l'autre il ne pourra rien faire sans sa clé USB et son mot de passe.

Alors que à l'inverse si on avait crypter à l'initilisation sous_clé0 avec la clé0 et qu'on l'avait stocké sur la clé USB0, on aurait pu décrypter la sous_clé0 comme laclé de décryptage serait contenu sur la cléUSB. Ainsi notre méthode est plus fiable.

# Question 2

J'ai essayé de créer un Keymaster que j'ai divisé en deux parties, puis d'effectuer un XOR entre ces deux morceaux pour reconstituer la "vraie" Keymaster, une nouvelle clé mais la vraie clé. Ainsi, la clé de cryptage serait le résultat du XOR entre les deux morceaux de la keymaster initiale. Donc, une fois que les deux représentants auraient réussi à décrypter les morceaux de clé sur leur clé USB, nous aurions alors à effectuer un XOR sur les deux résultats obtenus pour obtenir la vraie clé, et la simple concaténation aurait donné quelque chose qui n'aurait rien eu à voir. Cependant, j'ai rencontré un problème au moment de convertir les parties en binaire, ce qui a fait que je n'ai jamais réussi à concevoir la NewKeymaster.

J'avais également pensé à génerer 2 clés, qui auraient été directement chacune part00 et part01.

J'ai donc été obligé d'opter pour une implémentation plus simpliste avec de la concaténation par manque de temps à accorder au problème, même si ce n'est clairement pas une bonne pratique. Etant donné que l'on peut utiliser la technique de brut force avec la concaténation.

# Question 3

On peut envisager un processus où chaque responsable peut avoir un représentant. Ces représentants posséderont également une clé USB qui leur est propre ainsi qu'un mot de passe. Les nouvelles clés USB auront également une clé à l'intérieur qui leur est propre. Ainsi, la clé2 sera pour USB2 de l'utilisateur C et la clé3 pour USB3 de l'utilisateur D.

Nous utiliserons la même méthode que précédemment, en ajoutant des fichiers "sous_clé00bis" dans la clé USB0 et "sous_clé01bis" dans la clé USB1. Les clés USB des représentants seront USB2 et USB3. USB2 sera identique à USB0 et USB1 sera identique à USB3 (elles contiendront les mêmes fichiers).

Nous avons désormais 4 clés USB. "Clé00bis" correspondra à "partie00" cryptée par la clé de l'utilisateur D (USB3), et "sous_clé01bis" correspondra à "partie01" cryptée par la clé de l'utilisateur C (USB2). Ainsi, dans chaque clé USB, nous aurons deux fichiers "sous_clé" qui, une fois déchiffrés, fourniront une partie de la clé.

Cela nous permettra d'avoir 4 combinaisons : USB0+USB1, ainsi que USB0+USB3, puis USB2+USB3 et USB2+USB1. Cela nous permettra également de bien distinguer les représentants des responsables.

On va donc ajouter ces nouveaux fichiers dans les différentes clés USB et vérifier à chaque fois si le mot de passe entré par une personne permet, à l'aide de la clé contenue dans la clé USB, de décrypter un des 2 éléments sous-clé.

# Question 4 

Je n'ai pas eu le temps de l'implémenter.

# Question n°5

Pour retirer la responsabilité d'un responsable, on part du principe qu'on ne peut pas identifier les clés USB individuellement. Donc le seul moyen que je vois serait que si l'ensemble des autres USER sont connectés, ils décryptent le fichier crypté, puis relancent la phase d'initialisation. Ce qui va générer une nouvelle key master et de nouvelles sous_clés dans chaque clé USB qui permettront de déchiffrer le fichier nouvellement crypté dans le Disk à l'aide de la nouvelle KeyMaster. Ainsi la personne exclue aura une clé USB qui même une fois le mot de passe entrée ne correspondra à rien.

 # Question n°6