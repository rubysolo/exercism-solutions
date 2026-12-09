function count_nucleotides(strand::AbstractString)
    counts = Dict('A' => 0,'T' => 0,'G' => 0,'C' => 0)

    for nucleotide in collect(strand)
        counts[nucleotide] = get(counts, nucleotide, 0) + 1
    end

    if length(collect(keys(counts))) > 4
        error("Invalid strand")
    end

    counts
end