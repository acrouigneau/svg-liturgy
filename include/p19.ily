%{
  \score {
  <<

    \relative
    {
      \global
      \key f \major
      \time 6/8
      a'4 g8 c bes a
      \bar "|"
      a4 r8 f8 f f
      \bar "|"
      g g g a4.
      \bar "|"
      a8 g f d4 c8
      \bar "|"
      d2.
      \bar "||"
    }
    \addlyrics{
      \GlobalLyrics
      Dieu, fais nous re -- ve -- nir, que ton vi -- sa -- ge s’é -- claire,
      et nous se -- rons sau -- vés!
    }
  >>
  \layout { ragged-last = ##t }
}
%}

\score {
  <<
    \new ChordNames \chords {
      \GlobalChords
      f\breve bes f4 f\breve s c4:7
    }
    \new Staff \with {
      \remove "Time_signature_engraver"
      \override InstrumentName.X-offset = #4 \override InstrumentName.Y-offset = #-6.2 instrumentName = \markup { \box "P19" }
    }
    \relative
    {
      \key f \major
      \cadenzaOn
      \override TimeSignature.stencil = ##f
      \exportOK a'\breve bes a4
      \bar "|"
      \exportOK a\breve f g4
      \bar "|."
    }
  >>
  \layout { ragged-last = ##t }
}