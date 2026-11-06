\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 9"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key d \minor \partial 8  }

Soprane   = \relative { \global d'8 a' a f g a4 f8 d e e d2 \bar "|." }
Alto      = \relative { \global d'8 <d f> <d f> d <c e> f4 d8 bes <g d'> <a cis> d2 \bar "|." }
Refrain =
\lyricmode { Puis- sance hon- neur et gloire à l'a- gneau de "Dieu !" }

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