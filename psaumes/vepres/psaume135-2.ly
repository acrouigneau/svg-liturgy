\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 135-2"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup {\text {"(2)"}}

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
    \key sib \major
    \cadenzaOn
    re'8^\markup{1} re re\breve fa re4 \bar "|"
    re8^\markup{TOUS} re sol4 sol la la re,2 \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaOption))
    la'8 la la\breve sib la4 \bar "|"
    la8 la sib4 sib do sib la2
    \set Score.repeatCommands = #'((volta #f)) \bar "|"
    la8 la sib\breve do sib8 do re4 \bar "|"
    re8 re do4 sib la8 sol la4 sol2 \bar "|."
  } >>
}