(ns advent-of-code-2021.day-3
  (:require [clojure.string :as str]
            [advent-of-code-2021.utils :refer [stdin]])
  (:gen-class))

(defn update-count
  [[x0 x1] s]
  (let [i (Integer/parseInt s)]
    (if (zero? i)
      [(inc x0) x1]
      [x0 (inc x1)])))

(defn count-bits
  [readings]
  (let [initial-counts (mapv (fn [_] [0 0]) (first readings))]
    ;; (println initial-counts)
    (reduce (fn [counts s]
            ;;   (println "----")
            ;;   (println counts s)
              (->> s
                   (map-indexed (fn [idx c]
                                  (let [nth-count (nth counts idx)]
                                    (update-count nth-count (str c)))))
                   (vec)))
            initial-counts
            readings)))

(defn bits-to-int
  [bs]
  (Integer/parseUnsignedInt (str/join bs) 2))

(defn calculate-gamma
  [bit-counts]
  (bits-to-int (map (fn [[c0 c1]] (if (> c0 c1) 0 1)) bit-counts)))

(defn calculate-epsilon
  [bit-counts]
  (Integer/parseUnsignedInt
   (str/join
    (map (fn [[c0 c1]] (if (< c0 c1) 0 1)) bit-counts))
   2))

(defn part-1
  [readings]
  (let [bit-counts (count-bits readings)
        gamma (calculate-gamma bit-counts)
        epsilon (calculate-epsilon bit-counts)
        power (* gamma epsilon)]
    {:gamma gamma :epsilon epsilon :power power}))

(defn count-nth-bits
  [idx readings]
  (reduce (fn [bit-counts s]
            (let [s' (str (nth s idx))]
              (update-count bit-counts s')))
          [0 0]
          readings))

(defn o2-filter
  [[c0 c1] idx s]
  (let [i (Integer/parseInt (str (nth s idx)))]
    (or
      (and (> c0 c1) (= i 0))
      (and (<= c0 c1) (= i 1)))))

(defn co2-filter
  [[c0 c1] idx s]
  (let [i (Integer/parseInt (str (nth s idx)))]
    (or
     (and (<= c0 c1) (= i 0))
     (and (> c0 c1) (= i 1)))))

(defn rating
  [filter-fn readings]
  (let [idxs (range (count (first readings)))]
    (reduce (fn [rs idx]
              (let [bit-counts (count-nth-bits idx rs)
                    filtered-rs (filter (partial filter-fn bit-counts idx) rs)]
                (if (= 1 (count filtered-rs))
                  (reduced filtered-rs)
                  filtered-rs)))
            readings
            idxs)))

(defn part-2
  [readings]
  (let [o2 (rating o2-filter readings)
        o2v (bits-to-int o2)
        co2 (rating co2-filter readings)
        co2v (bits-to-int co2)
        power-rating (* o2v co2v)]
    {:o2-generator-rating [o2v o2]
     :co2-scrubber-rating [co2v co2]
     :power-rating power-rating}))

(def test-readings
  ["00100"
   "11110"
   "10110"
   "10111"
   "10101"
   "01111"
   "00111"
   "11100"
   "10000"
   "11001"
   "00010"
   "01010"])

(defn -main
  [& _]
  ;; (println (part-1 test-readings))
  ;; (println (part-1 (stdin)))
  ;; (println (part-2 test-readings))
  (println (part-2 (stdin)))
  )