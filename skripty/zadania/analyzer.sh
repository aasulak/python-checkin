#!/bin/bash
set -eu

if [ "${3:-}" = "--debug" ]; then
  set -x
fi

if [ $# -lt 2 ]; then
  echo "Error: provide file path and --type"
  exit 2
fi

file=$1
type=$2

if [ ! -f "$file" ]; then
  echo "Error: file not found"
  exit 2
fi

echo "Script: $0"
echo "File: $file"

case "$type" in
  --type=log)
    lines=$(wc -l < "$file")
    err=$(grep -c "ERROR" "$file" || true)
    warn=$(grep -c "WARNING" "$file" || true)
    info=$(grep -c "INFO" "$file" || true)

    echo "Lines: $lines"
    echo "ERROR: $err"
    echo "WARNING: $warn"
    echo "INFO: $info"
    head -n 5 "$file"
    tail -n 5 "$file"

    [ "$err" -gt 0 ] && echo "Errors found" || echo "No errors"

    {
      echo "Lines: $lines"
      echo "ERROR: $err"
      echo "WARNING: $warn"
      echo "INFO: $info"
    } > log_report.txt

    echo "Saved to log_report.txt"
    ;;

  --type=csv)
    sed '/^$/d' "$file" > csv_clean.txt
    records=$(wc -l < csv_clean.txt)
    echo "Records: $records"
    echo "Third column values:"
    awk -F, 'NR>1{print $3}' csv_clean.txt

    sum=0
    count=0
    for v in $(awk -F, 'NR>1 && $3 ~ /^[0-9]+$/ {print $3}' csv_clean.txt); do
      sum=$((sum + v))
      count=$((count + 1))
    done

    if [ $count -gt 0 ]; then
      avg=$(echo "scale=2; $sum / $count" | bc)
    else
      avg=0
    fi

    echo "Average (3rd column): $avg"
    echo "Records: $records" > csv_report.txt
    echo "Average (3rd column): $avg" >> csv_report.txt
    echo "Saved to csv_report.txt"
    ;;

  *)
    echo "Unknown type"
    exit 1
    ;;
esac

exit 0

