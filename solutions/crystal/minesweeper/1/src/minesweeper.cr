class Minesweeper
  getter :board, :rows, :cols
  
  def initialize(input : Array(String))
    @rows = input.size
    @cols = (input[0]? || "").size
    @board = Hash(Int32, Hash(Int32, String)).new

    input.each_with_index do |row, row_index|
      row_hash = {} of Int32 => String
      row.split("").each_with_index do |cell, col_index|
        row_hash[col_index] = cell
      end
      board[row_index] = row_hash
    end
  end

  def annotate    
    (0..(rows-1)).map do |row_index|
      (0..(cols-1)).map do |col_index|
        state = board[row_index][col_index]
        if state == "*"
          "*"
        else
          count = neighbors(row_index, col_index).select { |c| c == "*" }.size
          count == 0 ? " " : count.to_s
        end
      end.join("")
    end
  end

  def neighbors(row, col)
    rmin = [row-1, 0].max
    rmax = [row+1, rows-1].min
    cmin = [col-1, 0].max
    cmax = [col+1, cols-1].min

    (rmin..rmax).flat_map do |row_index|
      (cmin..cmax).map do |col_index|
        if row_index == row && col_index == col
          "self"
        else
          board[row_index][col_index]
        end
      end
    end
  end
end
