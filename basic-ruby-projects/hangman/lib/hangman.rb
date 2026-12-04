require_relative "hangman_word"

class Hangman
  def initialize(guesses = 5, word_min = 4, word_max = 8)
    @word_min = word_min
    @word_max = word_max
    @guess_max = guesses
    reset()
  end

  def start
    show_current
    print "Lets Play Sharkman! "
    game_loop
    play_again
  end

  private

  def reset()
    @word = HangmanWord.new(@word_min, @word_max)
    @guesses = @guess_max
    @guessed_letters = []
  end

  def game_loop
    #get user letter guess, add to array of guessed letters gets
    #if valid (not already guessed (guessed.include?(letter)) and the word contains the letter)
      #place the letter and get the new word
    #otherwise
      #decrease wrong guess counter and print current word again
    until (@word.complete? || @guesses == 0)
      #TODO add guessed letter tracker, continue/next loop if guess redundant letter
      #
      #sort array of letters and display already guessed letters 
      puts "Please guess a letter:"
      letter = gets.chomp[0].downcase
      next if @guessed_letters.include?(letter)
      @guessed_letters.push(letter)

      if @word.contains?(letter)
        puts "\n #{@word.place_letter(letter)}\n "
      else
        @guesses -= 1
        puts "\n========No #{letter.upcase}, #{@guesses} guesses left========\n"
      end
      show_current
    end

    @word.complete? ? win_game : lose_game
  end

  def win_game
    puts "You win! Congrats!!"
  end

  def lose_game
    puts "The shark got you! The word was '#{@word.answer}'..."
  end
  
  def show_current
    puts "\n#{shark}\n\n#{@word}\n\n#{@guessed_letters.sort.join(" ")}\n\n"
    puts "====~~~~===~~~===~~~===~~~~~~~~~~===~==~~~~~~~~~========"
  end

  def shark
    shark_string = "\\o/"
    @guesses.times do 
      shark_string += "~==~=~~"
    end
    shark_string += "_/|_"
  end

  def play_again
    puts "Do you want to play again? Y / N"
    input = gets.chomp.upcase
    if input == "Y"
      reset
      start
    end
  end
  
end