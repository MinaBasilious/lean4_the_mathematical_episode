# Build the slides:  make
# Remove build files: make clean
SLIDES = slides/lean4_intro_slides

all: $(SLIDES).pdf

$(SLIDES).pdf: $(SLIDES).tex
	cd slides && xelatex -interaction=nonstopmode lean4_intro_slides.tex
	cd slides && xelatex -interaction=nonstopmode lean4_intro_slides.tex

demo:
	lean demo/Demo.lean

clean:
	cd slides && rm -f *.aux *.log *.nav *.out *.snm *.toc *.vrb

.PHONY: all demo clean
