\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 147"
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
 \key fa \major
 \cadenzaOn
 \exportOK sib'\breve la4 sol4
 \bar "|"
 \exportOK sol\breve fa4 la4
 \bar "|"
 \exportOK sol\breve la\breve sol4fa4
 \bar "|"
 \exportOK fa\breve mi4 sol4
 \bar "|."
 } >>
}