#!/bin/bash

echo "Enter the password for decrypting USB key 0:"
read -s password0

if openssl enc -d -aes-256-cbc -in ./usb0/part00.pem.enc -out ./usb0/part00.pem -pass "pass:$password0" &> /dev/null; then
    echo "Decryption of USB key 0 successful."
else
    echo "Incorrect password for USB key 0. Aborting decryption process."
    exit 1
fi

echo "Enter the password for decrypting USB key 1:"
read -s password1

if openssl enc -d -aes-256-cbc -in ./usb1/part01.pem.enc -out ./usb1/part01.pem -pass "pass:$password1" &> /dev/null; then
    echo "Decryption of USB key 1 successful."
else
    echo "Incorrect password for USB key 1. Aborting decryption process."
    exit 1
fi

cat ./usb0/part00.pem ./usb1/part01.pem > ./RamDisk/Keymaster_recreated.pem
chmod 777 ./RamDisk/Keymaster_recreated.pem

for file in ./Disk/*.enc; do
    decrypted_file="${file%.enc}"
    openssl enc -d -aes-256-cbc -in "$file" -out "$decrypted_file.txt" -pass "file:./RamDisk/Keymaster_recreated.pem" &> /dev/null
done

echo "Enter your name:"
read name


echo "Enter your credit card number:"
read credit_card


if grep -q "^$name:$credit_card$" ./Disk/csvetcarte.txt; then
    echo "The entry already exists. Removing it."
    sed -i "/^$name:$credit_card$/d" ./Disk/csvetcarte.txt
else
    echo "The entry does not exist."
fi

# Recrypter le fichier csvetcarte
openssl enc -aes-256-cbc -salt -in ./Disk/csvetcarte.txt -out ./Disk/csvetcarte.enc -pass "file:./RamDisk/Keymaster_recreated.pem" &> /dev/null

echo "Keymaster recreated successfully."

# Nettoyer les fichiers temporaires
rm -r ./Disk/*.txt
rm -r ./usb0/part00.pem
rm -r ./usb1/part01.pem
rm -r ./RamDisk/Keymaster_recreated.pem
