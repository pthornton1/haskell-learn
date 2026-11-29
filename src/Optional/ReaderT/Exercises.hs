module Optional.ReaderT.Exercises where

import Control.Monad.Reader (ReaderT, ask, runReaderT)

data AppConfig = AppConfig {companyName :: String}
  deriving (Eq, Show)

welcomeMessage :: AppConfig -> String -> String
welcomeMessage = error "TODO: welcomeMessage"

runWelcome :: String -> ReaderT AppConfig IO String
runWelcome customer = do
  config <- ask
  pure (welcomeMessage config customer)

runWithConfig :: AppConfig -> String -> IO String
runWithConfig config customer = runReaderT (runWelcome customer) config

