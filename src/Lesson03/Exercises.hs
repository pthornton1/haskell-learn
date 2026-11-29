module Lesson03.Exercises where

data DeliveryMethod = Standard | Express | Collect
  deriving (Eq, Show)

shippingLabel :: DeliveryMethod -> String
shippingLabel = error "TODO: shippingLabel"

priorityFor :: DeliveryMethod -> Int
priorityFor = error "TODO: priorityFor"

