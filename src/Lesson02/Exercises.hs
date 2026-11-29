module Lesson02.Exercises where

newtype OrderId = OrderId Int
  deriving (Eq, Show)

data OrderStatus
  = Pending
  | Paid
  | Shipped
  | Cancelled String
  deriving (Eq, Show)

isTerminal :: OrderStatus -> Bool
isTerminal = error "TODO: isTerminal"

statusMessage :: OrderStatus -> String
statusMessage = error "TODO: statusMessage"

