n = int(input())
now = 1

for i in range(1, n+1):
    now += i - 1
    now %= 10
    
    re, text = 0, ""

    while True:
        if re == i:
            break
        text += str((now + re) % 10)
        re += 1
    print(text)