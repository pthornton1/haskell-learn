module Lesson06.Exercises where

import qualified Data.Map as Map

type CustomerId = Int
type Email = String

findEmail :: CustomerId -> Map.Map CustomerId Email -> Maybe Email
findEmail = error "TODO: findEmail"

validateQuantity :: Int -> Either String Int
validateQuantity = error "TODO: validateQuantity"

