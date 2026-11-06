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
      s4. g2. d4. b:7/dis e:m c d4. e4.:m c4 d8:7 g2.
      g\breve s4. e4:m
      b\breve:m c4 d
      g\breve d4
    }

    \new Staff <<
      \time 6/8
      \partial 8*3
      \key g \major
      \new Voice = "Sop" {
        \global
        \relative {
          \repeat volta 2 {
            d'8 g a
            b4. b8 c b
            a4 a8 a b a

          }
          \alternative {
            \volta 1 { g8 g g e8 g a a4. \break }
            \volta 2 { g8 g g e8 g fis g2. }
          } \bar "|."
          \break \cadenzaOn
          \exportOK b\breve a8[ b c] b4
          \bar "|"
          \exportOK b\breve g8[ e] a4
          \flexBar
          b\breve a4
          \bar "|."
        }
      }
      \new Lyrics \lyricsto "Sop" {
        \GlobalLyrics
        \repeat volta 2 { Qu’il soit bé -- ni le Dieu et Pè -- re de Jé -- sus }
        \alternative {
          \volta 1 { Christ no -- tre Maî -- tre~et Sei -- gneur }
          \volta 2 { Christ no -- tre Maî -- tre~et Sei -- gneur }
        }
      }
    >>
  >>
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}