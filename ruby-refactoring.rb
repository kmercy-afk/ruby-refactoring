# --------------------------
# Method Definitions
# --------------------------

# Menu display method
def display_menu
    puts "Please select the process you wish to perform"
    puts "1: Enter evaluation points and comments"
    puts "2: Check the results so far"
    puts "3: Stop"
end

# Validates and returns a correct rating point
def get_valid_point
    puts "Please enter a rating on a scale of 1 to 5"
    point = gets.to_i

while point < 1 || point > 5
    puts "Please enter a value between 1 and 5"
    point = gets.to_i
end

return point
end

# Handles evaluation input and saving
def enter_evaluation
    point = get_valid_point

    puts "Enter your comments"
    comment = gets.chomp

    post = "point: #{point}   comment: #{comment}"

    File.open("data.txt", "a") do |file|
    file.puts(post)
end

    puts "Saved successfully!"
end

# Shows all saved results
def show_results
    puts "Results to date:"
    
    if File.exist?("data.txt")
    File.open("data.txt", "r") do |file|
        file.each_line do |line|
        puts line
    end
    end
else
    puts "No results found."
end
end


# --------------------------
# Main Program Loop
# --------------------------
while true
    display_menu
    num = gets.to_i

    case num
    when 1
    enter_evaluation
    when 2
    show_results
    when 3
    puts "Termination."
    break
else
    puts "Please enter 1 to 3"
end
end
