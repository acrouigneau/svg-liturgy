\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 39"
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
    \key do \major
    \cadenzaOn
    \stemOff la'\breve sol \stemOn la8 si la4
    \bar "|"
    \stemOff la\breve sol \stemOn fa8 mi4
    \bar "||"
    \stemOff la\breve ^\markup{+} \stemOn sol4
    \bar "|."
  } >>
}