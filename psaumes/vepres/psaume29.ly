\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 29"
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
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
 }
 \relative
 { \global
 \key sol \minor
 \cadenzaOn
 \exportOK sol'\breve sib\breve la4
 \bar "|"
 \exportOK do\breve sib\breve sol4 \bar "||"
 sol\breve \flexe fa4 \bar "|."
 } >>
}