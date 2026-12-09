def ceil(a, b):
    return -(-a // b)

def multiples_of(number, limit):
    max_scale = ceil(limit, number)
    return [number * i for i in range(1, max_scale)]

def sum_of_multiples(limit, multiples):
    all_multiples = [multiples_of(n, limit) for n in multiples]
    flattened = set([n for ns in all_multiples for n in ns])
    return sum(flattened)
