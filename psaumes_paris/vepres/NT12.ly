\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 12"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key d \major \time 2/4  }

Soprane   = \relative { \global d''8( a4) fis8 g( fis) e4 d8( fis4) a8 b4 a d8( a4) fis8 g( fis e4) d2 \bar "|." }
Alto      = \relative { \global d''8( a4) a8 b4 a fis8( d4) fis8 g4 a a( fis8) a b( d4 cis8) d2 \bar "|." }
Basse      = \relative { \global d'4. d8 d4 a b4. b8 e4 a, d4. d8 g,4 a d2 \bar "|." }

Refrain =
\lyricmode { Al- lé- lu- "ia !" Al- lé- lu- "ia !" Al- lé- lu- "ia !" }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  \new Staff <<
  \armure
  \new Voice = "Alto" { \voiceOne \Alto }
  \new Voice = "Basse" { \voiceTwo \Basse }
  >>
  >>
}