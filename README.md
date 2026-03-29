# Document Processing Pipeline (Haskell)

## Overview

This project implements a simple document processing pipeline in Haskell using functional programming principles. The program takes a document as input, processes it through several stages, and outputs the most important words along with a short summary.

---

## Functional Concepts Implemented

### 1. **Type Aliases**

Custom type aliases were used to improve readability and maintainability:

* `Document` for raw text input
* `DocWord` for individual words
* `WordCount` for `(word, count)` pairs

---

### 2. **Pure Functions**

All core functions (e.g., `tokenize`, `removeStopWords`, `countWords`) are pure:

* No side effects
* Same input always produces the same output

---

### 3. **Higher-Order Functions**

Used `filter` to remove stop words:

```haskell
removeStopWords = filter (`notElem` stopWords)
```

This demonstrates passing functions as arguments.

---

### 4. **Function Composition**

The pipeline is built using function composition:

```haskell
processDocument =
    getTopWords n
    . sortWordCounts
    . countWords
    . removeStopWords
    . tokenize
```

This allows a clean, declarative flow of data transformation.

---

### 5. **Recursion (Tail Recursion)**

Word counting is implemented using tail recursion with an accumulator:

* Ensures efficiency
* Avoids stack overflow for large inputs

---

### 6. **Immutability**

All data structures are immutable:

* No variables are modified in place
* New values are created at each step

---

### 7. **Pattern Matching**

Used in recursive functions like:

```haskell
updateCount word [] = [(word,1)]
updateCount word ((w,c):rest) = ...
```

---

## Extensions Added

### 1. **Sorted Output with Tie-Breaking**

Words are sorted by:

1. Frequency (descending)
2. Alphabetical order (for ties)

---

### 2. **Preview Output**

To improve readability:

* Only first 20 tokens are shown
* Only first 10 word counts are displayed

---

### 3. **Document Summary**

A simple summary is generated:

* Takes the top 5 most frequent words
* Outputs them as a short description

Example:

```
This document is about: programming functions other functional paradigm
```

---

### 4. **Formatted Console Output**

The program prints clearly labeled sections:

* Original document
* Tokenized words
* Filtered words
* Word counts
* Top words
* Summary

---

## Challenges Encountered

### 1. **Handling Punctuation**

Removing punctuation without merging words incorrectly required:

* Replacing punctuation with spaces instead of deleting it

---

### 2. **Efficient Word Counting**

Using a list for counting required:

* Careful recursive updates
* Trade-off between simplicity and performance
  (A `Map` would be more efficient but less instructional)

---

### 3. **Sorting Stability**

Ensuring consistent output required:

* Sorting by frequency AND alphabetically for ties

---

### 4. **Balancing Simplicity and Performance**

The implementation prioritizes:

* Readability
* Functional concepts

Over:

* Maximum performance

---

## How to Run

```bash
ghc Main.hs
./Main
```

---

## Future Improvements

* Use `Data.Map` for faster word counting
* Add support for multiple documents
* Implement TF-IDF for better keyword extraction
* Export results to a file

---

## Conclusion

This project demonstrates how functional programming concepts can be applied to real-world text processing tasks in a clean and modular way.
