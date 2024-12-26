\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 46"
  tagline = ##f
  %copyright = "PH"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'\breve sib\breve \stemOn sol4
    \bar "|"
    \stemOff lab\breve fa\breve \stemOn sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn fa4
    \bar "|."
  }
}