\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 12"
  tagline = ##f
  %copyright = "CLH 175"
}

timeline = {
  \global
  \key sol \minor
}

Soprane  = \relative {
  \stemOff sol'8 sol8
  \bar "|"
  \stemOff re'4 re8 re re4. re8
  \bar "|"
  do do sib do re2 \bar "|"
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
    \new Voice = "Sop"  { \voiceOne  \Soprane }
    \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
}