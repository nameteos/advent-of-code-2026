class FileReader
  def initialize(path)
    @path = path
  end

  def asArray
    lines = []
    File.foreach(@path) { |x| lines << x }

    return lines   
  end

  def asColumnArray
    lines = []
    File.foreach(@path).with_index do |line, index|
        lines[index] = []
        line.each_char do |char|
            lines[index] << char
        end
    end

    return lines
  end
end
