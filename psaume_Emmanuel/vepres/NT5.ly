\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 5"
  tagline = ##f
  %copyright = "CLH 173"
}

timeLine = {
  \global
  \key do \minor
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  s4 do2.:m sib4.:4 sib fa2.:m do:m lab4. fa:m/lab fa:m sol:7 do2.:m
  do\breve:m s4 fa:m fa\breve:m s4 do:m do\breve:m fa4:m
}

sopMusic = \relative {
  do'8 re
  mib4.~mib8 mib fa8
  fa4.~fa8 fa sol
  lab4.~lab8 sol fa
  sol4.~ sol8 \breathe sol sib
  do4. do4 do8
  do4. ( si4.) do2. \bar "|." \break

  % Ton de la psalmodie
  \cadenzaOn
  sol\breve fa8[ sol] lab4 \bar "|"
  lab\breve sol8[ fa] sol4 \bar"||"
  sol\breve \flexe fa4 \bar "|."
}

refrainWords =
\lyricmode {
  \GlobalLyrics
  Jé -- sus -- Christ est Sei -- gneur, à la gloi -- re du Père,
  à la gloi -- re du Pè __ re.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Soprano" { \voiceOne \sopMusic }
      \new Lyrics \lyricsto "Soprano" { \refrainWords }
    >>
  >>
  \layout { ragged-last = ##t }
}