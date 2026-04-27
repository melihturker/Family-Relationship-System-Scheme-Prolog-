; Bil-395 Assignment 2 – Part 1: Family Relationship System (Scheme)
; Melih Türker

;; Base data

(define parents
  '(;; 1. Nesilden 2. Nesile
    (hasan ahmet) (hatice ahmet)
    (hasan zeynep) (hatice zeynep)
    (hasan mustafa) (hatice mustafa)
    
    ;; 2. Nesilden 3. Nesile
    (ahmet mehmet) (ayse mehmet)
    (ahmet burak) (ayse burak)
    (zeynep can) (kemal can)
    (zeynep derya) (kemal derya)
    (mustafa emre) (elif emre)
    
    ;; 3. Nesilden 4. Nesile
    (mehmet ali) (fatma ali)
    (mehmet veli) (fatma veli)))

(define males '(hasan ahmet mustafa kemal mehmet burak can emre ali veli))
(define females '(hatice ayse zeynep elif derya fatma))

;; Helper(Duplicate elemanları çıkarma)
(define (remove_dup lst)
  (cond ((null? lst) '())
        ((member (car lst) (cdr lst)) (remove_dup (cdr lst)))
        (else (cons (car lst) (remove_dup (cdr lst))))))

;; Helper(Birinin parentlarını bulma)
(define (get_parents person parents_list)
  (map car (filter (lambda (p) (eq? (cadr p) person)) parents_list)))

;; Helper(Birinin childlarını bulma)
(define (children person parents_list)
  (map cadr (filter (lambda (p) (eq? (car p) person)) parents_list)))

;; 1. Mother
(define (mother person parents_list females_list)
  (filter (lambda (p) (member p females_list)) (get_parents person parents_list)))

;; 2. Father
(define (father person parents_list males_list)
  (filter (lambda (p) (member p males_list)) (get_parents person parents_list)))

;; 3. Sibling
(define (siblings person parents_list)
  (let ((xparents (get_parents person parents_list)))
    (remove_dup
     (filter (lambda (s) (not (eq? s person)))
             (map cadr (filter (lambda (p) (member (car p) xparents)) parents_list))))))

;; 4. Grandparent
(define (grandparents person parents_list)
  (remove_dup
   (apply append (map (lambda (p) (get_parents p parents_list)) (get_parents person parents_list)))))

;; 5. Ancestors
(define (ancestors person parents_list)
  (let ((xparents (get_parents person parents_list)))
    (if (null? xparents)
        '()
        (remove_dup
         (append xparents
                 (apply append (map (lambda (p) (ancestors p parents_list)) xparents)))))))

;; 5.1 Ancestor?
(define (ancestor? x y parents_list)
  (if (member x (ancestors y parents_list)) #t #f))

;; 6. Cousins
(define (cousins x y parents-list)
  (if (member x (all-cousins y parents-list)) #t #f))

;; 7. Grandchildren
(define (grandchildren person parents_list)
  (remove_dup
   (apply append 
          (map (lambda (child) (children child parents_list)) 
               (children person parents_list)))))

;; 8. All Cousins
(define (all-cousins person parents_list)
  (let* ((xparents (get_parents person parents_list))
         (parents-siblings (apply append (map (lambda (p) (siblings p parents_list)) xparents))))
    (remove_dup
     (apply append (map (lambda (ps) (children ps parents_list)) parents-siblings)))))

  
;; Test
(display "mother of ali : ") (display (mother    'ali    parents females)) (newline)
(display "father of ali : ") (display (father    'ali    parents males))   (newline)
(display "mother of mehmet : ") (display (mother    'mehmet parents females)) (newline)
(display "father of mehmet : ") (display (father    'mehmet parents males))   (newline)
(newline)
 
(display "siblings of mehmet : ") (display (siblings   'mehmet  parents)) (newline)
(display "siblings of zeynep : ") (display (siblings   'zeynep  parents)) (newline)
(newline)
 
(display "grandparents of ali : ") (display (grandparents 'ali parents)) (newline)
(newline)
 
(display "ancestor? ahmet ali : ") (display (ancestor? 'ahmet 'ali  parents)) (newline)
(display "ancestor? ali ahmet : ") (display (ancestor? 'ali   'ahmet parents)) (newline)
(display "ancestors of ali : ") (display (ancestors 'ali parents)) (newline)
(newline)
 
(display "grandchildren of ahmet : ") (display (grandchildren 'ahmet parents)) (newline)
 
(display "cousins? mehmet can : ") (display (cousins 'mehmet 'can parents)) (newline)
(display "cousins? mehmet ali : ") (display (cousins 'mehmet 'ali parents)) (newline)
(display "all-cousins of mehmet : ") (display (all-cousins 'mehmet parents)) (newline)
