#!/usr/bin/env python3
"""Pack WARDNINE_SRC.BAS into a memory-lean WARDNINE.BAS for NASCOM/Grant
Searle Z80 BASIC 4.7b.

 * drops REM lines (jumps that land on them are re-pointed to the next line)
 * drops spaces outside string literals and DATA (BASIC stores spaces
   verbatim, so they cost RAM)
 * keeps a space between a digit and a following letter so nothing can be
   mis-read as an exponent (1E2)
 * checks every line fits the 72-character input buffer
 * estimates tokenized size, so you know it fits a 32K machine
 * writes CRLF line endings (what most serial terminals send)
"""
import re
import sys

KEYWORDS = (
    "END FOR NEXT DATA INPUT DIM READ LET GOTO RUN IF RESTORE GOSUB RETURN "
    "REM STOP OUT ON NULL WAIT DEF POKE DOKE SCREEN LINES CLS WIDTH MONITOR "
    "SET RESET PRINT CONT LIST CLEAR CLOAD CSAVE NEW TAB( TO FN SPC( THEN "
    "NOT STEP + - * / ^ AND OR > = < SGN INT ABS USR FRE INP POS SQR RND LOG "
    "EXP COS SIN TAN ATN PEEK DEEK POINT LEN STR$ VAL ASC CHR$ HEX$ BIN$ "
    "LEFT$ RIGHT$ MID$"
).split()
MAXLEN = 72


def split_line(line):
    num, body = line.split(" ", 1)
    return int(num), body


def strip_spaces(body):
    out = []
    i = 0
    in_data = False
    while i < len(body):
        c = body[i]
        if c == '"':
            j = body.find('"', i + 1)
            j = len(body) if j < 0 else j + 1
            out.append(body[i:j])
            i = j
            continue
        if in_data:
            if c == ":":
                in_data = False
            if c != " ":
                out.append(c)
            i += 1
            continue
        if body.startswith("DATA", i):
            in_data = True
            out.append("DATA")
            i += 4
            continue
        if c == " ":
            prev = out[-1][-1] if out else ""
            nxt = body[i + 1] if i + 1 < len(body) else ""
            if (prev.isdigit() or prev == ".") and nxt.isalpha():
                out.append(" ")
            i += 1
            continue
        out.append(c)
        i += 1
    return "".join(out)


def tokenized_size(body):
    n = 0
    i = 0
    raw = False
    while i < len(body):
        if body[i] == '"':
            j = body.find('"', i + 1)
            j = len(body) if j < 0 else j + 1
            n += j - i
            i = j
            continue
        if raw:
            n += 1
            i += 1
            continue
        for k in KEYWORDS:
            if body.startswith(k, i):
                n += 1
                i += len(k)
                if k in ("REM", "DATA"):
                    raw = True
                break
        else:
            n += 1
            i += 1
    return n + 5  # link pointer, line number, terminator


def main(src, dst):
    lines = [l.rstrip("\r\n") for l in open(src, encoding="ascii")]
    lines = [l for l in lines if l.strip()]
    parsed = [split_line(l) for l in lines]
    nums = [n for n, _ in parsed]
    assert nums == sorted(nums) and len(set(nums)) == len(nums), "bad order"

    # map each REM line to the next non-REM line
    redirect = {}
    keep = []
    pending = []
    keep_header = 2  # keep the first two REM lines as a title
    for n, body in parsed:
        if body.startswith("REM") and keep_header <= 0:
            pending.append(n)
            continue
        if body.startswith("REM"):
            keep_header -= 1
        for p in pending:
            redirect[p] = n
        pending = []
        keep.append((n, body))

    live = {n for n, _ in keep}

    def fix_targets(body):
        parts = re.split(r'("[^"]*"?)', body)
        for k, part in enumerate(parts):
            if part.startswith('"'):
                continue

            def repl(m):
                nums_ = [t.strip() for t in m.group(2).split(",")]
                new = []
                for t in nums_:
                    v = int(t)
                    v = redirect.get(v, v)
                    if v not in live:
                        sys.exit("missing jump target %d in: %s" % (v, body))
                    new.append(str(v))
                return m.group(1) + " " + ",".join(new)

            parts[k] = re.sub(r"(GOTO|GOSUB|THEN)\s*(\d+(?:\s*,\s*\d+)*)",
                              repl, part)
        return "".join(parts)

    out = []
    total = 0
    for n, body in keep:
        body = fix_targets(body)
        if not body.startswith("REM"):
            body = strip_spaces(body)
        text = "%d %s" % (n, body)
        if len(text) > MAXLEN:
            sys.exit("line too long (%d): %s" % (len(text), text))
        if "@" in body or "_" in body:
            sys.exit("'@' (cancel line) / '_' (rubout) cannot be pasted: %s" % text)
        total += tokenized_size(body)
        out.append(text)

    with open(dst, "w", encoding="ascii", newline="\r\n") as f:
        f.write("\n".join(out) + "\n")
    print("%s: %d lines, ~%d bytes tokenized" % (dst, len(out), total))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
