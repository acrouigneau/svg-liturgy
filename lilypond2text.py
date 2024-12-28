#!/usr/bin/python3
# -*- coding:utf-8 -*-

# Do some black magic to convert a psalmody from lilypond to raw text
# usage: ./lilypond2text.py psalmody.ly

import sys
import os
import re

pnote = re.compile(r"^([a-z]+)([',]*)(\d?)")
pflex = re.compile(r"\^\\markup\{\s?\+\s?\}")
pmarkup = re.compile(r"\^\\markup\{\s?\w+\s?\}")

record = False
psalmodie = []
octave = 3
lastNote = "fa"

englishNotes = {
    "do": "C",
    "dod": "C#",
    "re": "D",
    "mi": "E",
    "mib": "Eb",
    "fa": "F",
    "fad": "F#",
    "sol": "G",
    "sold": "G#",
    "la": "A",
    "lab": "Ab",
    "si": "B",
    "sib": "Bb",
}

noteValues = {
    "do": 1,
    "dod": 2,
    "re": 3,
    "mib": 4,
    "mi": 5,
    "fa": 6,
    "fad": 7,
    "sol": 8,
    "sold": 9,
    "lab": 9,
    "la": 10,
    "sib": 11,
    "si": 12,
}

octaveValues = {
    "'": 1,
    ",": -1,
}

# Open and read the lilypond file without any precautions
with open(sys.argv[1], 'r') as f:
    rawLilypond = f.readlines()

#####ajout de la partie d'inclusion du ton de psaume

def replace_include_with_content(rawLilypond):
    # Si rawLilypond est une liste, la convertir en une seule chaîne de caractères
    if isinstance(rawLilypond, list):
        rawLilypond = ''.join(rawLilypond)

    # Trouver tous les motifs \include "nomduFichier"
    includes = re.findall(r'\\include\s+"([^"]+)"', rawLilypond)

    # Remplacer chaque \include par le contenu du fichier correspondant
    for include in includes:
        # Construire le chemin du fichier en ajoutant deux sous-répertoires

        include_path = os.path.join('psaumes', include.replace('../', ''))
        absolute_path = os.path.abspath(include_path)
        try:
            with open(include_path, 'r', encoding='utf-8') as include_file:
                include_content = include_file.read()
            rawLilypond = rawLilypond.replace(f'\\include "{include}"', include_content)
        except FileNotFoundError:
            print(f"Fichier non trouvé: {include_path}")
    return rawLilypond
#####fin de l'ajout

#recherche de toutes les lignes commençant par \stemOff
pattern = re.compile(r'^\s*\\stemOff.*', re.MULTILINE)

matches = pattern.findall(replace_include_with_content(rawLilypond))

#isole et traite chaque ligne trouvée
for line in matches:
    # Remove flex
    line = line.replace(r'\flexe', '')
    # Remove markup
    line = re.sub(r'\\markup\{.*?\}', '', line)
    # Remove fermata
    line = line.replace(r'\fermata', '')
    # suppression des crochets
    line = line.replace(r'[', '')
    line = line.replace(r']', '')
    
    
    #découpage de la ligne en "mots"
    lineElements = line.strip().split(" ")
    
    lineOfNotes = []

    for idx, n in enumerate(lineElements):
        m = pnote.match(n)

        if m:
                    # Use english notation
            note = englishNotes[m.group(1)]
                    # Assert: relative notation used in the lilypond file
                    # But octave have to be explicit in raw text
            octave += int((noteValues[lastNote] - noteValues[m.group(1)])/6) + octaveValues.get(m.group(2), 0)
                    # All notes have the same duration but black notes
                    # The duraction of the last note should not be altered
            duration = "-" if m.group(3) == "4" and idx != len(lineElements) - 1 else ""

            lineOfNotes.append("{}{}{}".format(note, octave, duration))

            lastNote = m.group(1)
        
        if lineOfNotes:
                # Concatenate notes from this line
            psalmodie.append(" ".join(lineOfNotes))

# Measures are separated with a "/"
print(" ".join(psalmodie))