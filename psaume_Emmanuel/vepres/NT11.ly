\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 11"
  %copyright = "CLH 194"
}

timeLine = {
  \global
  \key sol \major
}

accords = \chordmode {
  \GlobalChords
  sol4 re/fad mi2:m7 la4:m/do la/dod re:4 re do sol/do la2:m/do sol1
  sol\breve s4 do la\breve:m re4 sol sol\breve s4
}

Soprane = \relative {
  re'8 sol la si si4 la8 sol
  mi4 sol8 la la2
  do4 ( si) la sol8 mi
  sol1 \bar "|." \break \cadenzaOn
  \exportOK re\breve si8[ re8] mi4
  \bar "|"
  \exportOK mi\breve sol8[ fad8] sol4
  \bar "||"
  re\breve \flexe si4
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
    \new ChordNames \accords
    \new Staff \with {\remove "Time_signature_engraver"}<<
      \timeLine
      \new Voice = "Sop" { \voiceOne \Soprane }
      \new Lyrics \lyricsto "Sop" { \refrainWords }
    >>
  >>
  \layout { ragged-last = ##t }
}