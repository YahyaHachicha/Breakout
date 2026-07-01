;; The first three lines of this file were inserted by DrRacket. They record metadata
;; about the language level of this file in a form that our tools can easily process.
#reader(lib "htdp-intermediate-lambda-reader.ss" "lang")((modname programmieraufgaben) (read-case-sensitive #t) (teachpacks ((lib "image.rkt" "teachpack" "2htdp") (lib "universe.rkt" "teachpack" "2htdp"))) (htdp-settings #(#t constructor repeating-decimal #f #t none #f ((lib "image.rkt" "teachpack" "2htdp") (lib "universe.rkt" "teachpack" "2htdp")) #f)))
;; vec-laenge : Posn -> Number
;; berechnet die Länge (den Betrag) eines Vektors
(define (vec-length v)
  (sqrt (+ (sqr (posn-x v)) (sqr (posn-y v)))))

;; vec-add : Posn Posn -> Posn
;; addiert zwei Vektoren komponentenweise
(define (vec-add v1 v2)
  (make-posn (+ (posn-x v1) (posn-x v2)) 
             (+ (posn-y v1) (posn-y v2))))

;; vec-sub : Posn Posn -> Posn
;; subtrahiert zwei Vektoren komponentenweise
(define (vec-sub v1 v2)
  (make-posn (- (posn-x v1) (posn-x v2)) 
             (- (posn-y v1) (posn-y v2))))

;; vec-skal-mult : Number Posn -> Posn
;; multipliziert einen Vektor mit einem Skalar
(define (vec-skal-mult s v)
  (make-posn (* (posn-x v) s) 
             (* (posn-y v) s)))

;; vec-norm : Posn -> Posn
;; normiert einen Vektor (Länge 1, gleiche Richtung)
(define (vec-norm v)
  (make-posn (/ (posn-x v) (vec-length v))
             (/ (posn-y v) (vec-length v))))

;; Testfälle
(check-expect (vec-add (make-posn 1 2) (make-posn 3 4)) (make-posn 4 6))
(check-expect (vec-sub (make-posn 5 5) (make-posn 2 1)) (make-posn 3 4))
(check-expect (vec-skal-mult 3 (make-posn 2 4)) (make-posn 6 12))
(check-expect (vec-length (make-posn 3 4)) 5)
(check-expect (vec-norm (make-posn 3 4)) (make-posn 0.6 0.8))

;; Ein Brick repräsentiert einen Stein im Spielfeld
(define-struct brick (x y color height weight))
;; brick : Number Number String Number Number -> Brick

;; Ein Bar repräsentiert den Schläger
(define-struct bar (x y height weight))
;; bar : Number Number Number Number -> Bar

;; Ein Ball repräsentiert den Spielball
(define-struct ball (radius x y v speed))
;; ball : Number Number Number Posn Number -> Ball

;; Ein Gift repräsentiert ein fallendes Geschenk/Powerup
(define-struct gift (x y speed))
;; gift : Number Number Number -> Gift

;; Ein WorldState repräsentiert den gesamten Spielzustand
(define-struct world-state (points bricks-list ball gift pos-bar started?))
;; world-state : Number (listof Brick) Ball (or Gift #false) Bar Boolean -> WorldState

;; Konstanten für das Spielfeld
(define WIDTH 400)
(define HEIGHT 600)
(define BALL-RADIUS 10)
(define BALL-SPEED 5)
(define BRICK-SIZE 40)
(define BAR-HEIGHT 10)
(define BAR-WIDTH 60)
(define TICK-RATE 0.01)

;; INITIALWORLD : WorldState
;; der Startzustand des Spiels: 0 Punkte, ein Stein, Ball in der Mitte,
;; kein Geschenk, Schläger unten mittig, Spiel noch nicht gestartet
(define INITIALWORLD
  (make-world-state
   0
   (list (make-brick 50 50 "red" BRICK-SIZE BRICK-SIZE))
   (make-ball BALL-RADIUS (/ WIDTH 2) (/ HEIGHT 2)
              (make-posn 1 1) BALL-SPEED)
   #false
   (make-bar (/ WIDTH 2) (- HEIGHT 30) BAR-HEIGHT BAR-WIDTH)
   #false))

;; tick : WorldState -> WorldState
;; aktualisiert den WorldState bei jedem Zeitschritt (noch ohne Logik)
(define (tick ws)
  ws)

;; render : WorldState -> Image
;; stellt den WorldState als Bild dar (noch ohne Logik)
(define (render ws)
  (empty-scene WIDTH HEIGHT))

;; keyHandler : WorldState KeyEvent -> WorldState
;; verarbeitet Tastendrücke (noch ohne Logik)
(define (keyHandler ws key)
  ws)

;; end-of-the-world? : WorldState -> Boolean
;; prüft, ob das Spiel beendet ist (noch ohne Logik)
(define (end-of-the-world? ws)
  #false)

;; final-scene : WorldState -> Image
;; rendert die Endszene (noch ohne Logik)
(define (final-scene ws)
  (render ws))

(define FINAL-STATE
  (big-bang INITIALWORLD
    (on-tick tick TICK-RATE)
    (to-draw render)
    (on-key keyHandler)
    (stop-when end-of-the-world? final-scene)
    (state #true)))

(world-state-points FINAL-STATE)