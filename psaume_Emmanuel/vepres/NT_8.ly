\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 8"
  %copyright = "Psalmodie du séminaire de Paris"
}

timeLine = {
  \global
  \clef "treble"
  \key la \minor
  \cadenzaOn
}

Soprane = \relative {
  \timeLine
  \exportOK la'4 la la la sol sol fa2 mi \breathe mi4 mi mi mi mi2 mi\fermata \bar "||" \break
  mi\breve re8 mi4 \bar "|"
  mi\breve fa mi2 \bar "|"
  mi\breve re8 do\breve si2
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
      la1:m mi2:m fa do s1 mi2:4 mi
      la\breve:m s4. s\breve re\breve :m7 mi2
      do\breve s8 la\breve:m mi2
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