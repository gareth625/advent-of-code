(ns advent-of-code-2021.day-2
  (:require [clojure.string :as str]
            [advent-of-code-2021.utils :refer [stdin]])
  (:gen-class))

(defn readings
  [input-fn]
  (->> (input-fn)
       (map (fn [s] (str/split s #"\s+")))
       (map (fn [[op v]] [(keyword op) (Integer/parseInt v)]))))

(def op-to-direction
  {:forward :horizontal
   :down    :depth
   :up      :depth})

(defn ops-part-1
  [op v]
  ({:forward (fn [total] (+ total v))
    :down    (fn [total] (+ total v))
    :up      (fn [total] (- total v))}
   op))

(defn part-1
  [readings]
  (reduce (fn [acc [op v]]
            (let [dir (op-to-direction op)
                  update-fn (ops-part-1 op v)]
              (update acc dir update-fn)))
          {:horizontal 0 :depth 0}
          readings))

(defn ops-part-2
  [op h d a]
  ({:forward (fn [v] {:horizontal (+ h v) :depth (+ d (* a v)) :aim a})
    :down    (fn [v] {:horizontal h :depth d :aim (+ a v)})
    :up      (fn [v] {:horizontal h :depth d :aim (- a v)})}
   op))

(defn part-2
  [readings]
  (reduce (fn [{:keys [horizontal depth aim]} [op v]]
            (let [update-fn (ops-part-2 op horizontal depth aim)
                  acc (update-fn v)]
              ;; (println "----")
              ;; (println "Incoming:" horizontal depth aim op v)
              ;; (println "Outgoing:" (:horizontal acc) (:depth acc) (:aim acc))
              acc))
          {:horizontal 0 :depth 0 :aim 0}
          readings))

(def test-readings
  [[:forward 5]
   [:down 5]
   [:forward 8]
   [:up 3]
   [:down 8]
   [:forward 2]])

(defn -main
  [& _]
  #_(let [{:keys [horizontal depth] :as displacements} (part-1 (readings stdin))]
    (println displacements ;; {:horizontal 1944, :depth 1049} 2039256
             (* horizontal depth)))
  (let [{:keys [horizontal depth] :as displacements} (part-2 (readings stdin))]
      (println displacements ;; {:horizontal 1944, :depth 1049} 2039256
               (* horizontal depth)))
  )