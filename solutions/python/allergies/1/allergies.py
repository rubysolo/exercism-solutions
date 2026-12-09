class Allergies(object):

    def __init__(self, score):
        self.score = score
        self.allergens = [
            'eggs',
            'peanuts',
            'shellfish',
            'strawberries',
            'tomatoes',
            'chocolate',
            'pollen',
            'cats']

    def is_allergic_to(self, item):
        offset = self.allergens.index(item)
        if offset is None:
            return False
        else:
            mask = 1 << offset
            return (self.score & mask) > 0

    @property
    def lst(self):
        return [a for a in self.allergens if self.is_allergic_to(a)]
