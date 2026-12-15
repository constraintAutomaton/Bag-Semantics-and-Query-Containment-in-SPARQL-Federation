SOURCE = main.tex references.bib acronyms.tex section/*.tex figure/*.tex Makefile llncs.cls

main.pdf: $(SOURCE) analysis-artifacts
	latexmk -pdf -shell-escape main.tex

watch: analysis-artifacts
	latexmk -pdf -pvc -shell-escape main.tex

# the tables and figures of the evaluation, built by the analysis submodule
analysis-artifacts:
	$(MAKE) -C analysis artifacts

all: main.pdf

clean:
	rm -f *.log *.bcf-SAVE-ERROR *.xmpi *.xmpdata *.abs *.aux main.pdf \
	      *.out *.text.bbl main.*.blg *.blg *.bbl *.fls *.fdb_latexmk \
	      main.log *.synctex.gz section/*.aux *.bcf *-blx.bib *.run.xml \
	      svg-inkscape/*

.PHONY: all clean watch analysis-artifacts
