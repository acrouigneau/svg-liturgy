\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 142"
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
 \key sol \major
 \cadenzaOn
 \exportOK si'\breve do\breve si8 la si4
 \bar "|"
 \exportOK si\breve la si8 mi,4
 \bar "||"
 \exportOK si'\breve \flexe la4
 \bar "|."
 } >>
}