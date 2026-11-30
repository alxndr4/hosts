#!/bin/bash

cat /etc/hosts | while read ip name rest; do

    
    case "$ip" in
        ""|\#*) continue ;;
    esac

  
    if [ -z "$name" ]; then
        continue
    fi

    
    reale=$(nslookup "$name" 8.8.8.8 </dev/null 2>/dev/null | grep '^Address' | grep -v '#' | awk '{print $2}')

   
    if ! echo "$reale" | grep -qxF "$ip"; then
        echo "Bogus IP for $name in /etc/hosts!"
    fi

done
