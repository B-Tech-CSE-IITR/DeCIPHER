/*
 * FEATURE : Basic if / else branching
 * INPUTS  : x  — symbolic signed byte via argv[1][0]
 * OUTPUT  : return value encodes the three-way sign classification
 *
 * KLEE checks:
 *   - return-code equality for every symbolic x in [-128, 127]
 *   - three distinct paths: (x>0), (x<0), (x==0)
 *
 * At -O2 the compiler may collapse the branches into a SELECT / CMOV;
 * revng must recover the correct conditional expression in both forms.
 */

static int classify(int x)
{
    if (x > 0)  return  1;
    if (x < 0)  return -1;
    return 0;
}

int main(int argc, char **argv)
{
    int x = (argc > 1) ? (int)(signed char)argv[1][0] : 0;
    return classify(x);
}
