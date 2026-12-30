positive = 0
negative = 0

while True:
    n = int(input())

    if n == 0:
        break
    elif n > 0:
        positive += n
    else:
        negative += n

print(positive)
print(negative)