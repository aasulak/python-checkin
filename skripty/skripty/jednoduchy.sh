#!/bin/bash

read -p "Zadaj nieco: $input"  input
pocet=$(echo"$input" | wc -c)
echo -n "co si napisal: $input"
echo "znakov: $pocet"
