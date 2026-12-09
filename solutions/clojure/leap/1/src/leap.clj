(ns leap)

(defn leap-year?
  [year]
  (let [[quadrennial centennial quadracentennial] (map #(= 0 (rem year %1)) [4 100 400])] 
    (or (and quadrennial (not centennial)) 
        (and centennial quadracentennial)))
)
