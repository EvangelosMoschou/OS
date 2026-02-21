#======================================================================
# GARIDOMAKARONADA_OS MAKEFILE
#======================================================================
# Usage:
#   make read           - Build colored PDF for reading (LuaLaTeX)
#   make print          - Build B&W PDF for printing (LuaLaTeX)
#   make all            - Build all versions
#   make clean          - Remove all build artifacts
#======================================================================

FILE = Garidomakaronada_OS
LUALATEX = lualatex
FLAGS = -interaction=nonstopmode -shell-escape
BUILD_DIR = build

.PHONY: all read print clean

all: read print

#----------------------------------------------------------------------
#   READ MODE (LuaLaTeX - Color)
#----------------------------------------------------------------------
read: $(FILE).tex
	@echo "╔═══════════════════════════════════════════════════════════════╗"
	@echo "║  Building READ mode (Color)                                   ║"
	@echo "╚═══════════════════════════════════════════════════════════════╝"
	mkdir -p $(BUILD_DIR)
	$(LUALATEX) $(FLAGS) -output-directory=$(BUILD_DIR) -jobname=$(FILE)_Read $(FILE).tex
	$(LUALATEX) $(FLAGS) -output-directory=$(BUILD_DIR) -jobname=$(FILE)_Read $(FILE).tex
	@echo "Moving PDF to current directory..."
	mv $(BUILD_DIR)/$(FILE)_Read.pdf .
	@echo "✓ Output: $(FILE)_Read.pdf"
	@echo ""

#----------------------------------------------------------------------
#   PRINT MODE (LuaLaTeX - B&W)
#----------------------------------------------------------------------
print: $(FILE).tex
	@echo "╔═══════════════════════════════════════════════════════════════╗"
	@echo "║  Building PRINT mode (B&W)                                    ║"
	@echo "╚═══════════════════════════════════════════════════════════════╝"
	mkdir -p $(BUILD_DIR)
	$(LUALATEX) $(FLAGS) -output-directory=$(BUILD_DIR) -jobname=$(FILE)_Print "\def\printmodeflag{}\input{$(FILE).tex}"
	$(LUALATEX) $(FLAGS) -output-directory=$(BUILD_DIR) -jobname=$(FILE)_Print "\def\printmodeflag{}\input{$(FILE).tex}"
	@echo "Moving PDF to current directory..."
	mv $(BUILD_DIR)/$(FILE)_Print.pdf .
	@echo "✓ Output: $(FILE)_Print.pdf"
	@echo ""

#----------------------------------------------------------------------
#   CLEAN
#----------------------------------------------------------------------
clean:
	@echo "Cleaning up all build artifacts..."
	rm -rf $(BUILD_DIR)
	rm -f *.aux *.log *.out *.toc *.pdf *.synctex.gz *.fls *.fdb_latexmk 2>/dev/null || true
	@echo "✓ Clean complete"
