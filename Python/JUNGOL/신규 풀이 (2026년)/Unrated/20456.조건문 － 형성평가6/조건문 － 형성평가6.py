subject = input()

if subject in ("math", "science"):
    print("STEM")
elif subject in ("english", "japanese"):
    print("LANGUAGE")
else:
    print("OTHER")