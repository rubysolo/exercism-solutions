function bob(stimulus::AbstractString)
    categorize(stimulus) |> respond
end

function categorize(stimulus::AbstractString)
    if is_yelling(stimulus)
        return :yelling
    elseif is_question(stimulus)
        return :question
    elseif is_silence(stimulus)
        return :silence
    end
    return :misc
end

function is_yelling(stimulus::AbstractString)
    return ismatch(r"[A-Z]", stimulus) && uppercase(stimulus) == stimulus
end

function is_question(stimulus::AbstractString)
    return ismatch(r"\?\s*$", stimulus)
end

function is_silence(stimulus::AbstractString)
    return length(strip(stimulus)) == 0
end

function respond(category)
    Dict(
        :misc => "Whatever.",
        :question => "Sure.",
        :silence => "Fine. Be that way!",
        :yelling => "Whoa, chill out!"
    )[category]
end