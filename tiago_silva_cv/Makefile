.PHONY: all main.pdf clean clean-all

all: main.pdf

main.pdf: main.tex tiago-cv.cls sections/*.tex assets/tiago_photo.png
	latexmk -r latexmk.rc -outdir=build -auxdir=build -pdf -pdflatex="pdflatex -interaction=nonstopmode" -use-make main.tex
	@-mv ./build/main.pdf ./ 2>/dev/null

clean:
	latexmk -r latexmk.rc -outdir=build -auxdir=build -C

clean-all: clean
	@-rm -rf ./build 2>/dev/null
