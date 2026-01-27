#!/bin/bash
# main system_check script

# load all files from lib
for file in /home/adsulak/pas/zadania/systemcheck/system_check/lib/*; do
  source "$file"
done

# call function
system_check

