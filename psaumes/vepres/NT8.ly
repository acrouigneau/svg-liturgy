\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 8"
  tagline = ##f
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
  \stemOff la'4 la la la sol sol fa2  mi \breathe mi4  mi mi mi mi2 mi\fermata
  \bar "|."
}
Alto = \relative {
  \timeLine
  mi'4 mi mi mi mi  mi  do2
  sol sol4 sol  la la la2 sold
}

Tenor = \relative {
  \timeLine
  \clef bass
  do'4  do do do si  si  la( si) do2 \breathe do4  do
  do do si2 si
}
Basse   = \relative {
  \timeLine \clef bass
  la,4 la la la mi' mi  fa2
  do  do4  do  la la mi'2 mi\fermata
}

refrainWords =
\lyricmode {
  \GlobalLyrics
  C’est par tes souf -- fran -- ces, Sei -- gneur, que nous som -- mes sau -- vés.
}

\score {
  \new ChoirStaff
  <<
    \new Staff \with {\remove "Time_signature_engraver"}
    <<
      \new Voice = "Soprano"  { \voiceOne  \Soprane }
      \new Voice = "Alto" { \voiceTwo \Alto }
      \new Lyrics \lyricsto "Soprano" { \refrainWords   }
    >>
    \new Staff \with {\remove "Time_signature_engraver"}
    <<
      \new Voice = "Tenor"  { \voiceThree  \Tenor }
      \new Voice = "Basse" { \voiceFour \Basse }
    >>
  >>
}