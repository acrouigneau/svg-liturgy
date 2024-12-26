\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 84"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key fa \minor
    \cadenzaOn
    \stemOff lab'\breve \stemOn si8 lab sol4
    \bar "|"
    \stemOff fa\breve \stemOn fa8 lab sol4
    \bar "||"
    \stemOff lab\breve ^\markup{+} \stemOn fa4
    \bar "|."
  }
}