\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 9"
  tagline = ##f
  %copyright = "CLH 183"
}

timeLine = {
  \global
  \key sol \major
  \partial 4*2
}

Soprane   = \relative {
  si'4 la8 si
  do4 si8 la
  si4. mi,8
  la4 la8 si
  sol2
  fad4 fad8 sol
  mi4 re
  mi1 \bar "|." \break
  \cadenzaOn
  \stemOff mi\breve fad8 sol4
  \bar "|"
  \stemOff la\breve si8[ do8] si4
  \bar "|"
  \stemOff do\breve re8[ do8] si4
  \bar "|"
  \stemOff la\breve si8[ do8] si4
  \bar "|."
}

Refrain =
\lyricmode {
  Gloi -- re~à l’A -- gneau im -- mo -- lé por -- tant nos pé -- chés.
  Gloi -- re~à l’A -- gneau de Dieu.
}

\score {
  \new ChoirStaff <<
    \new Staff <<
      \timeLine
      \new Voice = "Sop"  { \voiceOne  \Soprane }
      \new Lyrics \lyricsto "Sop" { \Refrain   }
    >>
  >>
  \layout { ragged-last = ##t}
}