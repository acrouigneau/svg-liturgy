\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 28"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key d \major
    \cadenzaOn
    <d' a'>\breve <e b'>1 <fis a>4
    \bar "|"
    <fis a>\breve <d fis>1 <e a>4
    \flexBar
    <d a'>\breve <b fis'>4
    \bar "|."
  }
}