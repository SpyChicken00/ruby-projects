require_relative "hangman_word"

class Hangman
  def initialize
    reset
  end

  def start
    status
    puts "Lets Play Sharkman! Please guess a letter:"
    game_loop
    play_again
  end

  private

  def reset 
    @word = HangmanWord.new(4, 8)
    @guesses = 5
    @guessed_letters.clear
  end

  def game_loop
    #get user letter guess, add to array of guessed letters gets
    #if valid (not already guessed (guessed.include?(letter)) and the word contains the letter)
      #place the letter and get the new word
    #otherwise
      #decrease wrong guess counter and print current word again
    until (@word.complete? || @guesses == 0)
      #TODO add guessed letter tracker, continue/next loop if guess redundant letter
      letter = gets.chomp[0].downcase
      if @word.contains?(letter)
        puts "\n #{@word.place_letter(letter)}"
        puts ""
      else
        @guesses -= 1
        puts "===No #{letter.upcase}====\n"
        status
        #p "#{@guesses} guesses left"
      end
    end
    @word.complete? ? win_game : lose_game
  end

  def win_game
    puts "You win! Congrats!!"
  end

  def lose_game
    puts "The shark got you! The word was '#{@word.answer}'..."
  end
  
  def status
    puts "#{@word}\n\n#{shark}\n\n"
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