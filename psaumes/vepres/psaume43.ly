\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 43"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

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
    \cadenzaOn
    \stemOff la'\breve do\breve \stemOn si4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn mi4
    \bar "||"
    \stemOff la\breve ^\markup{+} \stemOn sol4
    \bar "|."
  } >>
}