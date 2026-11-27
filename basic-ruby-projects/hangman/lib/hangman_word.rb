#require_relative "google-10000-english.txt"

class HangmanWord
  def initialize
    #load and read in dictionary, choose random word and create new word object 
    #@dictionary = dictionaryfilereadin
    #create hangman word ->
    @secret_word = "great" #TODO replace great w/ random selected word  #[g, r, e, a, t]
    #@secret_word = choose_word(5, 12)
    @word_with_blanks = Array.new(@secret_word.length, "_") #[_, _, _, _, _]
  end

  def to_s
    get_word
  end

  def contains?(letter)
    @secret_word.include?(letter)
  end

  def place_letter(letter)
    @secret_word.split("").each_with_index do |secret_letter, i| 
      if letter == secret_letter
        @word_with_blanks[i] = letter
      end
    end
    get_word()
  end

  def complete?
    return true unless @word_with_blanks.include?("_")
    false
  end
   
  #private ##TODO MAKE PRIVATE AGAIN
  #
  #
  #load word dictionary
  def choose_word(min, max)
    #load word dictionary
    #dict = File.open("google-10000-english.txt", "r")
    #choose word between min max parameters
    #File.foreach(dict){|word| print "GOT", word}
  end

  def get_word
    @word_with_blanks.join(" ")
  end
end

#simple debug tests
word = HangmanWord.new
p word.place_letter("g")
p word.place_letter("r")
p word.place_letter("e")
p word.place_letter("a")
p word.place_letter("x")
p word.complete?
puts word.place_letter("t")
# p word.contains?("x")
puts word
p word.complete?
word.choose_word(5, 12)
