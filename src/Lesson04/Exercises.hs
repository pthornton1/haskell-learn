module Lesson04.Exercises where

firstOr :: a -> [a] -> a
firstOr = error "TODO: firstOr"

data Status = Open | Closed
  deriving (Eq, Show)

sameStatus :: Status -> Status -> Bool
sameStatus = error "TODO: sameStatus"

class Renderable a where
  render :: a -> String

newtype CustomerName = CustomerName String

instance Renderable CustomerName where
  render = error "TODO: render CustomerName"

