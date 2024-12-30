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
  \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
 }
 \relative
 { \global
 \key fa \major
 \cadenzaOn
 \exportOK fa'\breve la\breve sol4
 \bar "|"
 \exportOK sol\breve sib\breve la4
 \bar "|"
 \exportOK la\breve re\breve do4
 \bar "|"
 \exportOK la\breve sol\breve fa4
 \bar "|."
 } >>
}