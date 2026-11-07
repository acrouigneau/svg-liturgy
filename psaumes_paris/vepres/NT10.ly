\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 10"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key g \minor \time 2/4  \partial 4}

Soprane = \relative { \global g'16 g g g | d'4       \tuplet 3/2 {c8       bes       c}        | d4         \bar "|." }
Baryton = \relative { \global g'16 g g g | <d a'>4  \tuplet 3/2 {<f a>8  <f g>  <es g>} | <d a'>4   \bar "|." }

Refrain =
\lyricmode { Nous te ren- dons grâce, Ô no- tre Dieu ! }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure
  \new Voice = "Soprane"  { \voiceOne  \Soprane }
  \new Voice = "Baryton" { \voiceTwo \Baryton }
  \new Lyrics \lyricsto "Soprane" { \Refrain   }
  >>
  >>
}