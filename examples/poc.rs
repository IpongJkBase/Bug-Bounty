// Local PoC template — run: rustc poc.rs && ./poc
fn check(v: &str) -> bool { v == "expected" }
fn main() {
    println!("vulnerable case: {}", check("attacker-input"));
    println!("control case: {}", check("expected"));
}
