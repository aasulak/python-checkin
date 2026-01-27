#!/bin/bash
set -eu

# vytvori docasne subory pre mena a vek
names_file=$(mktemp /tmp/mena.XXXXXX)
ages_file=$(mktemp /tmp/vek.XXXXXX)

# zapise nejake mena a veky do tychto suborov
echo -e "Peter\nJana\nLukas\nEva\nMarek" > "$names_file"
echo -e "18\n20\n19\n22\n21" > "$ages_file"

# spoji mena a veky do jedneho suboru pomocou paste
merged_file=$(mktemp /tmp/vekova_kategorizacia.XXXXXX)
paste "$names_file" "$ages_file" > "$merged_file"

# vypise absolutnu cestu k suboru
echo "Absolutna cesta:"
realpath "$merged_file"

# vytvori docasny subor s povolaniami
prof_file=$(mktemp /tmp/professions.XXXXXX)
echo -e "student\nstudent\nstudent\nteacher\nstudent" > "$prof_file"

# vypocita pocet studentov
students=$(grep -c "student" "$prof_file")

echo "Pocet studentov: $students"

# volitelne: vypis subory
echo
echo "Names file:"
cat "$names_file"

echo
echo "Ages file:"
cat "$ages_file"

echo
echo "Professions file:"
cat "$prof_file"

