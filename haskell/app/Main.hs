module Main (main) where

main :: IO ()
main =
  do
    -- 出力に""がつく
    -- print $ toruyo ['x', 'x', 'x']
    -- print $ toruyo ['x', 'o', 'x']
    -- putStrLn $ show ('x')
    -- print $ toruyo ['x', 'x', 'x']

    -- 出力に何もつかない
    putStrLn $ toruyo ['x', 'x', 'x']
    putStrLn $ toruyo ['x', 'o', 'x']
    putStrLn $ toruyo ['x', 'x', 'x']

toruyo :: [a] -> [a]
toruyo line = line
