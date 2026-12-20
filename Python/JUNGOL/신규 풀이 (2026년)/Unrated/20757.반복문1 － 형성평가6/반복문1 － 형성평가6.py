result = 0

while True:
    x = int(input())

    if x == 0:
        break

    if x % 2 == 0:
        result += 1

print(result)