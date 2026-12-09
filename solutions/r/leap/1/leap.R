leap <- function(year) {
    divisible <- function(num) {
        year %% num == 0
    }

    divisible(4) && (!divisible(100) || divisible(400))
}