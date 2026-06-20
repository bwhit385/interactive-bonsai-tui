#!/bin/bash

# ======================================================================
# HYPERPARAMETERS
# ======================================================================
HEIGHT_PARAM=90      # 1 to 100: How close to the top it grows
CHAOS_PARAM=4        # 1 to 10: Trunk branching frequency
REFRESH_RATE=120     # Seconds between auto-generation
LEAVES="&,*,%,#,@"   # Dense, glitchy text characters for VHS aesthetic
# ======================================================================

# Updated to use the globally installed binary
CBONSAI_BIN="cbonsai"

draw_tree() {
    clear
    
    LINES=$(tput lines)
    
    # Scale life to terminal height
    LIFE=$(( (LINES * HEIGHT_PARAM) / 50 ))
    if [ "$LIFE" -gt 200 ]; then LIFE=200; fi
    if [ "$LIFE" -lt 1 ]; then LIFE=1; fi

    MULTIPLIER=$(( CHAOS_PARAM * 2 ))
    
    # Run our custom VHS binary
    $CBONSAI_BIN -p -L "$LIFE" -M "$MULTIPLIER" -c "$LEAVES"
}

trap draw_tree SIGWINCH
tput civis
trap "tput cnorm; exit" SIGINT

while true; do
    draw_tree
    # Wait for REFRESH_RATE seconds. Press ANY KEY to instantly regenerate.
    read -t "$REFRESH_RATE" -n 1 -s
done
