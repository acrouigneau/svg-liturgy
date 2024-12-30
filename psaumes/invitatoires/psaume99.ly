\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 99 (invitatoire)"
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
 \global
 \key sol \major
 \cadenzaOn
 \exportOK re'\breve mi sol4
 \bar "|"
 \exportOK sol\breve si la4
 \bar "|"
 \exportOK sol\breve mi sol4
 \bar "|."
 } >>
}