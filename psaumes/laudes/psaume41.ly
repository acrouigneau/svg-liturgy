\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 41"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key mib \major
    \cadenzaOn
    \stemOff sol'\breve \stemOn fa8 sol lab4
    \bar "|"
    \stemOff lab\breve \stemOn sol8 fa sol4
    \bar "||"
    \stemOff sol\breve ^\markup{+} \stemOn fa4
    \bar "|."
  }
}