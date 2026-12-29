# Local PoC template — run: ruby poc.rb
def check(v)
  v == 'expected'
end
puts "vulnerable case: #{check('attacker-input')}"
puts "control case: #{check('expected')}"
