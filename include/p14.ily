\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      mib\breve:m sib sol4:m
      mib\breve sib s8 sib4
      mib\breve	 do:m7 sol4:m
      mib\breve sib mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P14" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve _\markup{ \italic "v1: prendre stiques 1 et 4" } sib sol4
      \bar "|"
      \exportOK sol\breve fa mib8 fa4
      \bar "|"
      \exportOK sib\breve do sib4
      \bar "|"
      \exportOK sol\breve fa mib4
      \bar "|."
    }
  >>
}