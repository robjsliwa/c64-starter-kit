#include <c64.h>
#include <conio.h>
#include <stdint.h>

static void wait_vblank(void) {
    volatile uint16_t i;
    for (i = 0; i < 8000; ++i) { }
}

void main(void) {
    bordercolor(COLOR_BLUE);
    bgcolor(COLOR_BLACK);
    clrscr();

    cputsxy(2, 2, "MY C64 GAME (cc65)");
    cputsxy(2, 4, "WASD to change border");
    cputsxy(2, 5, "Q to quit");

    while (1) {
        if (kbhit()) {
            char ch = cgetc();
            if (ch == 'q' || ch == 'Q') break;
            if (ch == 'a' || ch == 'A') bordercolor(COLOR_RED);
            if (ch == 'd' || ch == 'D') bordercolor(COLOR_GREEN);
            if (ch == 'w' || ch == 'W') bordercolor(COLOR_YELLOW);
            if (ch == 's' || ch == 'S') bordercolor(COLOR_CYAN);
        }
        wait_vblank();
    }

    bordercolor(COLOR_BLACK);
    clrscr();
}