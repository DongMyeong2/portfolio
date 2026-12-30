n = int(input())

result = list(range(1, n + 1))

for i in range (n, 0, -1):
    text = ""
    for j in range(i, 0, -1):
        text += str(result[-j])
    print(" " * (n-i) + text)