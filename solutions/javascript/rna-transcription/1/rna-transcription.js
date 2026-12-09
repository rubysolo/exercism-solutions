export default class Transcriptor {
    constructor() {
        this.translation = {
            'C': 'G',
            'G': 'C',
            'T': 'A',
            'A': 'U',
        };
    }

    toRna(strand) {
        let translate = nucleotide => {
            let replacement = this.translation[nucleotide]
            if (!replacement) {
                throw new Error('Invalid input DNA.');
            }

            return replacement;
        }

        return strand.split('').map(translate).join('');
    }
}