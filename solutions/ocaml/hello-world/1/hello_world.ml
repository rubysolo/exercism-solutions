let greeting name =
  Printf.sprintf "Hello, %s!" name

let greet subject =
  match subject with 
      | None       -> greeting "World"
      | Some(name) -> greeting name