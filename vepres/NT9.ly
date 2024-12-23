\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 9"
  %tagline = ##f
  copyright = "CLH 183"
}

armure = { \key sol \major }

Soprane   = \relative {
  si'4 la8 si \bar "|"
  do4 si8 la \bar "|"
  si4. mi,8 \bar "|"
  la4 la8 si \bar "|"
  sol2  \bar "|"
  fad4 fad8 sol \bar "|"
  mi4 re\bar "|"
  mi\breve \bar "|."
  mi\breve fad8 sol4 \bar "|"
  la\breve si8 do8 si4 \bar "|"
  do\breve re8 do si4 \bar "|"
  la\breve si8 do si4 \bar "|."
}

Refrain =
\lyricmode { Gloire à l'A- gneau im- mo- lé por- tant nos pé- chés. Gloire à l'A- gneau de Dieu. }

\score {
  \new ChoirStaff <<
  \new Staff <<
  \armure \cadenzaOn
  \new Voice = "Sop"  { \voiceOne  \Soprane }
  \new Lyrics \lyricsto "Sop" { \Refrain   }
  >>
  >>
}