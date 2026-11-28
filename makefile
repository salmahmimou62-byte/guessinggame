.PHONY: all FORCE

all: README.md

FORCE:

README.md: FORCE guessinggame.sh makefile
  @echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Description" >> README.md
	@echo "A Bash game where the user guesses the number of files." >> README.md
	@echo "" >> README.md
	@echo "## Build Date" >> README.md
	@date >> README.md
	@echo "" >> README.md
	@echo "## Lines of Code" >> README.md
	@wc -l < guessinggame.sh >> README.md
