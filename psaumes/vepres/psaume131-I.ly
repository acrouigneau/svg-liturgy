\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 13\breve I"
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
    \key fa \major
    \cadenzaOn
    \stemOff fa'\breve la\breve \stemOn sol4
    \bar "|"
    \stemOff sol\breve sib\breve \stemOn la4
    \bar "|"
    \stemOff la\breve re\breve \stemOn do4
    \bar "|"
    \stemOff la\breve sol\breve \stemOn fa4
    \bar "|."
  } >>
}