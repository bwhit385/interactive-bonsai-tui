# Interactive Terminal Bonsai Generator

An overhauled, interactive TUI wrapper for a modified `cbonsai` binary. This project generates beautiful ASCII bonsai trees and allows you to dynamically adjust their growth properties, colors, and foliage in real-time using classic Vim keybindings.

## Features

- **Interactive TUI**: Watch trees generate and adjust their parameters live.
- **Vim Keybindings**: Intuitive control scheme using `h`, `j`, `k`, `l` to modify tree shape and aesthetics.
- **Dynamic Colors**: Cycle through pre-defined color palettes (Cyberpunk, Autumn, Ocean, etc.).
- **Foliage Customization**: Cycle through different character sets for the tree's leaves.

## Installation

This project consists of a customized C binary (`cbonsai`) and a Bash wrapper script (`vhs_tui.sh`).

1. **Clone the repository**:
   ```bash
   git clone https://github.com/bwhit385/interactive-bonsai-tui.git
   cd interactive-bonsai-tui
   ```

2. **Compile and Install**:
   Use the provided `Makefile` to compile the C source code and install the binaries and scripts to your local bin path (default `/usr/local/bin`):
   ```bash
   sudo make install
   ```

   *If you want to only compile the binary without installing globally, just run `make`.*

## Usage

After installation, you can launch the interactive TUI from anywhere in your terminal:

```bash
vhstui
```

*(Alternatively, you can run `./vhs_tui.sh` directly from the project folder if the binary is compiled).*

### Vim Keybindings

The TUI is entirely controlled via Vim bindings. Press these keys to adjust the live generation:

- `h` **(Left)**: Increase chaos parameter (cycles 1-10). Makes the tree wider and more chaotic.
- `j` **(Down)**: Decrease height. Trees grow shorter.
- `k` **(Up)**: Increase height. Trees grow taller.
- `l` **(Right)**: Cycle through color palettes (e.g., Forest, Cyberpunk, Autumn).
- `c`: Cycle through leaf character combinations.
- `q`: Quit the application gracefully.

## How it Works

The project wraps the C binary `cbonsai` with a Bash script `vhs_tui.sh`. 

- **The C Binary (`bonsai.c`)**: A modified version of `cbonsai` that accepts extra parameters. Specifically, it can take custom foliage via the `-c` flag and custom color codes via the `-k` flag.
- **The Wrapper (`vhs_tui.sh`)**: Runs an infinite event loop using `read -t`. When a Vim key is pressed, it adjusts an internal variable (e.g., `HEIGHT_PARAM` or `COLOR_IDX`), recalculates physical dimensions based on your current terminal size (`tput lines`/`tput cols`), and immediately redraws the tree by invoking the binary with the newly updated flags. 
- **The Status Bar**: A UI bar is painted at the bottom line of the terminal using `tput cup`, providing a real-time summary of the active states (Current height %, chaos level, palette name, and leaf style).

## License

MIT License. See `LICENSE` for more information.
