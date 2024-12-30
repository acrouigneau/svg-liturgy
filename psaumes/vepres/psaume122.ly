\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 122"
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
 \key sib \major
 \cadenzaOn
 \exportOK sib'\breve do\breve sib4
 \bar "|"
 \exportOK sib\breve la\breve sol4
 \bar "||"
 \exportOK sib\breve \flexe sol4
 \bar "|."
 } >>
}