\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 11"
  %tagline = ##f
  copyright = "CLH 194"
}

armure = { \key sol \major \cadenzaOn}

Soprane   = \relative {
  re'8 sol la si si4 la sol \bar "|"
  mi4 sol8 la la2 \bar "|"
  do4 ( si) la sol8 mi \bar "|"
  sol1 \bar "||"
  re1 si8 re mi4\bar "|"
  mi1 sol8 fad sol4\bar "||"
  re1^\markup{ + } si4 \bar "|."
}

Refrain =
\lyricmode { Grandes et mer- veil- leu- ses tes oeu- vres, Sei- gneur, Ô __ Roi des na- tions. }

\score {
  \new ChoirStaff <<
  \new Staff \with {\remove "Time_signature_engraver"}<<
  \armure
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  >>
}