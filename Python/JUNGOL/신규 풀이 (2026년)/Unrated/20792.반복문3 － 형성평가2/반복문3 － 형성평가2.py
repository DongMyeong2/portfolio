n = int(input())

if n % 3 == 0:
    for i in range(3, n+1, 3):
        print(i)
else:
    for i in range(2, n+1, 2):
        print(i)