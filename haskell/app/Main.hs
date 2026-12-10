-- module Main (main) where
--
-- main :: IO ()
-- main =
--   do
-- 出力に""がつく
-- print  ['x'j, 'x', 'x']
-- print  ['x', 'o', 'x'] putStrLn show ('x')
-- print  ['x', 'x', 'x']

-- putStrLn show ['x', 'o', 'x']
-- putStrLn "['x', 'o', 'x']"

-- 出力に何もつかない
-- putStrLn ['x', 'x', 'x']
-- putStrLn ['x', 'o', 'x']
-- putStrLn ['x', 'x', 'x']

-- putStrLn $ show ['x', 'x', 'x'] -- "xxx"
-- putStrLn $ ['x', 'x', 'x'] -- xxx
-- print :: Show a => a-> IO()
-- show  :: Show a => a-> Text
-- putStrLn :: String-> IO()
-- putStrLn "['x', 'o', 'x']"
-- putStrLn ['x', 'x', 'x'] -- "ABC"
import System.Console.ANSI
import System.IO (BufferMode (..), hFlush, hSetBuffering, hSetEcho, stdin, stdout)

main :: IO ()
main = do
  stdoutSupportsANSI <- hNowSupportsANSI stdout
  if stdoutSupportsANSI
    then do
      setTitle "ANSI Terminal Short Example"
      -- enterで確定しない
      hSetBuffering stdin NoBuffering
      -- 入力時の文字の表示
      hSetEcho stdin False
      setSGR
        [ SetConsoleIntensity BoldIntensity,
          SetColor Foreground Vivid Red
        ]
      putStrLn "please input your direction"
      putStrLn "['x', 'x', 'x']"
      putStrLn "['x', 'o', 'x']"
      putStrLn "['x', 'x', 'x']"
      saveCursor
      let loop :: IO ()
          loop = do
            c <- getChar
            case c of
              'q' -> do
                restoreCursor
                hFlush stdout
              '\ESC' -> do
                -- \^[
                _ <- getChar
                d <- getChar
                case d of
                  'A' -> cursorUp 2
                  'B' -> cursorDown 2
                  'C' -> cursorForward 2
                  'D' -> cursorBackward 2
                  _ -> putStrLn "wrong direction!!"
                hFlush stdout
                loop
              _ -> loop
      loop
    -- line1 <- getLine
    -- let a = read line1 :: Int
    -- cursorDown (a)
    -- putStrLn "Hi!!"
    else
      putStrLn "Standard output does not support 'ANSI' escape codes."
-- ^ [[A 上
--  ^[[B 下
--  ^[[C 右
--  ^[[D 左
