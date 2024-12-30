\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      sib\breve mib/re mib4
      mib\breve sib do8:m7 sib4/re
      mib\breve/sol do:m7 sol4:m/re
      do\breve:m7 sib/re mib4
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #3 \override InstrumentName.Y-offset = #1.3 instrumentName = \markup { \box "P14" }
    }
    \relative
    {
      \global
      \key mib \major
      \cadenzaOn
      \exportOK sol'\breve_\markup { \italic "v1: prendre stiques 1 et 4" } sib sol4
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