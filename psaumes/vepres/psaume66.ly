\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 66"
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
 \exportOK re'\breve sol si4
 \bar "|"
 \exportOK si\breve la sol4
 \bar "|"
 \exportOK sol\breve fad mi4
 \bar "|"
 \exportOK mi\breve sol la4
 \bar "|."
 } >>
}