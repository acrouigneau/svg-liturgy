#!/usr/bin/python3
# -*- coding:utf-8 -*-

# Do some black magic to convert a psalmody from lilypond to raw text
# usage: ./lilypond2text.py psalmody.ly

import sys
import os
import re

#critère de sélection des notes de lilypond: lettres, apostrophe, virgule et chiffre dans un même mot.
patternNote = re.compile(r"^([a-z]+)([',]*)(\d?)")

record = False
psalmodie = []
octave = 3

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

#####ajout des fichiers \include appelés par le fichier lilypond
def replace_include_with_content(rawLilypond):
    # Si rawLilypond est une liste, la convertir en une seule chaîne de caractères
    if isinstance(rawLilypond, list):
        rawLilypond = ''.join(rawLilypond)

    # Trouver tous les motifs \include "nomduFichier"
    includes = re.findall(r'\\include\s+"([^"]+)"', rawLilypond)

    # Remplacer chaque \include par le contenu du fichier correspondant
    for include in includes:
        # Construire le chemin du fichier en ajoutant deux sous-répertoires
        #include_path = os.path.join('psaumes', include.replace('../', ''))
        include_path = include.replace('../../', '../')
        absolute_path = os.path.abspath(include_path)
        
        #remplacement de l'include par le fichier appelé
        try:
            with open(include_path, 'r', encoding='utf-8') as include_file:
                include_content = include_file.read()
            rawLilypond = rawLilypond.replace(f'\\include "{include}"', include_content)
        except FileNotFoundError:
            print(f"Fichier non trouvé: {include_path}")
            
    return rawLilypond
#####fin de l'ajout

#recherche de toutes les lignes commençant par \exportOK
#conception du pattern de recherche
pattern = re.compile(r'^\s*\\exportOK.*', re.MULTILINE)
#lancement de la recherche sur le fichier auquel on a remplacé les \include
matches = pattern.findall(replace_include_with_content(rawLilypond))

#isole et traite chaque ligne trouvée
for line in matches:
    # Supression de la commande \flexe
    line = line.replace(r'\flexe', '')
    # Supression de la commande \breathe
    line = line.replace(r'\breathe', '')
    # Supression de la commande \groupOn
    line = line.replace(r'\groupOn', '')
    line = line.replace(r'\groupOff', '')
    # Remove markup
    line = re.sub(r'\\markup\{.*?\}', '', line)
    # Remove fermata
    line = line.replace(r'\fermata', '')
    # suppression des crochets qui lient les croches
    line = line.replace(r'[', '')
    line = line.replace(r']', '')
    # remplacement de \breve par 4
    line = line.replace(r'\breve', '4')
    
    
    #découpage de la ligne en "mots"
    lineElements = line.strip().split(" ")
    
    lineOfNotes = [] #initialisation de la variable
    dureePrecedente = "0" #si une note n'a pas de durée, on lui donnera la durée de la note précédente
    for index, chaine in enumerate(lineElements): #isole les notes de toute la ligne
        noteEntiere = patternNote.match(chaine)
        #format de noteEntiere: note / ', / durée
        
        if noteEntiere: #si c'est le format d'une note
                   # Assert: relative notation used in the lilypond file
                    # But octave have to be explicit in raw text
            note = noteEntiere.group(1)
            octave = noteEntiere.group(2)
            duration = noteEntiere.group(3)
            #print("durée avant traitement: ", duration)
            #duration = "-" if noteEntiere.group(3) == "4" and index != len(lineElements) - 1 else ""
            
            #travail sur les durées : elles ne sont pas indiquées.
            #Pour les noires et croches on met un tiret pour signifier que c'est plus court
            if duration == "0":
                duration = "4"
            elif duration == "1":
                duration = "4"
            elif duration == "2":
                duration = "4"
            elif duration == "4":
                duration = "4"
            elif duration == "8":
                duration = "8"
            else:
                duration = dureePrecedente        
                        
            dureePrecedente = duration #permettra à la prochaine note de recevoir une durée si elle n'en avait pas
            
            if index == len(lineElements)-1: duration = "4" 
            
            lineOfNotes.append("{}{}{}".format(note, octave, duration))
        
    if lineOfNotes:
        # on concatène les notes de la ligne
        psalmodie.append(" ".join(lineOfNotes))

#on joint toutes les lignes en séparant d'un soupir 
#print ("psalmodie:", psalmodie )
print(" s4 ".join(psalmodie))