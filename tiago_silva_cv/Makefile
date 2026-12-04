.PHONY: all clean

# Builds the three CV variants into build/ (Linux/macOS; on Windows use compile-pdf.ps1,
# which also checks that each one is 1 page and copies the PDFs to the repository root).
VARIANTS := fullstack devops security

all: $(VARIANTS:%=build/main-%.pdf)

build/main-%.pdf: main-%.tex cv-contact.tex tiago-cv.cls sections/*.tex variants/%/*.tex assets/tiago_photo.png
	latexmk -r latexmk.rc -outdir=build -auxdir=build -pdf -pdflatex="pdflatex -interaction=nonstopmode" $<

clean:
	@-rm -rf ./build 2>/dev/null
