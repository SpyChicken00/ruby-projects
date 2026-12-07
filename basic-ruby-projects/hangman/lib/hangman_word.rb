require "json"
class HangmanWord
  def initialize(min = 5, max = 12, word: nil, blanks: nil)
    @secret_word = word ? word : choose_word(min, max) #"great"
    @word_with_blanks = blanks ? blanks : Array.new(@secret_word.length, "_") #[_, _, _, _, _]
  end

  def to_json
    #save the variables we need to hashes with a specific name
    JSON.dump({
      :secret_word => @secret_word,
      :word_with_blanks => @word_with_blanks
    })
  end

  def self.from_json(string)
    #load the json string and grab the value of each hash key
    #use those values to construct a new object
    data = JSON.load(string)
    self.new(word: data["secret_word"], blanks: data["word_with_blanks"])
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
# puts word.answer
# json_str = word.to_json
# puts json_str
# word = HangmanWord.from_json(json_str)
# puts word.answer


# p word.place_letter("g")
# p word.place_letter("r")
# p word.place_letter("e")
# p word.place_letter("a")
# p word.place_letter("x")
# p word.complete?
# puts word.place_letter("t")
# puts word
# p word.complete?



