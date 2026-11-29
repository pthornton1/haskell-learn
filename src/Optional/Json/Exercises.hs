{-# LANGUAGE OverloadedStrings #-}

module Optional.Json.Exercises where

import Data.Aeson (FromJSON, eitherDecode)
import Data.Text (Text)

data Priority = Low | Normal | High
  deriving (Eq, Show)

instance FromJSON Priority where
  parseJSON = error "TODO: parseJSON Priority"

decodePriority :: Text -> Either String Priority
decodePriority = error "TODO: decodePriority"

