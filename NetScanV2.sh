#! /bin/bash

#!/bin/bash

# 1. تعريف الألوان لجمالية الأداة
GREEN='\e[32m'
BLUE='\e[34m'
RED='\e[31m'
NC='\e[0m' # لإعادة اللون للطبيعي

# 2. التحقق من المدخلات (Arguments)
if [[ $1 == "--help" ]]
then
    echo -e "${BLUE}[*] This tool is for discovering live hosts in your network.${NC}"
    echo -e "[-] Usage: ./NetScanv2.sh --run"

elif [[ $1 == "--run" ]]
then
    # 3. الذكاء الديناميكي: استخراج أول 3 أرقام من شبكتك الحالية
    # لمسة احترافية: استخدمنا hostname -I لأنه أسرع وأدق من ifconfig ولا يتأثر باسم كرت الشبكة!
    BASE_IP=$(hostname -I | awk '{print $1}' | cut -d"." -f1,2,3)

    echo -e "${BLUE}[*] NetScan is running on network: $BASE_IP.0/24 ...${NC}"
    echo "--------------------------------------------------"

    # 4. حلقة for (أسرع وأنظف من while في هذه الحالة)
    for octet in {1..254}
    do
        TARGET="$BASE_IP.$octet"

        # 5. طريقة الفحص الآمنة والسريعة (بدون نصوص، فقط حالة الخروج 0)
        if ping -c 1 -W 1 "$TARGET" > /dev/null 2>&1
        then
            echo -e "${GREEN}[+] Host found, IP: $TARGET${NC}"
        fi
    done

    echo "--------------------------------------------------"
    echo -e "${BLUE}[*] Scan Complete!${NC}"

else
    # إذا أدخل المستخدم شيئاً خاطئاً أو لم يدخل شيئاً
    echo -e "${RED}[!] Error: Invalid option.${NC}"
    echo "Please type --help to know more information."
fi

