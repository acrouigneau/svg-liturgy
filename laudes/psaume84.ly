\version "2.20.0"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 84"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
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
    \stemOff lab1^\markup{+} \stemOn fa4
    \bar "|."
  }
}