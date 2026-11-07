\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 5"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

armure = { \key a \minor  \time 3/4}

Soprane   = \relative { \global   d'8 d a'4  g8  f | e2 a8 a | d4 d8 d c b | a4( g)  a \bar "|." }
% Baryton Re'8 re fa4 mi8 re re4 do4 fa8 mi sol4 si8 la sol4 mi2 mi
Basse       = \relative { \global d'8 d d4   d8   d | a2 d8 c | b4 c8 f e d | d4  b    cis \bar "|." }
% Basse2 Re'8 re re4 re8 re la2 re8 do si4 do8 fa mi re la2 la

Refrain =
\lyricmode { Jé- sus Christ est Sei- gneur, à la gloi- re de Dieu le Pè- re. }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure
  \new Voice = "Soprano"  { \voiceOne  \Soprane }
  \new Voice = "Basse" { \voiceTwo \Basse }
  \new Lyrics \lyricsto "Soprano" { \Refrain   }
  >>
  >>
}