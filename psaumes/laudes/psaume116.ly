\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 116"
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
 \exportOK sol'\breve fad8 mi re4
 \bar "|"
 \exportOK la'\breve sol8 mi sol4
 \bar "||"
 \exportOK sol\breve \flexe mi4
 \bar "|."
 } >>
}