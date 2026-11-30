\version "2.24.3"
\include "../../include/paramGen.ily"



\header {
  %title = "Psaume 94"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      d\breve b:m fis4:m fis\breve:m g d4 s4 d\breve e b4:m
      s4 a\breve/cis fis/cis d4
      d\breve a b4:m s4 g\breve a d4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"


      %\override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "" }
    }
    \relative
    {
      \global
      \key d \major
      \cadenzaOn
      \mark \markup { \tiny "(1)" }
      \exportOK d'\breve fis\breve a4
      \mark \markup { \tiny "(2)" }
      \bar "|"
      \exportOK a\breve b\breve a4
      \mark \markup { \tiny "(3)" }
      \bar "|"
      \exportOK a4 fis\breve gis\breve fis4
      \mark \markup { \tiny "(4)" }
      \bar "|"
      \break
      \exportOK fis4 e\breve fis\breve d4
      \mark \markup { \tiny "(5)" }
      \bar "|"
      \exportOK d\breve e\breve d4
      \mark \markup { \tiny "(6)" }
      \bar "|"
      \exportOK d4 g?\breve e\breve d4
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