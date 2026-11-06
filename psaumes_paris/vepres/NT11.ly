\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 11"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key f \major \cadenzaOn}

Soprane   = \relative { \global c'4 c d8[  e]
\bar "|" f4 f8[ g]
\bar "|" a4 a r8 c
\bar "|" d2
\bar "|" c8[      bes       a a]
\bar "|" g2(
\bar "|" g)      \bar "|." }
Alto      = \relative { \global c'4 c bes8[ bes]
\bar "|" a4 d8[ c]
\bar "|" f4 f r8 <f a>
\bar "|" <bes, f'>2
\bar "|" <d f>8[ <e g>  f f]
\bar "|" <c f>2(
\bar "|" <c e>)  \bar "|." }

Refrain =
\lyricmode { Gran- des, mer- veil- leu- ses tes œu- vres, Sei- gneur, Dieu de l'u- ni- vers ! }

\score {
  \new ChoirStaff <<
  \new Staff \with {\remove "Time_signature_engraver"}<<
  \armure
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Voice = "Alto" { \voiceTwo \Alto }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  >>
}