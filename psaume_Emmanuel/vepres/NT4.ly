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
      s4. s2. s s s s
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
            sol8 sol sol
          }
          \alternative {
            \volta 1 { mi8 sol la la4. }
            \volta 2 { mi8 sol fad sol2. }
          } \bar "|."
          \break \cadenzaOn
          \exportOK si\breve la8[ si do] si4
          \bar "|"
          \exportOK si\breve sol8[ mi] la4
          \bar "||"
          si\breve la4
          \bar "|."
        }
      }
      \new Lyrics \lyricsto "Sop" {
        \GlobalLyrics
        \repeat volta 2 { Qu’il soit bé -- ni le Dieu et Pè -- re de Jé -- sus Christ no -- tre }
        \alternative {
          \volta 1 { Maî -- tre~et Sei -- gneur }
          \volta 2 { Maî -- tre~et Sei -- gneur }
        }
      }
    >>
  >>
  \layout { ragged-last = ##t }
}