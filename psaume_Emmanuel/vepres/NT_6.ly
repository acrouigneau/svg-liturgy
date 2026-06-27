\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 6"
  %copyright = "CLH 186"
}

timeLine = {
  \global
  \time 6/8
  \key do \minor
}

accords = \chordmode {
  \GlobalChords
  do4.:m sib4. fa:m do2.:m reb do
  fa\breve:m s4 do :m reb\breve s4 do fa\breve:m s4
}

Soprane = \relative {
  \partial 8*3
  do''4 sol8
  sib4. lab8 sol fa
  sol4.~ sol8 sol lab
  fa4. reb8 fa lab
  sol2.
  \bar "|." \break
  \cadenzaOn
  \exportOK lab\breve sib8[ lab] sol4
  \bar "|"
  \exportOK fa\breve fa8[ lab] sol4
  \bar "||"
  lab\breve \flexe fa4
  \bar "|."
}

Refrain =
\lyricmode { Gloi -- re~à toi, Sei -- gneur Jé -- sus, __ pre -- mier né d’en -- tre les morts_! }

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Sop" { \voiceOne \Soprane }
      \new Lyrics \lyricsto "Sop" { \Refrain }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}