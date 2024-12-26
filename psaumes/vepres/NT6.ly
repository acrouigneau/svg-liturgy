\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 6"
  tagline = ##f
  %copyright = "CLH 186"
}

timeLine = {
  \global
  \time 6/8
  \key do \minor
}

Soprane   = \relative {
  do''4 sol8
  sib4. lab8 sol fa
  sol4.~ sol8 sol lab
  fa4. reb8 fa lab
  sol4. \bar "|." \break
  \cadenzaOn
  lab\breve sib8[ lab] sol4 \bar "|"
  fa\breve fa8[ lab] sol4 \bar "||"
  lab\breve ^\markup{ + } fa4 \bar "|."
}

Refrain =
\lyricmode { Gloi -- re~à toi, Sei -- gneur Jé -- sus, __ pre -- mier né d’en -- tre les morts_! }

\score {
  \new ChoirStaff <<
    \new Staff <<
      \timeLine
      \new Voice = "Sop"  { \voiceOne  \Soprane }
      \new Lyrics \lyricsto "Sop" { \Refrain   }
    >>
  >>
  \layout { ragged-last = ##t }
}