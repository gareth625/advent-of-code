(ns advent-of-code-2021.day-1
  (:gen-class))

(defn readings
  []
  (map #(Integer/parseInt %)
       (take-while (complement nil?)
                   (repeatedly read-line))))

(defn part-1
  [readings]
  (transduce
   (comp (map (fn [[x0 x1]] (- x1 x0)))
         (filter pos?))
   (completing (fn [acc _] (inc acc)))
   0
   (partition 2 1 readings)))

(defn part-2
  [readings]
  (part-1 (map (partial reduce + 0) (partition 3 1 readings))))

(defn -main [& args]
  ;; (println (increases ["0" "1" "0" "1" "2" "1"]))
  ;; (println (part-1 (readings))) ;; 1,722
  (println (part-2 (readings))) ;; 1,748
  )
