\version "2.26.0"
\include "../../include/paramGen.ily"



\header {
  %title = "Psaume 135-1"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

music = \relative {
  \global
  \key a \major
  \cadenzaOn

  \exportOK a'\breve^\markup { \tiny "1" } gis8 fis4
  \bar "|"
  \exportOK b8[ b] a[ a] a[ a] gis4
  \bar "||" \mark \markup { \tiny "(2)" }
  \exportOK a\breve fis8[ a] b4
  \bar "|"
  \exportOK cis8[ cis] a[ a] a[ a] b4
  \bar "||"
  \exportOK gis\breve^\markup { \tiny "3" } a\breve fis8[ e] d4
  \bar "|"
  \exportOK d8[ d] fis[ fis] fis[ fis] e4
  \bar "|."
}

\score {

  \new Staff \with {
    \remove "Time_signature_engraver"
    %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
  }
  \music
  \addlyrics{
    \GlobalLyrics \bold
    _ _ _ É -- ter -- nel est son a -- mour
    _ _ _ _ É -- ter -- nel est son a -- mour
    _ _ _ _ _ É -- ter -- nel est son a -- mour
  }
  \layout {
    ragged-right = ##t
    ragged-last = ##t
  }
}