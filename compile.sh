#!/usr/bin/env bash
# compile.sh: Rebuild sample.tex with bibliography, ignoring errors

# Run pdflatex in nonstopmode to avoid stopping on errors
pdflatex -interaction=nonstopmode -shell-escape sample.tex || true
# Run bibtex to generate the .bbl file
bibtex sample || true
# Two more pdflatex passes to resolve references
pdflatex -interaction=nonstopmode -shell-escape sample.tex || true
pdflatex -interaction=nonstopmode -shell-escape sample.tex || true