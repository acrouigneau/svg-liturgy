\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 64"
  tagline = ##f
  %copyright = "D"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    \stemOff fad'\breve   mi8 fad8 \stemOn sol4
    \bar "|"
    \stemOff sol\breve  la8 sol \stemOn  fad4
    \bar "||"
    \stemOff fad\breve ^\markup{+} \stemOn mi4
    \bar "|."
  }
}