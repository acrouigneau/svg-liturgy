\version "2.24.3"
\include "../../include/paramGen.ily"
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

accords = \chordmode {
  \GlobalChords
  mi2:m la:m mi:m re mi:m re si4:4 si:m7 mi2:m
  mi\breve:m \parenthesize si8:m do4
  la\breve:m mi4:m si
  do\breve la4:m mi:m
  la\breve:m mi4:m si
}

Soprane = \relative {
  si'4 la8 si
  do4 si8 la
  si4. mi,8
  la4 la8 si
  sol2 \breathe
  fad4 fad8 sol
  mi4 re
  mi2 \bar "|." \break
  \cadenzaOn
  \exportOK mi\breve fad8 sol4
  \bar "|"
  \exportOK la\breve si8[ do8] si4
  \bar "|"
  \exportOK do\breve re8[ do8] si4
  \bar "|"
  \exportOK la\breve si8[ do8] si4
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