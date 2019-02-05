class Card
  def initialize(number, symbol, shading, colors)
    @number = number.to_s
    @symbol = symbol.to_s
    @shade = shading.to_s
    @color = colors.to_s
    @object
  end

  def number
    @number
  end

  def symbol
    @symbol
  end

  def shade
    @shade
  end

  def color
    @color
  end

  def produce_object
    case @symbol
    when "diamond"
      case @shade
      when "solid"
        @object = "♦"
      when "striped"
        @object = "⬙"
      when "open"
        @object = "◇"
      end
    when "squiggle"
      case @shade
      when "solid"
        @object = "■"
      when "striped"
        @object = "⬓"
      when "open"
        @object = "□"
      end
    when "oval"
      case @shade
      when "solid"
        @object = "●"
      when "striped"
        @object = "◒"
      when "open"
        @object = "○"
      end
    else
      @object = "error"
    end
  end

  def to_s
    self.produce_object
    #@number.to_s + ' ' + @symbol.to_s + ' ' + @shade.to_s + ' ' + @color.to_s + @object.to_s
    String output = ""
    _number = @number.to_i
    while _number > 0
      output += @object + " "
      _number -= 1
    end
    case @color
    when "red"
      output = "\033[91m#{output}\033[00m"
    when "green"
      output = "\033[92m#{output}\033[00m"
    when "purple"
      output = "\033[95m#{output}\033[00m"
    end
  end

  def set?(card_b, card_c)
    isSet = true
    #assume it's a set until proven otherwise
    isSet &= ((@number == card_b.number && card_b.number == card_c.number) || (@number != card_b.number && card_b.number != card_c.number && @number != card_c.number))
    isSet &= ((@symbol == card_b.symbol && card_b.symbol == card_c.symbol) || (@symbol != card_b.symbol && card_b.symbol != card_c.symbol && @symbol != card_c.symbol))
    isSet &= ((@shade == card_b.shade && card_b.shade == card_c.shade) || (@shade != card_b.shade && card_b.shade != card_c.shade && @shade != card_c.shade))
    isSet &= ((@color == card_b.color && card_b.color == card_c.color) || (@color != card_b.color && card_b.color != card_c.color && @color != card_c.color))
    return isSet
  end

  #looks at an array of cards and determines if there is a set among them
  def self.set_available?(cards_array)
    possible_set = false
    for i in 0..cards_array.size - 1
      if cards_array[i] != ""
        for k in 0..cards_array.size - 1
          if cards_array[k] != ""
            if k != i
              for m in 0..cards_array.size - 1
                if cards_array[m] != ""
                  if m != k && m != i
                    if (!cards_array[i].nil? && !cards_array[k].nil? && !cards_array[m].nil?)
                      if cards_array[i].set?(cards_array[k], cards_array[m])
                        possible_set = true
                        return possible_set
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
    return possible_set
  end
end
