n = int(input())

for i in range(n):
    text = ""
    for j in range(n-i, 0, -1):
        text += str(j)
    print(" " * i + text)