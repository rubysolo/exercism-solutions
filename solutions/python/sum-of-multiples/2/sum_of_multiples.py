def multiples_of(number, limit):
    return [num for num in range(number, limit, number)]


def sum_of_multiples(limit, multiples):
    all_multiples = [multiples_of(n, limit) for n in multiples]
    flattened = set([n for ns in all_multiples for n in ns])
    return sum(flattened)
