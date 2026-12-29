// Local PoC template — run: go run poc.go
package main

import "fmt"

func check(v string) bool { return v == "expected" }
func main() {
	fmt.Println("vulnerable case:", check("attacker-input"))
	fmt.Println("control case:", check("expected"))
}
