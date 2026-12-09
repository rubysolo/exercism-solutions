(defmodule leap
  (export all))

(defun leap-year (year)
  (and
    (divides 4 year)
    (or (not (divides 100 year))
        (divides 400 year))))

(defun divides (divisor dividend)
  (== (rem dividend divisor) 0))