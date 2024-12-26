\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 10"
  tagline = ##f
  %copyright = "CLH 189"
}

timeLine = {
  \global
  \key sol \major
}

Soprane = \relative {
  la'8 si
  do4 si16 la si8 la sol
  la4. la4 re,8
  fa4 fa8 sol mi sol
  la4. ( la4) \bar "||" \break
  \cadenzaOn
  fa\breve mi8 fa8 sol4 \bar "|"
  sol\breve la8 sol fa4\bar "|"
  fa\breve ^\markup{ + } mi4 \bar "|."
}


refrainWords = \lyricmode {
  \GlobalLyrics
  Tu as pris pos -- ses -- sion de ton rè -- gne, Sei -- gneur, Dieu de l’u -- ni -- vers.
}

\score {
  \new ChoirStaff <<
    \new Staff <<
      \timeLine
      \new Voice = "Soprane"  { \voiceOne  \Soprane }
      \new Lyrics \lyricsto "Soprane" { \refrainWords   }
    >>
  >>
  \layout { ragged-last = ##t }
}