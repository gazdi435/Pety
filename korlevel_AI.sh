#!/bin/bash
if [ $# -lt 2 ]; then
  echo "Használat: $0 <template_file> <database_file>"
  exit 1
fi

template=$1
db=$2

while IFS=',' read -r name address date; do
  [ -z "$name" ] && continue
  message=$(cat "$template")
  message=${message//<nev>/$name}
  message=${message//<cim>/$address}
  message=${message//<időpont>/$date}
  echo "$message"
  echo "----------------------------------------"
done < "$db"
