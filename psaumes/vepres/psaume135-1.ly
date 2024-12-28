\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 135-1"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption =     \markup {\text {"(2)"}}

\score {
<<
    \new ChordNames \chords {
      \GlobalChords
     
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "" }
    }
    \relative
    { \global
    \key la \major
    \cadenzaOn
    \stemOff la'\breve \stemOn sold4  fad4
    \bar "|"
    \stemOff si\breve ^\markup{TOUS} la\breve \stemOn sold4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \stemOff la\breve \stemOn fad8 la si4
    \bar "|"
    \stemOff dod\breve ^\markup{TOUS} la\breve \stemOn si4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \stemOff sold\breve la\breve \stemOn fad8 mi re4
    \bar "|"
    \stemOff re\breve ^\markup{TOUS} fad\breve \stemOn mi4
    \bar "|."
  } >>
}