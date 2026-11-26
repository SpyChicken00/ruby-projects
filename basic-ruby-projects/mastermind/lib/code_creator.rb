require_relative "secret_code"
require_relative "player"
class CodeCreator < Player
  attr_accessor :remaining_codes
  def initialize
    super("Computer")
    @all_codes = gen_all_combinations
    reset
  end

  #WIP choose randomly or always start with 11 22?
  def guess_num
    #p @remaining_codes.length
    if (@remaining_codes.length == 1296)
      return @remaining_codes.delete("1122") 
    end
    #@remaining_codes.shift #unsure if its better to draw randomly or from the first entry
    @remaining_codes.sample
    
  end

  #WIP - Currently guesses randomly until possible outcomes are gone (takes 8-10 turns), 
  # come up with way to make it more efficient or use better guessing algorithm -
  # separate guessing class with static method? 
  def consider(guess, feedback)
    digits = []
    #if no digits
    if (feedback.downcase == "0r0w")
      remove_set = Set.new
      guess_digits = guess.chars.uniq
      @remaining_codes.each do |code_string|
        guess_digits.each do |guess_digit|
          if code_string.include?(guess_digit)
            remove_set.add(code_string)
          end
        end
      end
      @remaining_codes = @remaining_codes - remove_set.to_a
    end
    #if all digits found
    if (["0r4w", "1r3w", "2r2w", "3r1w"].include?(feedback.downcase))
      digits = guess.chars.sort ## 1 1 2 2
      remove_set = Set.new
      @remaining_codes.each do |code_string|
        unless (code_string.chars.sort == digits)
          remove_set.add(code_string)
        end
      end
      @remaining_codes = @remaining_codes - remove_set.to_a
    end

    #default: remove impossible codes
    @remaining_codes.each do |code_string|
      code = SecretCode.new(code_string)
      unless (feedback.downcase == code.feedback(guess).downcase)
        @remaining_codes.delete(code_string)
      end
    end
    #DEBUG
    #p @remaining_codes.length
    #p @remaining_codes
  end

  def feedback(guess)
    #p "DEBUG == Code: #{@code_str}" # TODO REMOVE DEBUG WHEN FINISHED
    @secret_code.feedback(guess)
  end 

  def code_match?(guess)
    @secret_code.match?(guess)
  end

  def reset
    @secret_code = SecretCode.new(@all_codes.sample)
    @code_str = @secret_code.code
    @remaining_codes = @all_codes.clone
  end

  private

  def gen_all_combinations
    allCodes = []
    [1, 2, 3, 4, 5, 6].repeated_permutation(4) {|arr| allCodes.push(arr.join(""))}
    allCodes
  end
end