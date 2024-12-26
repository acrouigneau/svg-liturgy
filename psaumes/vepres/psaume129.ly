\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Psaume 129"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption = \markup \text { v. 5 }

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    \cadenzaOn
    mi'\breve fad8 sol fad4 \bar "|"
    fad\breve mi8 re mi4 \bar "|."
  }
}