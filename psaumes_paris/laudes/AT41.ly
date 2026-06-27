\include "../../include/paramGen.ily"
\language "italiano"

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
    \key fa \major
    \cadenzaOn
    \exportOK la'\breve
\bar "|" do\breve
\bar "|" la4
    \bar "|"
    \exportOK la\breve
\bar "|" sol\breve
\bar "|" fa4
    \bar "|."
  }
  \addlyrics{
      \override LyricText.self-alignment-X = #LEFT
      "Toutes les" "œuvres du Sei-" "gneur"
      "bénis-" "sez le Sei-" "gneur"
    }
}