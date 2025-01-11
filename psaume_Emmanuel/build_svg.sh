#!/bin/sh

# Build a svg from a lilypond file
# usage: ./build_svg OFFICE PSALM_NUMBER

# PARAMETERS
options_svg="--loglevel=ERROR -dcrop -dbackend=svg -dno-point-and-click"
office=$1
psalm=$2

# BUILD
lilypond $options_svg -o "build/${office}/svg/${psalm}_psalmodie" "${office}/${psalm}.ly"

# Get psalmody
psalmodie=$(./lilypond2text.py ${office}/${psalm}.ly)

# Rename svg file
cd "./build/${office}/svg/"
mv "${psalm}_psalmodie.cropped.svg" "${psalm}_psalmodie.svg"

# Add psalmody in svg metadata
metadata=$(printf "<metadata>\n<description id='psalmodie'>${psalmodie}</description>\n</metadata>\n</svg>")
#sed -i '$ d' "${psalm}_psalmodie.svg"
#echo $metadata >> "${psalm}_psalmodie.svg"
#echo $metadata
sed -i '' 's|</svg>|'"$metadata"'|g' "${psalm}_psalmodie.svg"
#echo "suppression 6 derniers caractères"
#echo $metadata >> "${psalm}_psalmodie.svg"
#echo "ajout des metadonnes"