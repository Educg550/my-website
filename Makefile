# Resume: compiles only when resumes/*.tex changes (make compares timestamps).
# Recipe mirrors the header comment in resumes/resume.tex.
LATEX = SOURCE_DATE_EPOCH=0 FORCE_SOURCE_DATE=1 pdflatex -halt-on-error -interaction=nonstopmode

.PHONY: resume
resume: public/resume.pdf public/resume-pt.pdf

public/%.pdf: resumes/%.tex
	cd resumes && $(LATEX) $*.tex && $(LATEX) $*.tex
	pdfinfo resumes/$*.pdf | grep -qE '^Pages: +1$$'
	@mkdir -p public
	cp resumes/$*.pdf $@
