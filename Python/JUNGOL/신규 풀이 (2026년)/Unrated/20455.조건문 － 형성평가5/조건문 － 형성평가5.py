height = int(input())
age = int(input())

if height >= 140 and age >= 10:
    print("RIDE")
elif height >= 140 or age >= 10:
    print("WITH ADULT")
else:
    print("WAIT")