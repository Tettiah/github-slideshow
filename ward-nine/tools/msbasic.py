#!/usr/bin/env python3
"""A small MS BASIC 4.7 (NASCOM / Grant Searle) interpreter, for testing.

It is not an emulator: it implements the subset of the dialect that
WARDNINE.BAS uses, with the dialect's sharp edges reproduced on purpose:

 * keywords are crunched anywhere outside strings/REM/DATA, so spaceless
   code (as produced by pack.py) parses exactly as the ROM would see it
 * only the first two characters of a variable name are significant
 * FOR loops always run their body at least once; FOR on a variable that
   is already looping discards the old loop; RETURN drops inner loops
 * MID$/LEFT$/ASC/array bounds/ON raise ?FC / ?BS errors like the ROM
 * IF without a true condition skips the rest of the physical line

Usage:  python3 msbasic.py PROGRAM.BAS [inputs.txt]
Input lines come from the file (one per INPUT), then stdin.
"""
import math
import random
import sys

KEYWORDS = (
    "END FOR NEXT DATA INPUT DIM READ LET GOTO RUN IF RESTORE GOSUB RETURN "
    "REM STOP OUT ON NULL WAIT DEF POKE DOKE SCREEN LINES CLS WIDTH MONITOR "
    "SET RESET PRINT CONT LIST CLEAR CLOAD CSAVE NEW TAB( TO FN SPC( THEN "
    "NOT STEP + - * / ^ AND OR > = < SGN INT ABS USR FRE INP POS SQR RND LOG "
    "EXP COS SIN TAN ATN PEEK DEEK POINT LEN STR$ VAL ASC CHR$ HEX$ BIN$ "
    "LEFT$ RIGHT$ MID$"
).split()
OPS = set("+-*/^><=")


class BasicError(Exception):
    pass


class Kw(str):
    """A crunched keyword token."""


def crunch(text):
    toks = []
    i = 0
    raw = None
    while i < len(text):
        c = text[i]
        if raw == "REM":
            toks.append(("rem", text[i:]))
            break
        if raw == "DATA":
            j = i
            while j < len(text) and text[j] != ":":
                if text[j] == '"':
                    j = text.find('"', j + 1) + 1 or len(text)
                else:
                    j += 1
            toks.append(("data", text[i:j]))
            i = j
            raw = None
            continue
        if c == '"':
            j = text.find('"', i + 1)
            j = len(text) if j < 0 else j
            toks.append(("str", text[i + 1:j]))
            i = j + 1
            continue
        if c == " ":
            i += 1
            continue
        for k in KEYWORDS:
            if text.startswith(k, i):
                toks.append(("kw", k))
                i += len(k)
                if k in ("REM", "DATA"):
                    raw = k
                break
        else:
            if c.isdigit() or c == ".":
                j = i
                while j < len(text) and (text[j].isdigit() or text[j] == "."
                                         or text[j] == " "):
                    j += 1
                if j < len(text) and text[j] == "E":
                    j += 1
                    if j < len(text) and text[j] in "+-":
                        j += 1
                    while j < len(text) and text[j].isdigit():
                        j += 1
                toks.append(("num", float(text[i:j].replace(" ", "")
                                          .rstrip("E") or 0)))
                i = j
            elif c.isalpha():
                j = i
                while j < len(text) and text[j].isalnum():
                    # a keyword starting here ends the name (it was crunched)
                    if j > i and any(text.startswith(k, j) for k in KEYWORDS
                                     if k[0].isalpha()):
                        break
                    j += 1
                name = text[i:j]
                if j < len(text) and text[j] == "$":
                    name += "$"
                    j += 1
                toks.append(("var", name))
                i = j
            else:
                toks.append(("p", c))
                i += 1
    return toks


def vkey(name):
    s = name.endswith("$")
    base = name[:-1] if s else name
    return base[:2] + ("$" if s else "")


class Basic:
    def __init__(self, src, inputs=None, seed=1, echo=True, max_steps=10**8):
        self.lines = {}
        for raw in src.splitlines():
            raw = raw.rstrip("\r\n")
            if not raw.strip():
                continue
            num, body = raw.split(" ", 1) if " " in raw else (raw, "")
            if not num.isdigit():
                num_end = 0
                while raw[num_end].isdigit():
                    num_end += 1
                num, body = raw[:num_end], raw[num_end:]
            self.lines[int(num)] = crunch(body)
        self.order = sorted(self.lines)
        self.index = {n: i for i, n in enumerate(self.order)}
        self.inputs = list(inputs or [])
        self.scripted = inputs is not None
        self.rng = random.Random(seed)
        self.echo = echo
        self.out = []
        self.col = 0
        self.max_steps = max_steps
        self.reset()

    def reset(self):
        self.vars = {}
        self.arrays = {}
        self.stack = []
        self.data = []
        for n in self.order:
            for t in self.lines[n]:
                if t[0] == "data":
                    self.data.extend(self.split_data(t[1]))
        self.dptr = 0

    @staticmethod
    def split_data(s):
        items = []
        cur = ""
        inq = False
        quoted = False
        for c in s:
            if c == '"':
                inq = not inq
                quoted = True
                continue
            if c == "," and not inq:
                items.append((cur, quoted))
                cur = ""
                quoted = False
                continue
            cur += c
        items.append((cur, quoted))
        return [(v if q else v.strip()) for v, q in items]

    # ---------------- output ----------------
    def write(self, s):
        self.out.append(s)
        if self.echo:
            sys.stdout.write(s)
        if "\n" in s:
            self.col = len(s) - s.rfind("\n") - 1
        else:
            self.col += len(s)

    # ---------------- expressions ----------------
    def peek(self):
        return self.toks[self.p] if self.p < len(self.toks) else (None, None)

    def take(self):
        t = self.peek()
        self.p += 1
        return t

    def expect(self, kind, val=None):
        t = self.take()
        if t[0] != kind or (val is not None and t[1] != val):
            raise BasicError("?SN Error (expected %s %s, got %s)" %
                             (kind, val, t))
        return t

    def is_(self, kind, val=None):
        t = self.peek()
        return t[0] == kind and (val is None or t[1] == val)

    def expr(self):
        return self.e_or()

    def e_or(self):
        a = self.e_and()
        while self.is_("kw", "OR"):
            self.take()
            b = self.e_and()
            a = float(int(a) | int(b))
        return a

    def e_and(self):
        a = self.e_not()
        while self.is_("kw", "AND"):
            self.take()
            b = self.e_not()
            a = float(int(a) & int(b))
        return a

    def e_not(self):
        if self.is_("kw", "NOT"):
            self.take()
            return float(~int(self.e_not()))
        return self.e_rel()

    def e_rel(self):
        a = self.e_add()
        while self.is_("kw", "=") or self.is_("kw", "<") or self.is_("kw", ">"):
            op = self.take()[1]
            if self.is_("kw", "=") or self.is_("kw", ">"):
                op += self.take()[1]
            b = self.e_add()
            if isinstance(a, str) != isinstance(b, str):
                raise BasicError("?TM Error")
            r = {"=": a == b, "<": a < b, ">": a > b, "<>": a != b,
                 "<=": a <= b, ">=": a >= b, "=<": a <= b, "=>": a >= b}
            if op not in r:
                raise BasicError("?SN Error (op %s)" % op)
            a = -1.0 if r[op] else 0.0
        return a

    def e_add(self):
        a = self.e_mul()
        while self.is_("kw", "+") or self.is_("kw", "-"):
            op = self.take()[1]
            b = self.e_mul()
            if op == "+":
                if isinstance(a, str) != isinstance(b, str):
                    raise BasicError("?TM Error")
                a = a + b
                if isinstance(a, str) and len(a) > 255:
                    raise BasicError("?LS Error")
            else:
                self.num(a)
                self.num(b)
                a = a - b
        return a

    def e_mul(self):
        a = self.e_pow()
        while self.is_("kw", "*") or self.is_("kw", "/"):
            op = self.take()[1]
            b = self.e_pow()
            self.num(a)
            self.num(b)
            if op == "*":
                a = a * b
            else:
                if b == 0:
                    raise BasicError("?/0 Error")
                a = a / b
        return a

    def e_pow(self):
        a = self.e_unary()
        while self.is_("kw", "^"):
            self.take()
            a = a ** self.e_unary()
        return a

    def e_unary(self):
        if self.is_("kw", "-"):
            self.take()
            return -self.num(self.e_unary())
        if self.is_("kw", "+"):
            self.take()
            return self.e_unary()
        return self.atom()

    @staticmethod
    def num(v):
        if isinstance(v, str):
            raise BasicError("?TM Error")
        return v

    @staticmethod
    def st(v):
        if not isinstance(v, str):
            raise BasicError("?TM Error")
        return v

    def args(self, n):
        self.expect("p", "(")
        out = [self.expr()]
        while self.is_("p", ","):
            self.take()
            out.append(self.expr())
        self.expect("p", ")")
        if isinstance(n, int) and len(out) != n:
            raise BasicError("?SN Error (args)")
        return out

    def byte(self, v):
        v = int(self.num(v))
        if v < 0 or v > 255:
            raise BasicError("?FC Error")
        return v

    def atom(self):
        kind, val = self.take()
        if kind == "num":
            return val
        if kind == "str":
            return val
        if kind == "p" and val == "(":
            v = self.expr()
            self.expect("p", ")")
            return v
        if kind == "var":
            return self.getvar(val)
        if kind == "kw":
            if val == "LEN":
                return float(len(self.st(self.args(1)[0])))
            if val == "VAL":
                s = self.st(self.args(1)[0]).strip()
                j = 0
                while j < len(s) and (s[j].isdigit() or s[j] in ".-+" and j == 0
                                      or s[j] == "."):
                    j += 1
                try:
                    return float(s[:j]) if j else 0.0
                except ValueError:
                    return 0.0
            if val == "STR$":
                return self.fmt(self.num(self.args(1)[0])).rstrip()
            if val == "CHR$":
                return chr(self.byte(self.args(1)[0]))
            if val == "ASC":
                s = self.st(self.args(1)[0])
                if not s:
                    raise BasicError("?FC Error (ASC of empty)")
                return float(ord(s[0]))
            if val == "INT":
                return float(math.floor(self.num(self.args(1)[0])))
            if val == "ABS":
                return abs(self.num(self.args(1)[0]))
            if val == "SGN":
                v = self.num(self.args(1)[0])
                return float((v > 0) - (v < 0))
            if val == "RND":
                v = self.num(self.args(1)[0])
                if v < 0:
                    self.rng.seed(v)
                return self.rng.random()
            if val == "FRE":
                self.args(1)
                return 1000.0
            if val == "LEFT$":
                a = self.args(2)
                return self.st(a[0])[:self.byte(a[1])]
            if val == "RIGHT$":
                a = self.args(2)
                n = self.byte(a[1])
                s = self.st(a[0])
                return s[len(s) - n:] if n else ""
            if val == "MID$":
                a = self.args(None)
                s = self.st(a[0])
                start = self.byte(a[1])
                if start == 0:
                    raise BasicError("?FC Error (MID$ start 0)")
                ln = self.byte(a[2]) if len(a) > 2 else 255
                return s[start - 1:start - 1 + ln]
        raise BasicError("?SN Error (atom %s %s)" % (kind, val))

    def subscripts(self):
        self.expect("p", "(")
        idx = [int(self.num(self.expr()))]
        while self.is_("p", ","):
            self.take()
            idx.append(int(self.num(self.expr())))
        self.expect("p", ")")
        return tuple(idx)

    def array_ref(self, name):
        key = vkey(name)
        idx = self.subscripts()
        if key not in self.arrays:
            self.dim(key, tuple(10 for _ in idx))
        dims, store = self.arrays[key]
        if len(idx) != len(dims) or any(i < 0 or i > d
                                         for i, d in zip(idx, dims)):
            raise BasicError("?BS Error %s%s" % (name, idx))
        return store, idx

    def dim(self, key, dims):
        if key in self.arrays:
            raise BasicError("?DD Error")
        self.arrays[key] = (dims, {})

    def getvar(self, name):
        key = vkey(name)
        if self.is_("p", "("):
            store, idx = self.array_ref(name)
            return store.get(idx, "" if key.endswith("$") else 0.0)
        return self.vars.get(key, "" if key.endswith("$") else 0.0)

    def target(self):
        """Parse an assignable target, return a setter."""
        kind, name = self.take()
        if kind != "var":
            raise BasicError("?SN Error (target %s)" % name)
        key = vkey(name)
        if self.is_("p", "("):
            store, idx = self.array_ref(name)

            def setter(v, store=store, idx=idx):
                store[idx] = self.check_type(key, v)
        else:
            def setter(v):
                self.vars[key] = self.check_type(key, v)
        return key, setter

    @staticmethod
    def check_type(key, v):
        if key.endswith("$") != isinstance(v, str):
            raise BasicError("?TM Error")
        return v

    @staticmethod
    def fmt(v):
        if v == int(v) and abs(v) < 1e9:
            s = str(int(v))
        else:
            s = ("%.7g" % v).replace("e+0", "E+").replace("e-0", "E-")
            if s.startswith("0."):
                s = s[1:]
            if s.startswith("-0."):
                s = "-" + s[2:]
        return (" " + s if v >= 0 else s) + " "

    # ---------------- statements ----------------
    def run(self, start=None):
        self.ln = start if start is not None else self.order[0]
        self.p = 0
        self.toks = self.lines[self.ln]
        steps = 0
        while True:
            steps += 1
            if steps > self.max_steps:
                raise BasicError("step limit")
            if self.p >= len(self.toks):
                i = self.index[self.ln] + 1
                if i >= len(self.order):
                    return
                self.ln = self.order[i]
                self.toks = self.lines[self.ln]
                self.p = 0
                continue
            if self.is_("p", ":"):
                self.take()
                continue
            r = self.statement()
            if r == "END":
                return

    def goto(self, n):
        if n not in self.lines:
            raise BasicError("?UL Error %d" % n)
        self.ln = n
        self.toks = self.lines[n]
        self.p = 0

    def skip_line(self):
        self.p = len(self.toks)

    def linenum(self):
        return int(self.expect("num")[1])

    def statement(self):
        kind, val = self.peek()
        if kind == "var":
            key, setter = self.target()
            self.expect("kw", "=")
            setter(self.expr())
            return
        if kind == "rem":
            self.skip_line()
            return
        if kind != "kw":
            raise BasicError("?SN Error (stmt %s %s)" % (kind, val))
        self.take()
        if val == "REM" or val == "DATA":
            self.skip_line()
        elif val == "LET":
            key, setter = self.target()
            self.expect("kw", "=")
            setter(self.expr())
        elif val == "PRINT":
            self.do_print()
        elif val == "INPUT":
            self.do_input()
        elif val == "IF":
            c = self.expr()
            if self.is_("kw", "THEN"):
                self.take()
            else:
                self.expect("kw", "GOTO")
                if c:
                    self.goto(self.linenum())
                else:
                    self.skip_line()
                return
            if not c:
                self.skip_line()
            elif self.is_("num"):
                self.goto(self.linenum())
        elif val == "GOTO":
            self.goto(self.linenum())
        elif val == "GOSUB":
            n = self.linenum()
            self.stack.append(("GOSUB", self.ln, self.p))
            self.goto(n)
        elif val == "RETURN":
            while self.stack and self.stack[-1][0] == "FOR":
                self.stack.pop()
            if not self.stack:
                raise BasicError("?RG Error")
            _, ln, p = self.stack.pop()
            self.ln, self.p, self.toks = ln, p, self.lines[ln]
        elif val == "ON":
            v = int(self.num(self.expr()))
            if v < 0 or v > 255:
                raise BasicError("?FC Error (ON %d)" % v)
            mode = self.take()[1]
            if mode not in ("GOTO", "GOSUB"):
                raise BasicError("?SN Error ON")
            targets = [self.linenum()]
            while self.is_("p", ","):
                self.take()
                targets.append(self.linenum())
            if 1 <= v <= len(targets):
                if mode == "GOSUB":
                    self.stack.append(("GOSUB", self.ln, self.p))
                self.goto(targets[v - 1])
        elif val == "FOR":
            key, setter = self.target()
            self.expect("kw", "=")
            setter(self.num(self.expr()))
            self.expect("kw", "TO")
            lim = self.num(self.expr())
            step = 1.0
            if self.is_("kw", "STEP"):
                self.take()
                step = self.num(self.expr())
            # discard an existing loop on the same variable (and inner ones)
            for i in range(len(self.stack) - 1, -1, -1):
                e = self.stack[i]
                if e[0] == "GOSUB":
                    break
                if e[1] == key:
                    del self.stack[i:]
                    break
            self.stack.append(("FOR", key, lim, step, self.ln, self.p))
        elif val == "NEXT":
            name = None
            if self.is_("var"):
                name = vkey(self.take()[1])
            while True:
                if not self.stack or self.stack[-1][0] != "FOR":
                    raise BasicError("?NF Error")
                e = self.stack[-1]
                if name is None or e[1] == name:
                    break
                self.stack.pop()
            _, key, lim, step, ln, p = self.stack[-1]
            v = self.vars[key] + step
            self.vars[key] = v
            if (step >= 0 and v <= lim) or (step < 0 and v >= lim):
                self.ln, self.p, self.toks = ln, p, self.lines[ln]
            else:
                self.stack.pop()
        elif val == "DIM":
            while True:
                kind, name = self.take()
                dims = self.subscripts()
                self.dim(vkey(name), dims)
                if not self.is_("p", ","):
                    break
                self.take()
        elif val == "READ":
            while True:
                key, setter = self.target()
                if self.dptr >= len(self.data):
                    raise BasicError("?OD Error")
                d = self.data[self.dptr]
                self.dptr += 1
                if key.endswith("$"):
                    setter(d)
                else:
                    try:
                        setter(float(d))
                    except ValueError:
                        raise BasicError("?SN Error in DATA %r" % d)
                if not self.is_("p", ","):
                    break
                self.take()
        elif val == "RESTORE":
            self.dptr = 0
        elif val == "CLEAR":
            if not (self.is_("p", ":") or self.peek()[0] is None):
                self.expr()
            self.vars.clear()
            self.arrays.clear()
        elif val in ("END", "STOP"):
            return "END"
        else:
            raise BasicError("?SN Error (unsupported %s)" % val)

    def do_print(self):
        newline = True
        while True:
            kind, val = self.peek()
            if kind is None or (kind == "p" and val == ":"):
                break
            if kind == "p" and val == ";":
                self.take()
                newline = False
                continue
            if kind == "p" and val == ",":
                self.take()
                self.write(" " * (14 - self.col % 14))
                newline = False
                continue
            if kind == "kw" and val in ("TAB(", "SPC("):
                self.take()
                n = int(self.num(self.expr()))
                self.expect("p", ")")
                self.write(" " * (max(0, n - self.col) if val == "TAB(" else n))
                newline = False
                continue
            v = self.expr()
            self.write(v if isinstance(v, str) else self.fmt(v))
            newline = True
        if newline:
            self.write("\n")

    def read_input(self):
        if self.inputs:
            s = self.inputs.pop(0)
        elif self.scripted:
            raise EOFError
        else:
            s = sys.stdin.readline()
            if not s:
                raise EOFError
            s = s.rstrip("\n")
        if self.echo:
            sys.stdout.write(s + "\n")
        self.out.append(s + "\n")
        self.col = 0
        return s

    def do_input(self):
        if self.is_("str"):
            self.write(self.take()[1])
            self.expect("p", ";")
        targets = []
        start = self.p
        while True:
            targets.append(self.target())
            if not self.is_("p", ","):
                break
            self.take()
        while True:
            self.write("? ")
            s = self.read_input()
            parts = s.split(",")
            ok = True
            for (key, setter), part in zip(targets, parts):
                if key.endswith("$"):
                    setter(part.lstrip())
                else:
                    try:
                        setter(float(part.strip()) if part.strip() else 0.0)
                    except ValueError:
                        self.write("?Redo from start\n")
                        ok = False
                        break
            if ok:
                if len(parts) > len(targets):
                    self.write("?Extra ignored\n")
                return


def main():
    src = open(sys.argv[1]).read()
    inputs = None
    if len(sys.argv) > 2:
        inputs = open(sys.argv[2]).read().splitlines()
    b = Basic(src, inputs)
    try:
        b.run()
    except BasicError as e:
        print("\n%s in %d" % (e, b.ln))
        sys.exit(1)
    except EOFError:
        print("\n[end of input]")


if __name__ == "__main__":
    main()
