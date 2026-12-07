require_relative "hangman_word"

class Hangman
  def initialize(guesses = 5, word_min = 4, word_max = 8)
    @word_min = word_min
    @word_max = word_max
    @guess_max = guesses
    reset()
  end

  def start
    load_save?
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
    until (@word.complete? || @guesses == 0)
      letter = get_letter
      next if letter == "save"
      next if @guessed_letters.include?(letter)
      @guessed_letters.push(letter)

      if @word.contains?(letter)
        count = @word.num_of(letter)
        @word.place_letter(letter)
        puts "\n=======There's #{count} #{letter.upcase}#{"'s" if count > 1}!========\n"
      else
        @guesses -= 1
        puts "\n========No #{letter.upcase}, #{@guesses} guesses left========\n"
      end
      show_current
    end

    @word.complete? ? win_game : lose_game
  end

  def get_letter
    puts "Please guess a letter:"
    input = gets.chomp.downcase
    # save if input == "save"
    # input[0]
    input == "save" ? save : input[0]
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



  def save 
    #create a string with all relevant info for running game
    #save string to a file, overwrite current file
    puts "Saving Game..."
    return "save" #DONT DELETE THIS LINE
  end

  def load_save?
    #load save file and continue playing game
    puts "Do you want to load the last saved game? Y / N"
    input = gets.chomp.upcase
    if input == "Y"
      puts "Loading previous game..."
      #TODO figure out load game from file functionality
    end
    puts "Hint: type 'save' at any time to save the game!"
  end
  
end