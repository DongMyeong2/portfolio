text = input().split(" ")

a, b = int(text[0]), int(text[1])

for i in range(a, b+1):
    for j in range(1, 10):
        print(f"{i} * {j} = {i * j}")
    print()