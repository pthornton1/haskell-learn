module Lesson07.Exercises where

formatStartupMessage :: String -> Int -> String
formatStartupMessage = error "TODO: formatStartupMessage"

announceStartup :: String -> Int -> IO ()
announceStartup serviceName port = putStrLn (formatStartupMessage serviceName port)

