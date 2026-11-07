\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 12"
  %copyright = "CLH 175"
}

timeline = {
  \global
  \key g \minor
  \time 4/4
  \partial 4*1
}

Soprane = \relative {
  \exportOK g'8 g8
  \bar "|"
  \exportOK d'4 d8 d d4. d8
  \bar "|"
  \exportOK c8 c bes c d4 \bar "||"
}

Refrain = \lyricmode {
  \GlobalLyrics
  Le sa -- lut, la puis -- sance, la gloi -- re~à no -- tre Dieu…
}

\score {
  <<
    \new ChordNames\chords {
      \GlobalChords
      s4 g2:m d:m/f c:m d
    }
    \new Staff <<
      \timeline
      \new Voice = "Sop" \Soprane
      \new Lyrics \lyricsto "Sop" \Refrain
    >>
  >>
}