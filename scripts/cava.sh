#!/bin/bash
config_file="/tmp/waybar_cava_config"
bars=10

dict=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)
dict_str=$(printf "s/%d/%s/g;" 0 ${dict[0]} 1 ${dict[1]} 2 ${dict[2]} 3 ${dict[3]} 4 ${dict[4]} 5 ${dict[5]} 6 ${dict[6]} 7 ${dict[7]})

cat > "$config_file" << EOF
[general]
bars = $bars

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF

cava -p "$config_file" | while read -r line; do
    output=""
    for ((i=0; i<${#line}; i++)); do
        char="${line:$i:1}"
        case "$char" in
            0) output+="▁" ;;
            1) output+="▂" ;;
            2) output+="▃" ;;
            3) output+="▄" ;;
            4) output+="▅" ;;
            5) output+="▆" ;;
            6) output+="▇" ;;
            7) output+="█" ;;
        esac
    done
    echo "$output"
done
