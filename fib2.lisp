
(defparameter *table* (make-array 0 :adjustable t))

(defun fib (n)
  (cond
    ((<= (length *table*) n) (adjust-array *table* (+ n 1) :initial-element -1)))
  (setf (aref *table* 0) 0)
  (setf (aref *table* 1) 1)
  (let ((a (aref *table* n)))
    (cond
      ((not (eql a -1)) a)
      (t
       (loop for i from 0 to (- n 2) do
	     (format t "x ~a~%" (+ i 2))
	     (setf (aref *table* (+ i 2)) (+ (aref *table* (+ i 1)) (aref *table* i)))
	     ))))
  (aref *table* n))
	    

(format t "Value is = ~a~%" (fib 10))
(print *table*)
