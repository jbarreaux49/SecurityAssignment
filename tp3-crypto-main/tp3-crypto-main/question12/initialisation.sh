#Fonctionne PAS


#!/bin/bash
rm -r ./Disk/*
rm -r ./usb0/*
rm -r ./usb1/*
rm -r ./RamDisk/*

rmdir ./Disk
rmdir ./usb0
rmdir ./usb1
rmdir ./RamDisk
rmdir ./Disk


mkdir ./usb0
mkdir ./usb1
mkdir ./RamDisk
mkdir ./Disk


openssl genrsa 4096 > ./RamDisk/Keymaster.pem

touch ./Disk/csvetcarte.txt

for file in ./Disk/*.txt; do
	openssl rsautl -encrypt -in $file -inkey ./RamDisk/Keymaster.pem -out $file.enc
	mv -- $file.enc ${file%.txt}.enc
	rm $file
	echo "File $file encrypted successfully"
done


split -l 28 -d --additional-suffix=.pem ./RamDisk/Keymaster.pem ./RamDisk/part


openssl genrsa -out ./usb0/cle0.pem 2048
openssl genrsa -out ./usb1/cle1.pem 2048

echo "MDP de A:"
read -s password


openssl enc -aes-256-cbc -salt -in ./RamDisk/part00.pem -out ./usb0/part00.pem.enc -pass "pass:$password"
openssl enc -aes-256-cbc -salt -in ./RamDisk/part01.pem -out ./usb1/part01.pem.enc -pass "pass:$password"


rm ./RamDisk/part00.pem ./RamDisk/part01.pem ./RamDisk/Keymaster.pem
rm -f ./RamDisk/Keymaster_recreated.pem

