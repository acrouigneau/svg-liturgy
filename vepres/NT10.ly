\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 10"
  tagline = ##f
  %copyright = "CLH 189"
}

armure = { \key sol \major \cadenzaOn}

Soprane = \relative {
  la'8 si \bar "|"
  do4 si16 la si8 la sol \bar "|"
  la4. la4 re,8 \bar "|"
  fa4 fa8 sol mi sol \bar "|"
  la4. ( la4) \bar "||"
  fa\breve mi8 fa8 sol4 \bar "|"
  sol\breve la8 sol fa4\bar "|"
  fa\breve ^\markup{ + } mi4 \bar "|."
}


Refrain =
\lyricmode { Tu as pris pos- ses- sion de ton rè- gne, Sei- gneur, Dieu de l'u- ni- vers. }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure
  \new Voice = "Soprane"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Soprane" { \Refrain   }
  >>
  >>
}