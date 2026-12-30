n = int(input())

for i in range(1, n+1):
    text = ""
    for j in range(1, i+1):
        text += str(j)
    print(" " * (n - i) + text)