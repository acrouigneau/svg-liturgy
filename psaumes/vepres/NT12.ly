\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 12"
  tagline = ##f
  %copyright = "CLH 175"
}

armure = { \key sol \minor \cadenzaOn  }

Soprane   = \relative {
  sol'8 sol8 \bar "|"
  \stemDown
  re'4 re8 re re4. re8 \bar "|"
  do do sib do re2 \bar "|"
  \stemUp la4 \stemDown sib do \stemUp la la \bar "|"
  \stemDown sib do \stemUp la2 \bar "|."
}

Refrain =
\lyricmode { Le sa- lut, la puis- sance, la gloire à no- tre Dieu... Al- lé- lu- ia, al- lé- lu- "ia !" }

\score {
  \new Staff <<
  \armure
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
}