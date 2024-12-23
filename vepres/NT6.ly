\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 6"
  tagline = ##f
  %copyright = "CLH 186"
}

armure = { \key do \minor }

Soprane   = \relative {
  do''4 sol8 \bar "|"
  sib4. lab8 sol fa \bar "|"
  sol4. ( sol8) sol lab \bar "|"
  fa4. reb8 fa lab \bar "|"
  sol4. \bar "||"
  lab\breve sib8 lab sol4 \bar "|"
  fa\breve fa8 lab sol4 \bar "||"
  lab\breve ^\markup{ + } fa4 \bar "|."
}

Refrain =
\lyricmode { Gloire à toi, Sei- gneur Jé- sus, pre- mier né d'en- tre les "morts !" }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure \cadenzaOn
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  >>
}