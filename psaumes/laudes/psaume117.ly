\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 117"
  tagline = ##f
  %copyright = "I36"
}

voltaOption = \markup {}
\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn sol8 si la4
    \bar "|"
    \stemOff la\breve \stemOn sol8 fad sol4
    \bar "||"
    \stemOff si\breve ^\markup {+} \stemOn la4
    \bar "|."
  }
}