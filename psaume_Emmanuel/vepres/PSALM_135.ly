\version "2.26.0"
\include "../../include/paramGen.ily"
\language "italiano"



\header {
  %title = "Psaume 135-1"
  tagline = ##f
  %copyright = "Psalmodie du séminaire de Paris"
}

music = \relative {
  \global
  \key la \major
  \cadenzaOn

  \exportOK la'\breve^\markup { \tiny "1" } sold8 fad4
  \bar "|"
  \exportOK si8[ si] la[ la] la[ la] sold4
  \bar "||" \mark \markup { \tiny "(2)" }
  \exportOK la\breve fad8[ la] si4
  \bar "|"
  \exportOK dod8[ dod] la[ la] la[ la] si4
  \bar "||"
  \exportOK sold\breve^\markup { \tiny "3" } la\breve fad8[ mi] re4
  \bar "|"
  \exportOK re8[ re] fad[ fad] fad[ fad] mi4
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