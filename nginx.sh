CONF_DIR="/etc/nginx/conf.d"
OUTPUT_FILE="domain_locations.txt"

> "$OUTPUT_FILE"


for config_file in "$CONF_DIR"/*.conf; do
    if [ -f "$config_file" ] && [ -r "$config_file" ]; then
        
        # Извлекаем server_name
        server_name=$(grep -oP 'server_name\s+\K[^; ]+' "$config_file" | head -1 | sed 's/^www\.//')
        
        # Извлекаем все location блоки
        locations=$(grep "location" "$config_file" | sed 's/{.*//; s/^[[:space:]]*//; s/location[[:space:]]*//')
        
        # Записываем результат
        if [ -n "$server_name" ] && [ -n "$locations" ]; then
            while read -r location; do
                echo "$server_name  $location" >> "$OUTPUT_FILE"
            done <<< "$locations"
            echo "" >> "$OUTPUT_FILE"
        fi
    fi
done

echo "Результат в $OUTPUT_FILE"
