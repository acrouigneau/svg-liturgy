\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
 %title = "Psaume 46 alternatif"
 tagline = ##f
 %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup \text {(4), (5)}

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
 \key mib \major
 \cadenzaOn
 \repeat volta 2{
 \exportOK sib'\breve do sib4
 \bar "|"
 \exportOK mib,\breve sib' lab8 sol4
 }
 \exportOK do,\breve re\breve mib4
 \bar "|"
 \set Score.repeatCommands = #(list(list 'volta voltaOption))
 \exportOK mib\breve fa sol4
 \bar "|"
 \exportOK lab\breve sol8 fa4
 \set Score.repeatCommands = #'((volta #f))
 \bar "|"
 \exportOK sib\breve lab sol4
 \bar "|."
 } >>
}