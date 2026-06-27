\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 10"
  %copyright = "CLH 189"
}

timeLine = {
  \global
  \key sol \major
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  s4 do4./sol sol/re la:4 la fa do/sol re:4 re4
  re\breve s4 do sol\breve s4 re re\breve do4
}

Soprane = \relative {
  la'8 si
  do4 si16 la si8 la sol
  la4. la4 \breathe re,8
  fa4 fa8 sol mi sol
  la4. ( la4) \bar "||" \break
  \cadenzaOn
  \exportOK fad\breve mi8[ fad8] sol4
  \bar "|"
  \exportOK sol\breve la8[ sol8] fad4
  \flexBar
  fad\breve mi4
  \bar "|."
}


refrainWords = \lyricmode {
  \GlobalLyrics
  Tu as pris pos -- ses -- sion de ton rè -- gne, Sei -- gneur, Dieu de l’u -- ni -- vers.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Soprane" \Soprane
      \new Lyrics \lyricsto "Soprane" { \refrainWords }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}