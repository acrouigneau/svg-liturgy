\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 4"
  %copyright = ""
}

\score {

  \new ChoirStaff <<
    \new ChordNames \chords {
      \GlobalChords
      s4. sol2. re4. si:7/red mi:m do re4. mi4.:m do4 re8:7 sol2.
      sol\breve s4. mi4:m
      si\breve:m do4 re
      sol\breve re4
    }

    \new Staff <<
      \time 6/8
      \partial 8*3
      \key sol \major
      \new Voice = "Sop" {
        \global
        \relative {
          \repeat volta 2 {
            re'8 sol la
            si4. si8 do si
            la4 la8 la si la

          }
          \alternative {
            \volta 1 { sol8 sol sol mi8 sol la la4. \break }
            \volta 2 { sol8 sol sol mi8 sol fad sol2. }
          } \bar "|."
          \break \cadenzaOn
          \exportOK si\breve la8[ si do] si4
          \bar "|"
          \exportOK si\breve sol8[ mi] la4
          \flexBar
          si\breve la4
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