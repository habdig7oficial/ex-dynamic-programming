

(defun lis (lst)
  (lis* (- (length lst) 1) (butlast lst) (car (last lst))))

(defun lis* (iter lst num)
  (format t "~a > ~a | ~a~%" (car (last lst)) num lst)
  (cond
    ((eql (length lst) 1) 1)
    ((> (car (last lst)) num) (+ (lis* (- (length lst) 1) (butlast lst) (car (last lst))) 1))
    (t (lis* (- (length lst) 1) (butlast lst) num))
  ))


(let
    ((lst
      '(8 7 11 4 5 1 9 10 6 3)))
  ;(print lst)
  (print (lis lst)))
