-- | Shuffle.hs
--
-- The shuffle product on formal iterated-integral words, and combinatorial
-- certificates of its structural properties (paper Prop. "Shuffle product"):
--   * every shuffle term has weight = sum of the input weights (length-additivity);
--   * the number of shuffle terms of words of lengths m, n is the binomial C(m+n, m).
module Shuffle
  ( shuffle
  , shuffleCount
  , allSameLength
  , binomial
  ) where

-- | All order-preserving interleavings of two words.
shuffle :: [a] -> [a] -> [[a]]
shuffle []       ys       = [ys]
shuffle xs       []       = [xs]
shuffle (x : xs) (y : ys) =
  map (x :) (shuffle xs (y : ys)) ++ map (y :) (shuffle (x : xs) ys)

-- | Number of shuffle terms.
shuffleCount :: [a] -> [b] -> Int
shuffleCount xs ys = length (shuffle (map (const ()) xs) (map (const ()) ys))

-- | True iff every word in the list has the given length (weight-additivity check).
allSameLength :: Int -> [[a]] -> Bool
allSameLength n = all ((== n) . length)

-- | Binomial coefficient C(n, k).
binomial :: Int -> Int -> Int
binomial n k
  | k < 0 || k > n = 0
  | otherwise      = product [n - k + 1 .. n] `div` product [1 .. k]
