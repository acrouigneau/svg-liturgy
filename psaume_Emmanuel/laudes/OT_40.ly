\version "2.24.3"
\include "../../include/paramGen.ily"



\header {
  %title = "Cantique de l'Ancien Testament 40"
  tagline = ##f
  %copyright = "CLH16\breve (IEV238)"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      e2:m c g d e:m a:m/c d e:m
    }
    \new Staff
    \relative
    {
      \global
      \key g \major
      \time 4/4
      \exportOK b'8 b4 c8 c4. c8
      \exportOK b8 b a g a4. \breathe e8
      g8 g16 g~ g8 a a2
      fis8 fis e d e2
      \bar "|."
    }
    \addlyrics{
      \GlobalLyrics
      Bé -- ni sois -- tu, Sei -- gneur Dieu de nos pères_:
      \bold à toi lou -- an -- ge~et gloire, é -- ter -- nel -- le -- ment_!
    }
  >>
}
