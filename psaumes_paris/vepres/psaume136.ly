\include "../../include/paramGen.ily"

\header {
  %title = "Psaume 136"
  %tagline = ##f
  copyright = "Psalmodie du séminaire de Paris"
}

voltaPsaume =     \markup "Psaume"
voltaDoxologie =  \markup "Doxologie"

\score {
  \new Staff \with { \remove "Time_signature_engraver" }
  \relative
  {
    \global
    \key c \major
    \cadenzaOn
    \exportOK a'\breve c1 b4
    \bar "|"
    \exportOK b\breve a1 gis4
    \bar "|"
    \exportOK gis\breve a1 b4 c b4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaPsaume))
    {
      \exportOK e,\breve a1 gis4
      \bar "|"
      \exportOK gis\breve f1 e4
      \flexBar
    }
    
    \set Score.repeatCommands = #'((volta #f))
    \set Score.repeatCommands = #(list(list 'volta voltaDoxologie))
    {
      e\breve a1 gis f4 e4        
    }
    
    \set Score.repeatCommands = #'((volta #f))
    
    \bar "|."
  }
}