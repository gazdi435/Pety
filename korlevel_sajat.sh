#!/bin/bash

if [ $# -ne 2 ]; then
  echo "Használat: $0 <template.txt> <adatbazis.txt>"
  exit 1
fi

template="$1"
adatbazis="$2"

if [ ! -f "$template" ] || [ ! -f "$adatbazis" ]; then
  echo "Hiba: a megadott fájl(ok) nem található(k)!"
  exit 2
fi

while IFS=',' read -r nev cim idopont; do
  [ -z "$nev" ] && continue
  sed "s/<nev>/$nev/g; s/<cim>/$cim/g; s/<időpont>/$idopont/g" "$template"
  echo "----------------------------------------"
done < "$adatbazis"
