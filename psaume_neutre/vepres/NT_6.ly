\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 6"
  %copyright = "CLH 186"
}

timeLine = {
  \global
  \time 6/8
  \key c \minor
}

accords = \chordmode {
  \GlobalChords
  f\breve:m s4 c :m des\breve s4 c:m f\breve:m s4
}

Soprane = \relative c'' {
  \cadenzaOn
  \exportOK as\breve bes8[ as] g4
  \bar "|"
  \exportOK f\breve f8[ as] g4
  \bar "||"
  as\breve \flexe f4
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
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}