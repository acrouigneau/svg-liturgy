\version "2.20.0"
\language "italiano"

\header {
  %title = "Cantique du Nouveau Testament 4"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

Refrain =
\lyricmode { Qu’il soit bé -- ni le Dieu et Pè -- re de Jé -- sus Christ no -- tre Maître et Sei -- gneur }

\score {

  \new ChoirStaff <<
    \new Staff <<
      \time 6/8
      \key sol \major
      \new Voice = "Sop"  {
        \relative {
          \repeat volta 2 {
            re'8 sol la \bar "|"
            si4. si8 do si \bar "|"
            la4 la8 la si la \bar "|"
            sol8 sol sol \bar "|"
          }
          \alternative {
            \volta 1 { mi8 sol la la4. }
            \volta 2 { mi8 sol fad sol4. \bar "||"}
          }
        }
      }
      \new Lyrics \lyricsto "Sop" {
        \repeat volta 2 { Qu’il soit bé -- ni le Dieu et Pè -- re de Jé -- sus Christ no -- tre }
        \alternative {
          \volta 1 { Maître et Sei -- gneur }
          \volta 2 { Maître et Sei -- gneur }
        }
      }
    >>
  >>
}