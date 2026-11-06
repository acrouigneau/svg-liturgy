\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 6"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key f \major \time 2/4 \partial 4 }

Soprane   = \relative { \global f'8 e d4 f8 g a4 g8 a bes g g f a2 \bar "|." }
Alto      = \relative { \global f'8 e d4 d8 e f4 c8 c g' f e d <e cis>2 \bar "|." }

Refrain =
\lyricmode { Gloire à toi Jé sus Christ pre mier né d'en tre les "morts !" }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Voice = "Alto" { \voiceTwo \Alto }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  >>
}