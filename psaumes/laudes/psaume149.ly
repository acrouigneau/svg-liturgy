\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 149"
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
 \exportOK la'\breve ^\markup{1} sol\breve fa4
 \bar "|"
 \exportOK do'\breve ^\markup{2} sib\breve la4
 \bar "|"
 \exportOK re\breve ^\markup{(3)} do\breve sib4
 \bar "|"
 \exportOK do\breve ^\markup{(4)} sib\breve la4
 \bar "|"
 \exportOK re,\breve ^\markup{5} mi\breve fa4
 \bar "|"
 \exportOK do'\breve ^\markup{6} sib\breve la4
 \bar "|."
 } >>
}