#!/bin/bash

# ad soyad: Ahmet Enes KÜFECİ
# öğrenci Numarası: 2420171036
# docker temelleri: https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=1kZCedDmJy
# siber güvenlik linux işletim sistemi: https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=qKrhe9aDp1
# linux bash script eğitimi: https://credsverse.com/credentials/85fffc50-218f-4d86-9902-b68fa1d5f885
date '+%Y-%m-%dT%H:%M:%S' > report.log

echo "islemci:" >> report.log
wmic cpu get Manufacturer, Name | tr -d '\000' | tr -d '\r' >> report.log

echo "ram:" >> report.log
wmic memorychip get Manufacturer, PartNumber, SerialNumber, Capacity | tr -d '\000' | tr -d '\r' >> report.log

echo "anakart:" >> report.log
wmic baseboard get Manufacturer, Product, SerialNumber | tr -d '\000' | tr -d '\r' >> report.log
wmic csproduct get UUID | tr -d '\000' | tr -d '\r' >> report.log

echo "disk:" >> report.log
wmic diskdrive get Manufacturer, Model, SerialNumber, Size | tr -d '\000' | tr -d '\r' >> report.log

echo "mac bilgisi:" | tr -d '\000' | tr -d '\r' >> report.log
getmac >> report.log

read -r -s -p "Parola giriniz: " PAROLA
echo ""

gpg --batch --yes --pinentry-mode loopback --symmetric --cipher-algo AES256 --passphrase-fd 0 --output report.log.gpg report.log <<< "$PAROLA"

rm report.log