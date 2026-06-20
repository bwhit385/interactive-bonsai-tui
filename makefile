# Compiler and flags
CC = gcc
CFLAGS = -lncurses -lpanel

# Files and directories
TARGET = cbonsai
SRC = bonsai.c
SCRIPT = vhs_tree.sh
TUI_SCRIPT = vhs_tui.sh
INSTALL_DIR = /usr/local/bin

# Default target: compile the program
all: $(TARGET)

# Rule to build the executable
$(TARGET): $(SRC)
	$(CC) $(SRC) -o $(TARGET) $(CFLAGS)

# Rule to install the executable and scripts to the system path
install: $(TARGET)
	chmod +x $(SCRIPT) $(TUI_SCRIPT)
	cp $(TARGET) $(INSTALL_DIR)/$(TARGET)
	cp $(SCRIPT) $(INSTALL_DIR)/vhstree
	cp $(TUI_SCRIPT) $(INSTALL_DIR)/vhstui
	@echo "Installation complete! You can now run 'vhstree' or the interactive 'vhstui' from anywhere."

# Rule to clean up compiled files
clean:
	rm -f $(TARGET)
