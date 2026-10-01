/*
HOW TO RUN: swift reverse_string_words_in_sentence.swift
*/

func main() {
    let sentence = "I love Swift"
    print(sentence.split(separator: " ").reversed().joined(separator: " "))
}

main()
