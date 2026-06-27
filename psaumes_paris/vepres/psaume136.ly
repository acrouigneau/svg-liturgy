\include "../../include/paramGen.ily"
\language "italiano"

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
    \key do \major
    \cadenzaOn
    \exportOK la'\breve do1 si4
    \bar "|"
    \exportOK si\breve la1 sold4
    \bar "|"
    \exportOK sold\breve la1 si4 do si4
    \bar "|"
    \set Score.repeatCommands = #(list(list 'volta voltaPsaume))
    {
      \exportOK mi,\breve la1 sold4
      \bar "|"
      \exportOK sold\breve fa1 mi4
      \flexBar
    }
    
    \set Score.repeatCommands = #'((volta #f))
    \set Score.repeatCommands = #(list(list 'volta voltaDoxologie))
    {
      mi\breve la1 sold fa4 mi4        
    }
    
    \set Score.repeatCommands = #'((volta #f))
    
    \bar "|."
  }
}