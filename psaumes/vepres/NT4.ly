\version "2.24.3"
\include "../paramGen.ily"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 4"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {

  \new ChoirStaff <<
    \new Staff <<
      \time 6/8
      \key sol \major
      \new Voice = "Sop"  {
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
            \volta 2 { mi8 sol fad sol4. \bar "|."}
          }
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
}