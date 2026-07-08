#! /bin/bash

#!/bin/bash

GREEN='\e[32m'
BLUE='\e[34m'
RED='\e[31m'
NC='\e[0m' # لإعادة اللون للطبيعي

if [[ $1 == "--help" ]]
then
    echo -e "${BLUE}[*] This tool is for discovering live hosts in your network.${NC}"
    echo -e "[-] Usage: ./NetScanv2.sh --run"

elif [[ $1 == "--run" ]]
then
    BASE_IP=$(hostname -I | awk '{print $1}' | cut -d"." -f1,2,3)

    echo -e "${BLUE}[*] NetScan is running on network: $BASE_IP.0/24 ...${NC}"
    echo "--------------------------------------------------"

    # 4. حلقة for (أسرع وأنظف من while في هذه الحالة)
    for octet in {1..254}
    do
        TARGET="$BASE_IP.$octet"

        if ping -c 1 -W 1 "$TARGET" > /dev/null 2>&1
        then
            echo -e "${GREEN}[+] Host found, IP: $TARGET${NC}"
        fi
    done

    echo "--------------------------------------------------"
    echo -e "${BLUE}[*] Scan Complete!${NC}"

else
    echo -e "${RED}[!] Error: Invalid option.${NC}"
    echo "Please type --help to know more information."
fi

