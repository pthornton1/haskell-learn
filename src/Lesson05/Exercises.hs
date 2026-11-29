module Lesson05.Exercises where

data Order = Order {orderTotal :: Double, paid :: Bool}
  deriving (Eq, Show)

paidTotals :: [Order] -> [Double]
paidTotals = error "TODO: paidTotals"

totalRevenue :: [Order] -> Double
totalRevenue = error "TODO: totalRevenue"

customerEmails :: [String] -> [String]
customerEmails = error "TODO: customerEmails"

