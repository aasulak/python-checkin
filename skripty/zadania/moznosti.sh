#!/usr/bin/env bash
 


 
while true; do
  clear
  echo "1 - vypíš meno a aktuálnu cestu používateľa"
  echo "2 - vypíš IPv4 IP adresy"
  echo "3 - vypíš názov a verziu linuxovej distribúcie"
  echo "4 - vykonaj príkaz (zadaj príkaz a ten sa spustí)"
  echo "5 - exit"
  echo
  read -rp "Zadaj voľbu: " volba
 
  case "$volba" in
    1)
      echo
      echo "Meno: $(whoami)"
      echo "Cesta: $(pwd)"
      ;;
 
    2)
      echo
      echo "IPv4:"
      #
      ip -4 -o addr show scope global | awk '{split($4,a,"/"); print $2": "a[1]}' 
      ;;
 
    3)
      echo
      if [ -r /etc/os-release ]; then
        . /etc/os-release
        echo "Distribucia: $NAME"
        echo "Verzia: $VERSION"
      else
        echo "Nepodarilo sa nájsť /etc/os-release, vypisujem uname:" 
        uname -srm
      fi
      ;;
 
    4)
      echo
      read -rp "Daj prikaz na spustenie: " prikaz
      if [ -n "$prikaz" ]; then
        echo
        bash -c "$prikaz"
      else
        echo "Nic si nedal"
      fi
      ;;
 
    5)
      echo "Konec."
      exit 0
      ;;
 
    *)
      echo "Skus zas"
      ;;
  esac
 
  echo
  read -rp "Daj enter na pokracovanie" _
done
