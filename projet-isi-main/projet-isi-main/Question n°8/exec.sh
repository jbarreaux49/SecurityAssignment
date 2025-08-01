#Executer ctete commande pour la compilation

#gcc -o rmg rmg.c check_password.c -std=c99

touch ./dir_c/passwd
echo "lambda_b:root" >> ./dir_c/passwd
#Nous avons des problèmes de permission donc nous avons arbitrairement pour testeer rajouter la permission en rwx pour others :
chmod o+rwx ./dir_c 
chmod 777 ./dir_c/passwd

