\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 8"
  %copyright = "Psalmodie du séminaire de Paris"
}

timeLine = {
  \global
  \clef "treble"
  \key a \minor
  \cadenzaOn
}

Soprane = \relative {
  \timeLine
  \exportOK a'4 a a a g g f2 e \breathe e4 e e e e2 e\fermata \bar "||" \break
  e\breve d8 e4 \bar "|"
  e\breve f e2 \bar "|"
  e\breve d8 c\breve b2
  \bar "|."
}
refrainWords =
\lyricmode {
  \GlobalLyrics
  C’est par tes souf -- fran -- ces, Sei -- gneur, que nous som -- mes sau -- vés.
}

\score {
  \new ChoirStaff
  <<
    \new ChordNames\chords {
      \GlobalChords
      a1:m e2:m f c s1 e2:4 e
      a\breve:m s4. s\breve d\breve :m7 e2
      c\breve s8 a\breve:m e2
    }
    \new Staff \with {\remove "Time_signature_engraver"}
    <<
      \new Voice = "Soprano" { \voiceOne \Soprane }
      \new Lyrics \lyricsto "Soprano" { \refrainWords }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}