class HelloWorld {
    hello(name) {
        return "Hello, " + (name || "World") + "!"
    }
}

export default HelloWorld;