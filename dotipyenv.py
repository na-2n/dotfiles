from math import *

def degcurry(f):
    return lambda x: f(radians(x))

def degcurry2(f):
    return lambda x: f(radians(x)) ** 2

def degcurry_ret(f):
    return lambda x: degrees(f(x))

sind = degcurry(sin)
cosd = degcurry(cos)
tand = degcurry(tan)

sin2d = degcurry2(sin)
cos2d = degcurry2(cos)
tan2d = degcurry2(tan)

asind = degcurry_ret(asin)
acosd = degcurry_ret(acos)
atand = degcurry_ret(atan)

rad = radians
deg = degrees

def div(x: float, y: float) -> float:
    return x / y

def r_parallel(a: float, b: float, *args) -> float:
    if len(args) == 0:
        return (a*b)/(a+b)
    else:
        x = r_parallel(a, b)
        y = r_parallel(*args) if len(args) > 1 else args[0]

        return (x*y)/(x+y)

