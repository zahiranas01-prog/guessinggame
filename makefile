README.md: guessinggame.sh makefile
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Generated on: $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "" >> README.md
	@echo "Lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

.PHONY: all
all: README.md
