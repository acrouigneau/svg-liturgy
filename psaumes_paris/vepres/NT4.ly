\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 4"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key f \major \time 6/8  }

Soprane   = \relative { \global f'8 f e d f g a4. a4 a8 a a a b g g a2. \bar "|." }
Alto      = \relative { \global f'8 f e d d e  c4. c4 e8 d e f e e  d  c2. \bar "|." }

Refrain =
\lyricmode { Bé- ni sois- tu, no- tre Pè- re, qui nous as bé- nis dans le Christ. }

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