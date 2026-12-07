#!/bin/bash
echo "Script editat de Hirceanu Patricia"
# verifica_ip nume ip server_dns
verifica_ip() {
    local name="$1"
    local ip="$2"
    local dns="$3"

    reale=$(nslookup "$name" "$dns" </dev/null 2>/dev/null | grep '^Address' | grep -v '#' | awk '{print $2}')

    if ! echo "$reale" | grep -qxF "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi
}

cat /etc/hosts | while read ip name rest; do

    case "$ip" in
        ""|\#*) continue ;;
    esac

    if [ -z "$name" ]; then
        continue
    fi

    verifica_ip "$name" "$ip" 8.8.8.8

done
