\include "../../include/paramGen.ily"

\header {
  %title = "Cantique de l'Ancien Testament 41"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key f \major
    \cadenzaOn
    \exportOK a'\breve
\bar "|" c\breve
\bar "|" a4
    \bar "|"
    \exportOK a\breve
\bar "|" g\breve
\bar "|" f4
    \bar "|."
  }
  \addlyrics{
      \override LyricText.self-alignment-X = #LEFT
      "Toutes les" "œuvres du Sei-" "gneur"
      "bénis-" "sez le Sei-" "gneur"
    }
}