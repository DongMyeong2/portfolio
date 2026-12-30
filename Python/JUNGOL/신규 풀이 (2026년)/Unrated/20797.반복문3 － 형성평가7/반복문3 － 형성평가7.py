n = int(input())
num = 0

for i in range(1, n+1):
    for _ in range(i):
        num += 1
        print(num, end = " ")
    print()