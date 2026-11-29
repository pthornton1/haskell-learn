module Lesson08.Exercises where

data Cart = Cart {itemCount :: Int, isPaymentValid :: Bool}
  deriving (Eq, Show)

canCheckout :: Cart -> Bool
canCheckout = error "TODO: canCheckout"

checkoutSummary :: Cart -> String
checkoutSummary = error "TODO: checkoutSummary"

