#!/usr/bin/env bash

# rozdelim slovo na polovicu, druhu otocim, a porovnam

#input 2 sposoby
#1. sposob (pochopitelnejsi):
read -p "zadaj slovo:" slovo

##2. sposob (menej CPU):
##slovo="$1"

#pocet pismen v slove 2.sposoby

#pocet_pismen="$(echo -n "$slovo" | wc --chars)"

pocet_pismen="${#slovo}"

#parny pocet ? 2 moznosti

obratene_slovo=""

while read i; do
	obratene_slovo="$obratene_slovo${slovo:$i:1}"
done < <(seq $((pocet_pismen-1)) -1 0)

if [ $slovo == $obratene_slovo ]; then
	echo "slovo $slovo je palinfrom"
else
	echo "slovo $slovo nie je palindrom"
fi
