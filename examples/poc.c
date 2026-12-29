/* Local PoC template — run: cc poc.c -o poc && ./poc */
#include <stdio.h>
#include <string.h>
static int check(const char *v) { return strcmp(v, "expected") == 0; }
int main(void) {
    printf("vulnerable case: %d\n", check("attacker-input"));
    printf("control case: %d\n", check("expected"));
    return 0;
}
