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
  \partial 4*1
}

Soprane = \relative {
  \exportOK sol'8 sol8
  \bar "|"
  \exportOK re'4 re8 re re4. re8
  \bar "|"
  \exportOK do8 do sib do re4
  \bar "|" \breathe
  la4 sib do la la \bar "|"
  sib do la2 \bar "|."
}

Refrain = \lyricmode {
  \GlobalLyrics
  Le sa -- lut, la puis -- sance, la gloi -- re~à no -- tre Dieu…
  Al -- lé -- lu -- ia, al -- lé -- lu -- ia_!
}

\score {
  \new Staff <<
    \timeline
    \new Voice = "Sop" { \voiceOne \Soprane }
    \new Lyrics \lyricsto "Sop" { \Refrain }
  >>
}