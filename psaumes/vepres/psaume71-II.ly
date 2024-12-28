\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 71-II"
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
    \key sol \major
    \cadenzaOn
    re'\breve mi4 \bar "|"
    sol\breve fad8 sol4\bar "||"
    re\breve \flexe si4 \bar "|."
  } >>
}