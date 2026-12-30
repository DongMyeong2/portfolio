N = int(input())

if N % 2 == 0:
    for n in range(1, N+1):
        print(n)
else:
    for n in range(N, 0, -1):
        print(n)