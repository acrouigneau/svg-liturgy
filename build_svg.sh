#!/bin/sh

# Build a svg from a lilypond file
# usage: ./build_svg OFFICE PSALM_NUMBER

# PARAMETERS
options_svg="--loglevel=ERROR -dcrop -dbackend=svg -dno-point-and-click"
office=$1
psalm=$2

# BUILD
lilypond $options_svg -o "build/psaumes/${office}/svg/${psalm}_psalmodie" "psaume_Emmanuel/${office}/${psalm}.ly"

# Get psalmody
psalmodie=$(./lilypond2text.py psaume_Emmanuel/${office}/${psalm}.ly)

# Rename svg file
cd "./build/psaumes/${office}/svg/"
mv "${psalm}_psalmodie.cropped.svg" "${psalm}_psalmodie.svg"

# Add psalmody in svg metadata
python3 -c "
import sys
psalmodie, fname = sys.argv[1], sys.argv[2]
with open(fname) as f:
    content = f.read()
metadata = '<metadata><description id=\"psalmodie\">' + psalmodie + '</description></metadata></svg>'
open(fname, 'w').write(content.replace('</svg>', metadata))
" "$psalmodie" "${psalm}_psalmodie.svg"