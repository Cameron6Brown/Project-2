-- ============================================
-- Full Document Processing Pipeline
-- ============================================

-- Required imports
import Data.Char (toLower, isAlphaNum)
import Data.List (sortBy)
import Data.Ord (comparing)

-- ============================================
-- Type Definitions
-- ============================================

type Document = String
type DocWord = String
type WordCount = (DocWord, Int)

-- ============================================
-- Step 1: Tokenization
-- ============================================

tokenize :: Document -> [DocWord]
tokenize doc =
    let lowerText = map toLower doc
        noPunct   = map replacePunct lowerText
    in words noPunct

replacePunct :: Char -> Char
replacePunct c
    | isAlphaNum c = c
    | otherwise    = ' '

-- ============================================
-- Step 2: Stop Word Filtering
-- ============================================

stopWords :: [DocWord]
stopWords =
    ["a","an","the","and","or","but","in","on","at","to",
     "for","with","by","about","as","of","from","that","this",
     "is","are","was","were","be","been","being","have","has",
     "had","do","does","did","will","would","shall","should",
     "can","could","may","might","must","it","its","they",
     "them","their","he","him","his","she","her","we","us","i"]

removeStopWords :: [DocWord] -> [DocWord]
removeStopWords = filter (`notElem` stopWords)

-- ============================================
-- Step 3: Word Counting (Tail Recursion)
-- ============================================

countWords :: [DocWord] -> [WordCount]
countWords wordsList = helper wordsList []
  where
    helper [] acc = acc
    helper (w:ws) acc = helper ws (updateCount w acc)

updateCount :: DocWord -> [WordCount] -> [WordCount]
updateCount word [] = [(word,1)]
updateCount word ((w,c):rest)
    | word == w = (w,c+1):rest
    | otherwise = (w,c):updateCount word rest

-- ============================================
-- Step 4: Sorting & Pipeline
-- ============================================

-- Sort by frequency (descending), then alphabetically for ties
sortWordCounts :: [WordCount] -> [WordCount]
sortWordCounts =
    sortBy (\(w1,c1) (w2,c2) ->
        compare c2 c1 <> compare w1 w2)

getTopWords :: Int -> [WordCount] -> [DocWord]
getTopWords n = map fst . take n

processDocument :: Int -> Document -> [DocWord]
processDocument n =
    getTopWords n
    . sortWordCounts
    . countWords
    . removeStopWords
    . tokenize

-- ============================================
-- Step 5: Sample Document
-- ============================================

sampleDoc :: Document
sampleDoc = "Functional programming is a programming paradigm where programs \
            \are constructed by applying and composing functions. It is a \
            \declarative programming paradigm in which function definitions \
            \are trees of expressions that map values to other values, rather \
            \than a sequence of imperative statements which update the running \
            \state of the program. In functional programming, functions are \
            \treated as first-class citizens, meaning that they can be bound to \
            \names, passed as arguments, and returned from other functions, just \
            \as any other data type can."

-- ============================================
-- Helper for Pretty Output
-- ============================================

takeN :: Int -> [a] -> [a]
takeN = take

-- ============================================
-- Main (Formatted Output)
-- ============================================

main :: IO ()
main = do
    putStrLn "Document Processing Pipeline Example"
    putStrLn "------------------------------------"

    -- Original
    putStrLn "Original document:"
    putStrLn sampleDoc

    -- Tokenization
    let tokens = tokenize sampleDoc
    putStrLn "\nTokenized words (first 20):"
    print (takeN 20 tokens)

    -- Stop word removal
    let filtered = removeStopWords tokens
    putStrLn "\nAfter removing stop words (first 20):"
    print (takeN 20 filtered)

    -- Word counts
    let counts = sortWordCounts (countWords filtered)
    putStrLn "\nWord counts (first 10):"
    print (takeN 10 counts)

    -- Top words
    let top10 = getTopWords 10 counts
    putStrLn "\nTop 10 most important words:"
    print top10

    -- Summary
    putStrLn "\nDocument summary:"
    putStrLn ("This document is about: " ++ unwords (take 5 top10))