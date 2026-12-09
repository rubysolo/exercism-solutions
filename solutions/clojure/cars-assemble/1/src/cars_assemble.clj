(ns cars-assemble)

(use '[clojure.math :only [floor round]])

(def ideal-rate 221)

(defn success-ratio
  [speed]
  (cond (= speed 0)  0.0
        (< speed 5)  1.0
        (< speed 9)  0.9
        (< speed 10) 0.8
        :else        0.77)
  )

(defn production-rate
  "Returns the assembly line's production rate per hour,
   taking into account its success rate"
  [speed]
  (* (* speed ideal-rate)
     (success-ratio speed))
  )

(defn working-items
  "Calculates how many working cars are produced per minute"
  [speed]
  (round
    (floor 
      (/ (production-rate speed) 60)))
  )
