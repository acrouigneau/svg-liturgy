\version "2.24.3"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 94"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      re\breve si:m fad4:m fad\breve:m sol re4 s4 re\breve mi si4:m
      s4 la\breve/dod fad/dod re4
      re\breve la si4:m s4 sol\breve la re4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"


      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key re \major
      \cadenzaOn
      \mark \markup { \tiny "(1)" }
      \exportOK re'\breve fad\breve la4
      \mark \markup { \tiny "(2)" }
      \bar "|"
      \exportOK la\breve si\breve la4
      \mark \markup { \tiny "(3)" }
      \bar "|"
      \exportOK la4 fad\breve sold\breve fad4
      \mark \markup { \tiny "(4)" }
      \bar "|"
      \break
      \exportOK fad4 mi\breve fad\breve re4
      \mark \markup { \tiny "(5)" }
      \bar "|"
      \exportOK re\breve mi\breve re4
      \mark \markup { \tiny "(6)" }
      \bar "|"
      \exportOK re4 sol\breve mi\breve re4
      \bar "|."
    }
  >>
  \layout {
    \context {
      \Voice \consists "Horizontal_bracket_engraver"
      \override HorizontalBracket.direction = #DOWN
    }
    ragged-right = ##t
    ragged-last = ##t
  }
}