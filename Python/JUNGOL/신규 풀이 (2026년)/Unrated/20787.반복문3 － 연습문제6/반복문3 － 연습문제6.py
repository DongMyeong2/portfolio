text = input().split(" ")

a, b = int(text[0]), int(text[1])

for i in range(1, 10):
    for j in range(a, b+1):
        print(f"{j} * {i} = {i * j}", end = "   ")
    print()