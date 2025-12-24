.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "## Project Description" >> README.md
	@echo "A bash shell script that plays a guessing game where the user must guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## How to Play" >> README.md
	@echo "Run the script using:" >> README.md
	@echo "\`\`\`bash" >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo "\`\`\`" >> README.md
	@echo "" >> README.md
	@echo "## Build Information" >> README.md
	@echo "**Generated:** $(shell date)" >> README.md
	@echo "" >> README.md
	@echo "**Lines of Code:** $(shell wc -l < guessinggame.sh) lines" >> README.md

clean:
	rm -f README.md
