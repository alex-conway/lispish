require 'json'

my_code = <<~CODE
[
  2,
  "test",
  2.1
]
CODE

program = JSON.parse(my_code)

def number?(form)
  form.is_a?(Integer) || form.is_a?(Float)
end

def atom?(form)
  number?(form) || form.is_a?(String)
end

def evaluate(form)
  return form if atom?(form)
end

puts evaluate(program[0])
puts evaluate(program[1])
puts evaluate(program[2])
