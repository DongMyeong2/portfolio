lst = list(range(10))

n = int(input())
now = 1

for i in range(1, n+1):
    re, text = 0, ""
    while re < i:
        re += 1
        text += str(lst[-now])
        now += 1
        now %= 10
    print(text)