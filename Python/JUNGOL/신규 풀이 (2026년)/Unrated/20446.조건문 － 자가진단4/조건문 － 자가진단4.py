height = float(input())

if height <= 50.80:
    print("Flyweight")
elif height <= 61.23:
    print("Lightweight")
elif height <= 72.57:
    print("Middleweight")
elif height <= 88.45:
    print("Cruiserweight")
else:
    print("Heavyweight")