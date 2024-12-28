\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 11"
  tagline = ##f
  %copyright = "CLH 194"
}

timeLine = {
  \global
  \key sol \major
}

Soprane   = \relative {
  re'8 sol la si si4 la8 sol
  mi4 sol8 la la2
  do4 ( si) la sol8 mi
  sol1 \bar "|." \break \cadenzaOn
  \stemOff re\breve si8[ re8] mi4
  \bar "|"
  \stemOff mi\breve sol8[ fad8] sol4
  \bar "||"
  \stemOff re\breve \flexe si4
  \bar "|."
}

refrainWords =
\lyricmode {
  \GlobalLyrics
  Gran -- des~et mer -- veil -- leu -- ses tes ~œu -- vres, Sei -- gneur,
  ô __ Roi des na -- tions.
}

\score {
  \new ChoirStaff <<
    \new Staff \with {\remove "Time_signature_engraver"}<<
      \timeLine
      \new Voice = "Sop"  { \voiceOne  \Soprane }
      \new Lyrics \lyricsto "Sop" { \refrainWords   }
    >>
  >>
  \layout { ragged-last = ##t }
}