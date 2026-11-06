\version "2.24.3"
\include "../../include/paramGen.ily"



\header {
 %title = "Psaume 46 alternatif"
 tagline = ##f
 %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup "(4), (5)"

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
 \key es \major
 \cadenzaOn
 \repeat volta 2{
 \exportOK bes'\breve c bes4
 \bar "|"
 \exportOK es,\breve bes' as8 g4
 }
 \exportOK c,\breve d\breve es4
 \bar "|"
 \set Score.repeatCommands = #(list(list 'volta voltaOption))
 \exportOK es\breve f g4
 \bar "|"
 \exportOK as\breve g8 f4
 \set Score.repeatCommands = #'((volta #f))
 \bar "|"
 \exportOK bes\breve as g4
 \bar "|."
 } >>
}