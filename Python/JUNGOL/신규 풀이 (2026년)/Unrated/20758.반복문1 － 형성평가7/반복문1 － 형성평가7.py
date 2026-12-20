func = {"A": "ADD", "B": "BACK", "C": "COPY", "D": "DELETE", "E": "EXIT"}

while True:
    text = input()

    if text == 'E':
        print(func[text])
        break

    if text not in func.keys():
        print("NONE")
    else:
        print(func[text])