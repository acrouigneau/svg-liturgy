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
  c4.:m bes4. f:m c2.:m des c
  f\breve:m s4 c :m des\breve s4 c f\breve:m s4
}

Soprane = \relative {
  \partial 8*3
  c''4 g8
  bes4. as8 g f
  g4.~ g8 g as
  f4. des8 f as
  g2.
  \bar "|." \break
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
      \new Lyrics \lyricsto "Sop" { \Refrain }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}