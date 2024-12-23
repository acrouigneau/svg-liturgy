\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 5"
  %tagline = ##f
  copyright = "CLH 173"
}

armure = { \key do \minor  \time 3/4}

Soprane   = \relative {
  do'8 re \bar "|"
  mib4. ( mib8) mib fa8 \bar "|"
  fa4. ( fa8) fa sol \bar "|"
  lab4. ( lab8) sol fa \bar "|"
  sol4. ( sol8) sol sib \bar "|"
  \stemDown
  do4. do4 do8 \bar "|"
  do4. ( si4.) do2. \bar "||"
  % Ton de la psalmodie
  sol\breve fa8 sol lab4 \bar "|"
  lab\breve sol8 fa sol4 \bar"||"
  sol\breve ^\markup{ + } fa4 \bar "|."
}

Refrain =
\lyricmode { Jé- sus Christ est Sei- gneur, à la gloi- re du Père à la gloi- re du Pè- re }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure \cadenzaOn
  \new Voice = "Soprano"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Soprano" { \Refrain   }
  >>
  >>
}