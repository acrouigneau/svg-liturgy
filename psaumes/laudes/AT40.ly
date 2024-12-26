\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

stemOff = \hide Staff.Stem
stemOn  = \undo \stemOff

\header {
  %title = "Cantique de l'Ancien Testament 40"
  tagline = ##f
  %copyright = "CLH16\breve (IEV238)"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \key sol \major
    si'8^\markup{soliste} si4 do8 do4. do8
    si8 si la sol la4. mi8^\markup{tous}
    sol8 sol16 sol sol8 la la2
    fad8 fad mi re mi2
    \bar "|."
  }
}
