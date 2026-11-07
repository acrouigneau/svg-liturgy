\version "2.24.3"
\include "../../include/paramGen.ily"

\header {
  %title = "Cantique du Nouveau Testament 4"
  %copyright = ""
}

\score {

  \new ChoirStaff <<
    \new ChordNames \chords {
      \GlobalChords
      g\breve s4. e4:m
      b\breve:m c4 d
      g\breve d4
    }

    \new Staff <<
      \time 6/8
      \partial 8*3
      \key g \major
      \new Voice = "Sop" \relative c'' {
        \global \cadenzaOn
        \exportOK b\breve a8[ b c] b4
        \bar "|"
        \exportOK b\breve g8[ e] a4
        \flexBar
        b\breve a4
        \bar "|."


      }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}