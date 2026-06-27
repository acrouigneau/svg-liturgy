\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 5"
  tagline = ##f
  %copyright = "CLH 173"
}

timeLine = {
  \global
  \key do \minor
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  s4 do2.:m sib fa:m do:m lab4. fa2.:m sol4.:7 do2.:m
  do\breve:m s4 fa:m fa\breve:m s4 do:m do\breve:m fa4:m
}

sopMusic = \relative {
  do'8 re
  mib4._~mib8 mib fa8
  fa4._~fa8 fa sol
  lab4._~lab8 sol fa
  sol4.~ sol8 \breathe sol sib \break
  \newSpacingSection
  \override Score.SpacingSpanner.spacing-increment = #1.5
  do4. do4 do8
  do4. ( si4.) do2. \bar "|." \break
  \newSpacingSection
  \revert Score.SpacingSpanner.spacing-increment
  % Ton de la psalmodie
  \cadenzaOn
  sol\breve fa8[ sol] lab4 \bar "|"
  lab\breve sol8[ fa] sol4 \flexBar
  sol\breve fa4 \bar "|."
}

refrainWords =
\lyricmode {
  \GlobalLyrics
  Jé -- sus -- Christ __ est Sei -- gneur, __ à la gloi __ re du Père,
  à la gloi -- re du Pè __ re.
}

\score {
  \new ChoirStaff <<
    \new ChordNames \accords
    \new Staff <<
      \timeLine
      \new Voice = "Soprano" { \voiceOne \sopMusic }
      \new Lyrics \lyricsto "Soprano" { \refrainWords }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}