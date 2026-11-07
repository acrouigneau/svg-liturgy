\version "2.24.2"
\include "../include/paramGen.ily"

timeLine = {
  \global
  \key bes \major
  \cadenzaOn
}

sopMusic = \transpose bes g \relative{
  \timeLine
  bes'\breve bes\breve c8 bes4 \bar "|" bes\breve bes\breve a8[ f] g4 \flexBar bes\breve g4
  \bar "|."
}
acc = \transpose bes g \chords {
  \GlobalChords
  g\breve:m c:7 s8 g4:m g\breve:m c:7 s4 g4:m g\breve:m c4
}

\score {
  \new ChoirStaff \with {
    \override InstrumentName.X-offset = #5
    \override InstrumentName.Y-offset = #-5.8
    instrumentName = \markup { \box "2B" }
  }
  <<
    \new ChordNames \acc
    \new Staff = women <<
      \new Voice = "sopranos" { \voiceOne \sopMusic }
    >>

  >>
  \layout {
    \context { \Staff \remove Time_signature_engraver }
    \context {\Score \override SpacingSpanner.common-shortest-duration = #(ly:make-moment 1/3) }

  }
}