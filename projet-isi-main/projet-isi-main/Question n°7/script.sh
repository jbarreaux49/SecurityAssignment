sudo adduser admin 
sudo addgroup groupe_a
sudo addgroup groupe_b
sudo adduser lambda_a
sudo adduser lambda_b

sudo usermod -g groupe_a lambda_a
sudo usermod -g groupe_b lambda_b

mkdir dir_a
mkdir dir_b
mkdir dir_c


#Modification du propriétaire et du groupe -> admin l'owner et le groupe après les ":"
sudo chown admin:groupe_a dir_a
sudo chown admin:groupe_b dir_b
sudo chown admin:admin dir_c 

#groupe a
#lecture dans dir_a et dir_c
#Ne peut pas modif dans dir_c, ni renommer ni effacer, ni créer de nouveau fichier 
#Peuvent tout modif peuvent créer fichier et repertoire dans dir_a
#Ne peuvent pas effacer ni renommer dans dir_a qui leur app pas
#Peuvent pas lire ni modif ni effacer dans dir_b et ne peuvent pas créer de nouveau fichier dans dir_b 

#dir_a
chmod g=rwx dir_a 
chmod o-rwx dir_a 
chmod o=r dir_c
chmod g=rwx dir_b
chmod o-rwx dir_b


chmod u+w dir_a
chmod u+w dir_c
chmod u=w dir_c 


#Fichier pour les test après 
su root
touch dir_a/filea.txt
touch dir_b/fileb.txt
touch admin/filec.txt

chown admin:groupe_a ./dir_a/filea.txt
chown admin:groupe_b ./dir_b/fileb.txt
chown admin:admin ./dir_c/filec.txt



