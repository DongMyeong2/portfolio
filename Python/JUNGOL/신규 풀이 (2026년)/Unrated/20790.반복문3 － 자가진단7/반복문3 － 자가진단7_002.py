n = int(input())
num = 9

for i in range(1, n + 1):
    for _ in range(i):
        print(num, end="")
        num = (num - 1) % 10
    print()