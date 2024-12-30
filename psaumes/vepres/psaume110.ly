\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 110"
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
 \exportOK fa'\breve sol\breve \stemDown la8 sib \stemUp la4 \bar "|"
 \exportOK la\breve fa\breve mi8 re4 \bar "||"
 fa\breve \flexe re4 \bar "|."
 } >>
}