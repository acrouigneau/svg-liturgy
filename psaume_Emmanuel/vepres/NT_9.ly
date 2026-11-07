\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 9"
  tagline = ##f
  %copyright = "CLH 183"
}

timeLine = {
  \global
  \key g \major
  \partial 4*2
}

accords = \chordmode {
  \GlobalChords
  e2:m a:m e:m d e:m d b4:4 b:m7 e2:m
  e\breve:m \parenthesize b8:m c4
  a\breve:m e4:m b
  c\breve a4:m e:m
  a\breve:m e4:m b
}

Soprane = \relative {
  b'4 a8 b
  c4 b8 a
  b4. e,8
  a4 a8 b
  g2 \breathe
  fis4 fis8 g
  e4 d
  e2 \bar "|." \break
  \cadenzaOn
  \exportOK e\breve fis8 g4
  \bar "|"
  \exportOK a\breve b8[ c8] b4
  \bar "|"
  \exportOK c\breve d8[ c8] b4
  \bar "|"
  \exportOK a\breve b8[ c8] b4
  \bar "|."
}

Refrain =
\lyricmode {
  Gloi -- re~à l’A -- gneau im -- mo -- lé por -- tant nos pé -- chés.
  Gloi -- re~à l’A -- gneau de Dieu.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Sop" \Soprane
      \new Lyrics \lyricsto "Sop" { \Refrain }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}