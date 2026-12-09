public class HelloWorld {
    public static String hello() {
        return hello("World");
    }

    public static String hello(String name) {
        if (name == null || name.isEmpty()) {
            name = "World";
        }
        return "Hello, " + name + "!";
    }
}