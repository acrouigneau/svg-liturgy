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
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
 }
 \relative
 { \global
 \cadenzaOn
 \exportOK la'\breve do\breve si4
 \bar "|"
 \exportOK la\breve sol\breve mi4
 \bar "||"
 \exportOK la\breve \flexe sol4
 \bar "|."
 } >>
}