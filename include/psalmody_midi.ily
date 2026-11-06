% Réglage chargé par build.py avec l'option -dinclude-settings : il n'est
% inclus par aucune source.
%
% Chaque partition est rendue normalement (SVG) et LilyPond construit à côté
% le MIDI de sa psalmodie :
% - seules les notes écrites sur une ligne qui porte un \exportOK sont gardées
%   (le marqueur, défini vide dans paramGen.ily, garde la ligne où il est écrit,
%   même dans un ton inclus) ;
% - leur hauteur est absolue : le \relative est déjà résolu ;
% - une \breve est jouée comme une noire, les autres durées telles qu'écrites ;
% - une noire de silence sépare deux lignes ;
% - tempo 90 à la noire.
% Ni les accords, ni le refrain, ni la flexe ne sont joués.
%
% Les notes sont recréées plutôt que modifiées : LilyPond a déjà mis en cache
% la durée des notes lues, changer leur durée n'aurait aucun effet.

#(define (psalmody-origin-line music)
   (let ((origin (ly:music-property music 'origin)))
     (and (ly:input-location? origin)
          (let ((location (ly:input-file-line-char-column origin)))
            (cons (car location) (cadr location))))))

#(define (psalmody-export-lines music)
   (map psalmody-origin-line
        (extract-music
         music
         (lambda (m)
           (and (music-is-of-type? m 'sequential-music)
                (null? (ly:music-property m 'elements)))))))

#(define (psalmody-duration duration)
   (if (= (ly:duration-log duration) -1)
       (ly:make-duration 2)
       duration))

#(define (psalmody-events music)
   (let ((lines (psalmody-export-lines music))
         (events '())
         (previous-line #f))
     (for-each
      (lambda (m)
        (let ((line (psalmody-origin-line m)))
          (if (member line lines)
              (let ((duration (psalmody-duration (ly:music-property m 'duration))))
                (if (and previous-line (not (equal? line previous-line)))
                    (set! events
                          (cons (make-music 'RestEvent 'duration (ly:make-duration 2))
                                events)))
                (set! previous-line line)
                (set! events
                      (cons (if (music-is-of-type? m 'note-event)
                                (make-music 'NoteEvent
                                            'pitch (ly:music-property m 'pitch)
                                            'duration duration)
                                (make-music 'RestEvent 'duration duration))
                            events))))))
      (extract-music
       music
       (lambda (m)
         (or (music-is-of-type? m 'note-event)
             (music-is-of-type? m 'rest-event)))))
     (reverse events)))

#(define toplevel-score-handler
   (let ((collect-score toplevel-score-handler))
     (lambda (score)
       (collect-score score)
       (let ((events (psalmody-events (ly:score-music score))))
         (if (pair? events)
             (let ((midi-score
                    (ly:make-score #{ \new Staff $(make-sequential-music events) #})))
               (ly:score-add-output-def! midi-score #{ \midi { \tempo 4 = 90 } #})
               (collect-score midi-score)))))))
