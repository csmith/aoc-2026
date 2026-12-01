(defn read-input []
  (->> (slurp "inputs/01.txt")
       (string/trimr)
       (string/split "\n")
       (map scan-number)))

(defn part1 [sorted-ids]
  (product (take 3 sorted-ids)))

(defn part2 [sorted-ids]
  (product (take -3 sorted-ids)))

(defn main [&]
  (def sorted-ids (->> (read-input)
                       (frequencies)
                       (pairs)
                       (sorted-by |(- ($ 1)))
                       (map |($ 0))))
  (pp (part1 sorted-ids))
  (pp (part2 sorted-ids)))
