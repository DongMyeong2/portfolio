x = 0

while True:
    y = int(input())

    if y == 0:
        break
    
    if x < y:
        x = y
        
print(x)