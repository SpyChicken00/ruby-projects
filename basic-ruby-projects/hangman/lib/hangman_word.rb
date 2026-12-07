class HangmanWord
  def initialize(min = 5, max = 12)
    @secret_word = choose_word(min, max) #"great"
    @word_with_blanks = Array.new(@secret_word.length, "_") #[_, _, _, _, _]
  end

  def to_s
    get_word
  end

  def contains?(letter)
    @secret_word.include?(letter)
  end

  def num_of(letter)
    @secret_word.count(letter)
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

  def answer
    @secret_word
  end
   
  private

  def choose_word(min, max)
    words = []

    File.open("lib/google-10000-english.txt", "r") do |file|
      File.foreach(file) do |word|
         #print "GOT ", word
         word = word.chomp
         words.push(word) if (word.length >= min && word.length <= max)
      end
    end
    
    words.sample
  end

  def get_word
    @word_with_blanks.join(" ")
  end
end

# #simple debug tests
# word = HangmanWord.new
# p word.place_letter("g")
# p word.place_letter("r")
# p word.place_letter("e")
# p word.place_letter("a")
# p word.place_letter("x")
# p word.complete?
# puts word.place_letter("t")
# puts word
# p word.complete?

