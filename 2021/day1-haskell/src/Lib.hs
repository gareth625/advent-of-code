module Lib
    ( someFunc
    ) where

getDepths :: String -> [Int]
getDepths readings = let depths = lines readings
                     in map (read::String->Int) depths

calcDepthDelta :: [Int] -> Int -> [Int]
calcDepthDelta xs x = xs ++ [(last xs) - x]

calcDepthDeltas :: [Int] -> [Int]
calcDepthDeltas depths = foldl calcDepthDelta [] depths

increases :: [Int] -> [Int]
increases = filter (> 0)

someFunc :: IO ()
someFunc = do
    contents <- getContents
    let depths = getDepths contents
        deltas = calcDepthDeltas depths
        numIncreases = length $ increases deltas
      in putStrLn $ show deltas
