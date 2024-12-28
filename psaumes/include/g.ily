\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sol\breve:m re:m mib4 do\breve:m fa:4 s8 sol4 sol\breve:m sol4:4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup {  \box "G" }
    }
    {
      \new Voice \relative
      {
        \global
        \key sib \major
        \cadenzaOn
        \stemOff re'\breve fa sol4
        \bar "|"
        \stemOff do\breve sib\breve la8 sol4
        \bar "||"
        \stemOff re\breve \flexe do4
        \bar "|."
      }
    }
  >>
}