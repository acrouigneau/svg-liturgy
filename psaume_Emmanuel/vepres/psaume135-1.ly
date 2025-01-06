\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 135-1"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

voltaOption =  \markup {\text {"(2)"}}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords

    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key la \major
      \cadenzaOn
      \exportOK la'\breve sold4 fad4
      \bar "|"
      \exportOK si\breve ^\markup{TOUS} la\breve sold4
      \bar "|"
      \set Score.repeatCommands = #(list(list 'volta voltaOption))
      \exportOK la\breve fad8 la si4
      \bar "|"
      \exportOK dod\breve ^\markup{TOUS} la\breve si4
      \set Score.repeatCommands = #'((volta #f))
      \bar "|"
      \exportOK sold\breve la\breve fad8 mi re4
      \bar "|"
      \exportOK re\breve ^\markup{TOUS} fad\breve mi4
      \bar "|."
    }
  >>
}