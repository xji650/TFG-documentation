.PHONY: all thesis slides clean

all: thesis

thesis:
	cd thesis && latexmk -lualatex -bibtex -interaction=nonstopmode main.tex

slides:
	cd presentation && latexmk -lualatex -interaction=nonstopmode slides.tex

clean:
	cd thesis && latexmk -c
	cd presentation && latexmk -c
