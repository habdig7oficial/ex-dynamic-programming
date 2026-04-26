(defparameter *table* (make-array 0 :adjustable t))

(defun fib (n)
  (cond
    ((<= (length *table*) n) (adjust-array *table* (+ n 1) :initial-element -1)))
  (setf (aref *table* 0) 0)
  (setf (aref *table* 1) 1)
  (fib* n *table*))
  
  
(defun fib* (n arr)
  (format t "Calc for n = ~a~%" n)
  (let (
	(a (aref arr n)))
    (cond
      ((not (eql a -1)) a)
      ;((eql n 0) 0)
      ;((eql n 1) 1)
      (t
       (let ((b (+ (fib* (- n 1) arr) (fib* (- n 2) arr))))
	 (setf (aref arr n) b)
	 (format t "Seting new value table[~a] = ~a~%" n b)
	 b)))))
	 


(format t "Value is = ~a~%" (fib 10))
(print *table*)

(format t "----------------~%" (fib 10))

(format t "Value is = ~a~%" (fib 20))
(print *table*)
