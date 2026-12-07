.PHONY: FORCE

README.md: FORCE

README.md:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Last updated: $$(date)" >> README.md
	@echo "" >> README.md
	@echo "Number of lines: $$(wc -l < guessinggame.sh)" >> README.md