require_relative "hangman_word"

class Hangman
  def initialize
    @word = HangmanWord.new(4, 8)
    @guesses = 5 #decrease till 0, if 0 game over
  end

  def start
    #welcome message
    #start game loop
    #play again? start with just 1 round
    #word = HangmanWord.new
    p @word.place_letter("g")
    p @word.place_letter("a")
    p @word.place_letter("r")
    p @word.place_letter("e")
    p @word.place_letter("t")
    p @word.place_letter("s")
    p @word.complete?
    puts @word

    #get user letter guess, add to array of guessed letters gets
    #if valid (not already guessed (guessed.include?(letter)) and the word contains the letter)
      #place the letter and get the new word
    #otherwise
      #decrease wrong guess counter and print current word again
  end
  
end