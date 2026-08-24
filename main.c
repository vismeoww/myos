char *fb = (char *)0xb8000;

void draw(char s, int x, int y) {
  unsigned int loc = y * 80 + (x * 2);
  unsigned int loccol = y * 80 + (x * 2) + 1;
  fb[loc] = s;
  fb[loccol] = 0x28;
}

void init() {
  char *msg = "Hello World!";
  int i = 0;
  for (i = 0; i < 13; i++) {
    draw(msg[i], i , 0);
  }
}
int sum_of_three(int a, int b, int c) {
  init();
  return (a + b + c) * 2;
}
