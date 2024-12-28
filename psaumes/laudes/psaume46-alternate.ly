\version "2.24.3"
\include "../paramGen.ily"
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
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "" }
    }
    \relative
    { \global
    \key mib \major
    \cadenzaOn
    \repeat volta 2{
    \stemOff sib'\breve do \stemOn sib4
    \bar "|"
    \stemOff mib,\breve sib' \stemOn lab8 sol4
    }
    \stemOff do,\breve re\breve \stemOn mib4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    \stemOff mib\breve fa \stemOn sol4
    \bar "|"
    \stemOff lab\breve \stemOn sol8 fa4
    \set Score.repeatCommands = #'((volta #f))
    \bar "|"
    \stemOff sib\breve lab \stemOn sol4
    \bar "|."
  } >>
}