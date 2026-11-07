\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 5"
  tagline = ##f
  %copyright = "CLH 173"
}

timeLine = {
  \global
  \key c \minor
  \time 6/8
  \partial 8*2
}

accords = \chordmode {
  \GlobalChords
  s4 c2.:m bes f:m c:m as4. f2.:m g4.:7 c2.:m
  c\breve:m s4 f:m f\breve:m s4 c:m c\breve:m f4:m
}

sopMusic = \relative {
  c'8 d
  es4._~es8 es f8
  f4._~f8 f g
  as4._~as8 g f
  g4.~ g8 \breathe g bes \break
  \newSpacingSection
  \override Score.SpacingSpanner.spacing-increment = #1.5
  c4. c4 c8
  c4. ( b4.) c2. \bar "|." \break
  \newSpacingSection
  \revert Score.SpacingSpanner.spacing-increment
  % Ton de la psalmodie
  \cadenzaOn
  \exportOK g\breve f8[ g] as4 \bar "|"
  \exportOK as\breve g8[ f] g4 \flexBar
  g\breve f4 \bar "|."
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