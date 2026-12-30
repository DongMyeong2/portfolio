odd = 0
even = 0

while True:
    n = int(input())

    if n == 0:
        break
    elif n % 2 == 0:
        even += n
    else:
        odd += n

print(f"odd : {odd}")
print(f"even : {even}")