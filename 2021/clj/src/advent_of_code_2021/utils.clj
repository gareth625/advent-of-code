(ns advent-of-code-2021.utils)

(defn stdin
  []
  (take-while (complement nil?)
              (repeatedly read-line)))