// Local PoC template — run: java poc.java
public class poc {
    static boolean check(String v) { return v.equals("expected"); }
    public static void main(String[] args) {
        System.out.println("vulnerable case: " + check("attacker-input"));
        System.out.println("control case: " + check("expected"));
    }
}
