pub fn hello(name: Option<&str>) -> String {
    let t = match name {
      Some(person) => person,
      _            => "World",
    };
    return format!("Hello, {}!", t);
}