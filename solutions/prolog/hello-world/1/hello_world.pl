hello_world('Hello World!').
hello_world(Name, Greeting) :-
    atom_concat('Hello ', Name, Temp),
    atom_concat(Temp, '!', Greeting).