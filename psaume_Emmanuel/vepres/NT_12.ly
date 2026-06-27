\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 12"
  %copyright = "CLH 175"
}

timeline = {
  \global
  \key sol \minor
  \time 4/4
  \partial 4*1
}

Soprane = \relative {
  \exportOK sol'8 sol8
  \bar "|"
  \exportOK re'4 re8 re re4. re8
  \bar "|"
  \exportOK do8 do sib do re4 \bar "||"
}

Refrain = \lyricmode {
  \GlobalLyrics
  Le sa -- lut, la puis -- sance, la gloi -- re~à no -- tre Dieu…
}

\score {
  <<
    \new ChordNames\chords {
      \GlobalChords
      s4 sol2:m re:m/fa do:m re
    }
    \new Staff <<
      \timeline
      \new Voice = "Sop" \Soprane
      \new Lyrics \lyricsto "Sop" \Refrain
    >>
  >>
}