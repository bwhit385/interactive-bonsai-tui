#!/bin/bash

# ======================================================================
# DEFAULT HYPERPARAMETERS
# ======================================================================
HEIGHT_PARAM=90      # 1 to 100
CHAOS_PARAM=4        # 1 to 10
REFRESH_RATE=120     # Seconds before auto-refresh

# Arrays for cycling
LEAF_STYLES=(
    "&,*,%,#:@"
    "~,*,+,."
    "v,w,V,W"
    "♦,♣,♠,♥"
    "★,☆,✦,✧"
)

COLOR_PALETTES=(
    "2,3,10,11"  # Forest
    "5,6,13,14"  # Cyberpunk
    "1,3,9,11"   # Autumn
    "4,5,12,13"  # Ocean
    "7,8,15,8"   # Winter
    "2,4,10,12"  # Peacock
)

PALETTE_NAMES=(
    "Forest"
    "Cyberpunk"
    "Autumn"
    "Ocean"
    "Winter"
    "Peacock"
)

# Current indices
LEAF_IDX=0
COLOR_IDX=0
# ======================================================================

CBONSAI_BIN="cbonsai"

# If not installed globally, fallback to local directory
if ! command -v "$CBONSAI_BIN" &> /dev/null; then
    if [ -x "./cbonsai" ]; then
        CBONSAI_BIN="./cbonsai"
    fi
fi

draw_ui() {
    clear
    LINES=$(tput lines)
    COLS=$(tput cols)
    
    # Scale life
    LIFE=$(( (LINES * HEIGHT_PARAM) / 50 ))
    if [ "$LIFE" -gt 200 ]; then LIFE=200; fi
    if [ "$LIFE" -lt 1 ]; then LIFE=1; fi

    MULTIPLIER=$(( CHAOS_PARAM * 2 ))
    
    CURRENT_LEAVES="${LEAF_STYLES[$LEAF_IDX]}"
    CURRENT_COLORS="${COLOR_PALETTES[$COLOR_IDX]}"
    CURRENT_PALETTE_NAME="${PALETTE_NAMES[$COLOR_IDX]}"
    
    # Run binary
    $CBONSAI_BIN -p -L "$LIFE" -M "$MULTIPLIER" -c "$CURRENT_LEAVES" -k "$CURRENT_COLORS"
    
    # Draw interactive status bar at the bottom
    tput cup $((LINES - 1)) 0
    # Clean UI showing Vim bindings and exact visual state
    echo -ne "\033[7m [h] Chaos: ${CHAOS_PARAM}/10 | [j/k] Height: ${HEIGHT_PARAM}% | [l] Color: ${CURRENT_PALETTE_NAME} | [c] Leaves: ${CURRENT_LEAVES} | [q] Quit \033[0m"
}

# Hide cursor and handle exit cleanly
tput civis
trap "tput cnorm; clear; exit" SIGINT

# Main Event Loop
while true; do
    draw_ui
    
    # Wait for input (silent, 1 char)
    read -t "$REFRESH_RATE" -n 1 -s key
    
    case "$key" in
        h) CHAOS_PARAM=$((CHAOS_PARAM + 1)); [ $CHAOS_PARAM -gt 10 ] && CHAOS_PARAM=1 ;;
        j) HEIGHT_PARAM=$((HEIGHT_PARAM - 5)); [ $HEIGHT_PARAM -lt 5 ] && HEIGHT_PARAM=5 ;;
        k) HEIGHT_PARAM=$((HEIGHT_PARAM + 5)); [ $HEIGHT_PARAM -gt 100 ] && HEIGHT_PARAM=100 ;;
        l) COLOR_IDX=$(( (COLOR_IDX + 1) % ${#COLOR_PALETTES[@]} )) ;;
        c) LEAF_IDX=$(( (LEAF_IDX + 1) % ${#LEAF_STYLES[@]} )) ;;
        q) tput cnorm; clear; exit 0 ;;
    esac
done
