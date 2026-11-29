module Main (main) where

import qualified Lesson01.Exercises as L01
import qualified Lesson02.Exercises as L02
import qualified Lesson03.Exercises as L03
import qualified Lesson04.Exercises as L04
import qualified Lesson05.Exercises as L05
import qualified Lesson06.Exercises as L06
import qualified Lesson07.Exercises as L07
import qualified Lesson08.Exercises as L08
import qualified Optional.Concurrency.Exercises as Concurrency
import qualified Optional.Json.Exercises as Json
import qualified Optional.ReaderT.Exercises as ReaderT
import qualified Data.Map as Map
import Test.Hspec

main :: IO ()
main = hspec $ do
  describe "Lesson 01" $ do
    it "greets a customer by name" $
      L01.greeting "Ada" `shouldBe` "Hello, Ada!"
    it "subtracts a whole percentage from an amount" $
      L01.applyDiscount 80 25 `shouldBe` 60
    it "offers free delivery at the threshold and above" $ do
      L01.isFreeDelivery 49.99 `shouldBe` False
      L01.isFreeDelivery 50 `shouldBe` True

  describe "Lesson 02" $ do
    it "recognises terminal order states" $ do
      L02.isTerminal L02.Shipped `shouldBe` True
      L02.isTerminal (L02.Cancelled "out of stock") `shouldBe` True
      L02.isTerminal L02.Pending `shouldBe` False
    it "renders a useful status message for each constructor" $ do
      L02.statusMessage L02.Paid `shouldBe` "Payment received"
      L02.statusMessage (L02.Cancelled "duplicate") `shouldBe` "Cancelled: duplicate"

  describe "Lesson 03" $ do
    it "provides a label for every delivery method" $ do
      L03.shippingLabel L03.Standard `shouldBe` "Standard delivery"
      L03.shippingLabel L03.Express `shouldBe` "Express delivery"
      L03.shippingLabel L03.Collect `shouldBe` "Collect in store"
    it "makes express deliveries highest priority" $ do
      L03.priorityFor L03.Standard `shouldBe` 1
      L03.priorityFor L03.Collect `shouldBe` 2
      L03.priorityFor L03.Express `shouldBe` 3

  describe "Lesson 04" $ do
    it "uses a supplied fallback for an empty list" $ do
      L04.firstOr "guest" [] `shouldBe` "guest"
      L04.firstOr "guest" ["Ada", "Grace"] `shouldBe` "Ada"
    it "compares statuses using equality" $ do
      L04.sameStatus L04.Open L04.Open `shouldBe` True
      L04.sameStatus L04.Open L04.Closed `shouldBe` False
    it "renders a customer-name instance" $
      L04.render (L04.CustomerName "Ada") `shouldBe` "Ada"

  describe "Lesson 05" $ do
    let orders = [L05.Order 19.5 True, L05.Order 10 False, L05.Order 30 True]
    it "selects totals only from paid orders" $
      L05.paidTotals orders `shouldBe` [19.5, 30]
    it "sums paid order totals" $
      L05.totalRevenue orders `shouldBe` 49.5
    it "normalises email addresses to lowercase" $
      L05.customerEmails ["ADA@EXAMPLE.COM", "Grace@Example.Com"]
        `shouldBe` ["ada@example.com", "grace@example.com"]

  describe "Lesson 06" $ do
    let emails = Map.fromList [(1, "ada@example.com")]
    it "returns an email only when the customer exists" $ do
      L06.findEmail 1 emails `shouldBe` Just "ada@example.com"
      L06.findEmail 2 emails `shouldBe` Nothing
    it "keeps valid quantities and explains invalid ones" $ do
      L06.validateQuantity 3 `shouldBe` Right 3
      L06.validateQuantity 0 `shouldBe` Left "Quantity must be positive"

  describe "Lesson 07" $
    it "formats startup output without performing IO" $
      L07.formatStartupMessage "checkout" 8080
        `shouldBe` "Starting checkout on port 8080"

  describe "Lesson 08" $ do
    it "allows checkout only for non-empty carts with valid payment" $ do
      L08.canCheckout (L08.Cart 2 True) `shouldBe` True
      L08.canCheckout (L08.Cart 0 True) `shouldBe` False
      L08.canCheckout (L08.Cart 1 False) `shouldBe` False
    it "produces a summary for an eligible cart" $
      L08.checkoutSummary (L08.Cart 2 True) `shouldBe` "Ready to checkout 2 items"

  describe "Optional ReaderT" $
    it "gets configuration at the effect boundary" $ do
      message <- ReaderT.runWithConfig (ReaderT.AppConfig "Acme") "Ada"
      message `shouldBe` "Welcome to Acme, Ada!"

  describe "Optional JSON" $ do
    it "decodes a valid priority" $
      Json.decodePriority "\"high\"" `shouldBe` Right Json.High
    it "rejects an unknown priority" $
      Json.decodePriority "\"urgent\"" `shouldSatisfy` isLeft

  describe "Optional concurrency" $
    it "runs independent checks and preserves input order" $ do
      results <- Concurrency.runChecks [pure True, pure False, pure True]
      results `shouldBe` [True, False, True]

isLeft :: Either a b -> Bool
isLeft (Left _) = True
isLeft (Right _) = False

