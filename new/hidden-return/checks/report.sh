#!/bin/sh
set -eu
export SOURCE_DATE_EPOCH=1798588800
python3 checks/print.py "$1"
pandoc --from=markdown+tex_math_dollars --standalone -V documentclass=article \
   -V 'geometry:margin=24mm' -V fontsize=11pt -V papersize=a4 \
   -V 'mainfont:Latin Modern Roman' -V 'sansfont:Latin Modern Sans' \
   -V 'colorlinks=true' -V 'urlcolor:teal' -V 'linkcolor:teal' \
   -V 'header-includes:\usepackage{needspace}\usepackage{microtype}\setlength{\emergencystretch}{4em}\usepackage{float}\floatplacement{figure}{H}' \
   --pdf-engine=xelatex "$1/print.md" -o Report-01.pdf
