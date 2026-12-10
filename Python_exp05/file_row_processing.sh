#!/usr/bin/env bash
set -euo pipefail

input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

: > "$output_file"

count=0
while IFS= read -r line_no || [ -n "$line_no" ]; do
    case "$line_no" in
        ''|'#'*) continue ;;
    esac
    if ! [[ "$line_no" =~ ^[0-9]+$ ]]; then
        echo "无效的行号: $line_no" >&2
        exit 1
    fi
    sed -n "${line_no}p" "$input_text" | tee -a "$output_file"
    count=$((count + 1))
done < "$rows_file"

echo "处理行数: $count"
