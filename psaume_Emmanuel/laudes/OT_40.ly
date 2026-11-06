\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Cantique de l'Ancien Testament 40"
  tagline = ##f
  %copyright = "CLH16\breve (IEV238)"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mi2:m do sol re mi:m la:m/do re mi:m
    }
    \new Staff
    \relative
    {
      \global
      \key sol \major
      \time 4/4
      \exportOK si'8 si4 do8 do4. do8
      \exportOK si8 si la sol la4. \breathe mi8
      sol8 sol16 sol~ sol8 la la2
      fad8 fad mi re mi2
      \bar "|."
    }
    \addlyrics{
      \GlobalLyrics
      Bé -- ni sois -- tu, Sei -- gneur Dieu de nos pères_:
      \bold à toi lou -- an -- ge~et gloire, é -- ter -- nel -- le -- ment_!
    }
  >>
}
