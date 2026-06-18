#!/bin/sh

# Build a midi from a lilypond file
# usage: ./build_svg OFFICE PSALM

# PARAMETERS
options_midi="--loglevel=ERROR -dbackend=midi"
office=$1
psalm=$2
partie1="partie1.ly"
partie1_contenu=$(cat "$partie1")
partie2=$(cat "partie2.ly")
particentrale=$(./lilypond2midi.py psaume_Emmanuel/${office}/${psalm}.ly)
codeLily="${partie1_contenu}\n${particentrale}\n${partie2}"

# Écrire le contenu de la variable dans le fichier temporaire
echo "$codeLily" > "lilytemp.ly"
# Compiler le fichier temporaire avec LilyPond
lilypond $options_midi -o "build/psaumes/${office}/midi/${psalm}" lilytemp.ly 
