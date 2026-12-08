
all:
	@echo "# Jeu de devinettes" > README.md
	@echo "" >> README.md
	@echo "Date et heure d'exécution de Make : $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "" >> README.md
	@echo "Nombre de lignes de guessinggame.sh : $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

.PHONY: all
