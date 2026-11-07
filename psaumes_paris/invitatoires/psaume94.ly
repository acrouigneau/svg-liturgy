\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 94"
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
    \exportOK d'\breve^\markup { 1 } fis1 a4
    \bar "|"
    \exportOK a\breve^\markup { 2 } b1 a4
    \bar "|"
    \exportOK a4^\markup { 3 } fis\breve gis1 fis4
    \bar "|"
    \exportOK fis4^\markup { 4 } e\breve fis1 d4
    \bar "|"
    \exportOK b4^\markup { (5) } d\breve e1 d4
    \bar "|"
    \exportOK d4^\markup { (6) } g\breve e1 d4
    \bar "|."
  }
}