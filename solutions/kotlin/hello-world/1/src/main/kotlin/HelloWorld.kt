fun hello(name: String = "World"): String {
  if (name.trim().isEmpty()) {
    return greeting("World")
  }
  return greeting(name)
}

fun greeting(name: String): String {
  return "Hello, $name!"
}