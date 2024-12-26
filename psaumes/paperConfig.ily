\paper{
   top-margin = 10\mm
   left-margin = 15\mm

   ragged-last-bottom = ##t
   ragged-bottom = ##t

   indent = 0\mm
   print-page-number = ##f
   tagline = ##f

   system-system-spacing =
   #'((padding . 2)
      (basic-distance . 1)
      (minimum-distance . 0)
      (stretchability . 3))

   #(define fonts
       (make-pango-font-tree "Linux Libertine"
                             "Linux Biolinum"
                             "DejaVu Sans Mono"
                             (/ staff-height pt 20)))
}