\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 8"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armureTreble = {\clef "treble" \key a \minor \cadenzaOn}
armureBass = {\clef "bass" \key a \minor \cadenzaOn}

Soprane = \relative { \global a'4 a a a g g f2     e  e4  e   e e e2 e\fermata    \bar "|." }
Alto    = \relative { \global e'4 e e e e  e  c2     g g4 g  a a a2 gis\fermata  \bar "|." }

Tenor   = \relative { \global c'4  c c c b  b  a( b) c2 c4  c   c c b2 b\fermata    \bar "|." }
Basse   = \relative { \global a,4 a a a e' e  f2     c  c4  c  a a e'2 e\fermata    \bar "|." }

Refrain =
\lyricmode { C'est par tes souf- fran- ces, Sei- gneur, que nous som- mes sau- vés. }

\score {
  \new ChoirStaff 
  <<
  \new Staff \with {\remove "Time_signature_engraver"}
    <<
  \armureTreble
  \new Voice = "Soprano"  { \voiceOne  \Soprane }
  \new Voice = "Alto" { \voiceTwo \Alto }
  \new Lyrics \lyricsto "Soprano" { \Refrain   }
    >>
  \new Staff \with {\remove "Time_signature_engraver"} 
    <<
  \armureBass
  \new Voice = "Tenor"  { \voiceThree  \Tenor }
  \new Voice = "Basse" { \voiceFour \Basse }
    >>
  >>
}