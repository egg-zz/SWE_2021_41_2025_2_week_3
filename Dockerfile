FROM ubuntu:22.04

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
    def next_val(x):\n\
        sum = 0\n\
        while x > 0:\n\
            sum += (x%10)**2\n\
            x //= 10\n\
        return sum\n\

    happy = set()\n\
    while n != 1:\n\
        if n in happy:\n\
            return False\n\
        happy.add(n)\n\
        n = next_val(n)\n\
    return True\n\

print(isHappy(19))\n\
print(isHappy(2))\n\
"]