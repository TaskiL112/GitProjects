#!/bin/bash

echo -e "\e[34m[*] Starting Network Sweep (192.168.1.1 - 254)...\e[0m"

# 1. نمسح الشبكة بالكامل من 1 إلى 254
for i in {1..254}
do 
    IP="192.168.100.$i"

    # أضفنا خيار -W 1 لكي لا ينتظر طويلاً إذا كان الجهاز ميتاً (ينتظر ثانية واحدة فقط)
    if ping -c 1 -W 1 $IP > /dev/null 2>&1
    then 
        echo -e "\e[32m[+] Host $IP is UP\e[0m"
	else echo -e "\e[31m[-] Host $IP is DOWN\e[0m"
    fi
done

echo -e "\e[34m[*] Scan Complete! Extracting MAC Addresses from ARP table:\e[0m"
# 2. بعد انتهاء المسح، نطبع جدول الـ ARP لنرى الهويات الحقيقية للأجهزة
arp -a | grep -v "incomplete"

