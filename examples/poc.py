# Local PoC template — run: python3 poc.py
def check(value):
    return value == 'expected'

print('vulnerable case:', check('attacker-input'))
print('control case:', check('expected'))
