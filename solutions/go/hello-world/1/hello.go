package hello

const testVersion = 2

func HelloWorld(input string) string {
	name := input
	if name == "" {
		name = "World"
	}
	return "Hello, " + name + "!"
}