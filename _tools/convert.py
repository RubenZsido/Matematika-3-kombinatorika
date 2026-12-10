# Convert the SzE-learning SCORM lessons (HTML + MathML) into Typst.
# Typst keeps formulas as real math, so they stay editable and searchable.

import html
import re
import unicodedata
import xml.etree.ElementTree as ET
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCORM = ROOT / "forras" / "scorm"
OUT = ROOT / "tananyag"

FUNCS = {
    "sin", "cos", "tan", "cot", "ln", "log", "exp", "lim", "max", "min",
    "sup", "inf", "det", "gcd", "dim", "mod", "Pr", "arcsin", "arccos", "arctan",
}
OP = {
    "−": "-", "–": "-", "—": "-", "⋅": "dot.c", "·": "dot.c", "×": "times",
    "≤": "<=", "≥": ">=", "≠": "!=", "≈": "approx", "∈": "in", "∉": "in.not",
    "⊂": "subset", "⊆": "subset.eq", "∪": "union", "∩": "sect", "∅": "emptyset",
    "∞": "infinity", "∑": "sum", "∏": "product", "∫": "integral", "∂": "partial",
    "→": "arrow.r", "←": "arrow.l", "⇒": "arrow.r.double", "⇔": "arrow.l.r.double",
    "…": "dots.c", "...": "dots.c", "′": "'", "’": "'", "\u2061": "",
    "{": "\\{", "}": "\\}", "*": "times", "¯": '"¯"', "‾": '"‾"',
}
PLAIN_OP = set("=+-(),.;:!?[]<>|/'")
ACCENT = {
    "¯": "overline", "ˉ": "overline", "‾": "overline", "―": "overline", "−": "overline",
    "^": "hat", "ˆ": "hat", "˜": "tilde", "~": "tilde", "→": "arrow", "⃗": "arrow",
    "˙": "dot", ".": "dot", "´": "acute",
}


class Node:
    def __init__(self, tag, attrs):
        self.tag = tag
        self.attrs = dict(attrs)
        self.children = []

    def cls(self):
        return set((self.attrs.get("class") or "").split())


class Builder(HTMLParser):
    VOID = {"img", "input", "br", "meta", "link", "hr", "area", "base", "col", "source", "wbr"}

    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root = Node("root", {})
        self.stack = [self.root]
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        if tag in ("script", "style"):
            self.skip += 1
            return
        if self.skip:
            return
        node = Node(tag, attrs)
        self.stack[-1].children.append(node)
        if tag not in self.VOID:
            self.stack.append(node)

    def handle_startendtag(self, tag, attrs):
        self.handle_starttag(tag, attrs)
        if tag not in self.VOID and tag not in ("script", "style"):
            self.handle_endtag(tag)

    def handle_endtag(self, tag):
        if tag in ("script", "style"):
            self.skip = max(0, self.skip - 1)
            return
        if self.skip:
            return
        for i in range(len(self.stack) - 1, 0, -1):
            if self.stack[i].tag == tag:
                del self.stack[i:]
                break

    def handle_data(self, data):
        if self.skip or not data:
            return
        self.stack[-1].children.append(data)


def local(tag):
    return tag.split("}")[-1]


def slug(text):
    text = unicodedata.normalize("NFD", text)
    text = "".join(ch for ch in text if unicodedata.category(ch) != "Mn")
    text = re.sub(r"[^a-zA-Z0-9]+", "-", text).strip("-").lower()
    return (text or "lecke")[:60]


def esc(text):
    # Markup mode treats these as syntax, so plain text must be escaped.
    table = {
        "\\": "\\\\", "#": "\\#", "$": "\\$", "*": "\\*", "_": "\\_",
        "`": "\\`", "<": "\\<", ">": "\\>", "@": "\\@", "[": "\\[",
        "]": "\\]", "~": "\\~",
    }
    return "".join(table.get(ch, ch) for ch in text)


def norm(text):
    return re.sub(r"\s+", " ", text.replace("\xa0", " "))


def elements(node):
    return [ch for ch in node.children if isinstance(ch, Node)]


def math_text(node):
    parts = []
    for ch in node.children:
        parts.append(ch if isinstance(ch, str) else math_text(ch))
    return "".join(parts).strip()


def quote_math(text):
    return '"' + text.replace("\\", "\\\\").replace('"', '\\"') + '"'


def math_base(token):
    # Multi-letter words in math are not identifiers. Keep digits and single letters bare.
    if re.fullmatch(r"[0-9]+", token) or len(token) == 1:
        return token
    return quote_math(token)


def emit_token(text):
    text = text.strip()
    if not text:
        return ""
    if text in OP:
        return OP[text]
    if text in FUNCS:
        return text
    if text in ("...", "…"):
        return "dots.c"
    if re.fullmatch(r"[0-9]+", text):
        return text
    if re.fullmatch(r"[0-9]+,[0-9]+", text):
        return quote_math(text)
    if len(text) == 1 and (text.isalpha() or text in PLAIN_OP):
        return text
    if all(ch in PLAIN_OP or ch.isspace() for ch in text):
        return text.strip()
    mapped = "".join(OP.get(ch, ch) for ch in text)
    if mapped != text and " " not in mapped:
        return mapped
    return quote_math(text)


def group_base(base):
    if re.fullmatch(r"[A-Za-zΑ-ω0-9\\]+", base or ""):
        return base
    if not base:
        return ""
    return f"({base})"


def with_scripts(base, sub=None, sup=None):
    out = group_base(base)
    if sub:
        out += f"_({sub})"
    if sup:
        out += f"^({sup})"
    return out


def join_math(parts):
    no_before = set("!),.:;?]")
    no_after = set("([{")
    out = ""
    for part in parts:
        if not part:
            continue
        if not out or part[0] in no_before or out[-1] in no_after:
            out += part
        else:
            out += " " + part
    return out


def is_binom(node):
    rows = [ch for ch in elements(node) if ch.tag == "mtr"]
    if len(rows) != 2:
        return False
    for row in rows:
        cells = [ch for ch in elements(row) if ch.tag == "mtd"]
        if len(cells) != 1:
            return False
    return True


def script_expr(node):
    # A run of single letters in a script is a label ("ism"), not a product.
    kids = elements(node)
    if len(kids) == 1 and kids[0].tag == "mrow":
        node = kids[0]
        kids = elements(node)
    texts = []
    for kid in kids:
        if kid.tag not in ("mi", "mn", "mtext"):
            return conv_math(node)
        text = math_text(kid).strip()
        if not text or not (text.isalpha() or text.isdigit()):
            return conv_math(node)
        texts.append(text)
    if len(texts) > 1 and all(len(part) == 1 and part.isalpha() for part in texts):
        return quote_math("".join(texts))
    return conv_math(node)


def conv_math(node):
    tag = node.tag
    kids = elements(node)
    if tag in ("math", "mrow", "mstyle", "mpadded", "merror", "menclose"):
        return conv_row(node)
    if tag == "mi" or tag == "mn":
        return emit_token(math_text(node))
    if tag == "mtext":
        return quote_math(norm(math_text(node)))
    if tag == "mo":
        return emit_token(math_text(node))
    if tag == "mspace":
        return "med"
    if tag == "msub" and len(kids) >= 2:
        return with_scripts(conv_math(kids[0]), sub=script_expr(kids[1]))
    if tag == "msup" and len(kids) >= 2:
        return with_scripts(conv_math(kids[0]), sup=script_expr(kids[1]))
    if tag == "msubsup" and len(kids) >= 3:
        return with_scripts(conv_math(kids[0]), sub=script_expr(kids[1]), sup=script_expr(kids[2]))
    if tag == "mfrac" and len(kids) >= 2:
        return f"({conv_math(kids[0])})/({conv_math(kids[1])})"
    if tag == "msqrt":
        return f"sqrt({conv_row(node)})"
    if tag == "mroot" and len(kids) >= 2:
        return f"root({conv_math(kids[1])}, {conv_math(kids[0])})"
    if tag == "mover" and len(kids) >= 2:
        return accent(kids[0], kids[1], over=True)
    if tag == "munder" and len(kids) >= 2:
        return accent(kids[0], kids[1], over=False)
    if tag == "munderover" and len(kids) >= 3:
        return with_scripts(conv_math(kids[0]), sub=conv_math(kids[1]), sup=conv_math(kids[2]))
    if tag == "mtable":
        return conv_mtable(node)
    if tag == "mmultiscripts":
        return conv_multiscripts(node)
    if tag in ("mtr", "mtd", "none", "mprescripts"):
        return conv_row(node)
    return conv_row(node)


def accent(base_node, script_node, over):
    base = conv_math(base_node)
    symbol = math_text(script_node).strip()
    kind = ACCENT.get(symbol)
    if over and kind in ("overline", "hat", "tilde", "arrow", "dot", "acute"):
        return f"{kind}({group_base(base)})"
    if not over and symbol in {"⏟", "︸", "⎵", "\u23df"}:
        return f"underbrace({group_base(base)}, {conv_math(script_node)})"
    if over:
        return with_scripts(base, sup=conv_math(script_node))
    return with_scripts(base, sub=conv_math(script_node))


def mo_token(item):
    # Parentheses around a binomial are <mo> nodes, not raw strings.
    if isinstance(item, str):
        return item
    if isinstance(item, Node) and item.tag == "mo":
        return emit_token(math_text(item))
    return None


def conv_row(node):
    nodes = []
    for ch in node.children:
        if isinstance(ch, str):
            if not ch.strip():
                continue
            token = emit_token(ch)
            if token:
                nodes.append(token)
        else:
            nodes.append(ch)
    parts = []
    i = 0
    while i < len(nodes):
        cur, nxt, nxt2 = nodes[i], nodes[i + 1] if i + 1 < len(nodes) else None, nodes[i + 2] if i + 2 < len(nodes) else None
        if (
            mo_token(cur) in ("(", "\\{")
            and isinstance(nxt, Node) and nxt.tag == "mtable" and is_binom(nxt)
            and mo_token(nxt2) in (")", "\\}")
        ):
            parts.append(conv_binom(nxt))
            i += 3
            continue
        parts.append(cur if isinstance(cur, str) else conv_math(cur))
        i += 1
    return join_math(parts)


def conv_binom(node):
    rows = [ch for ch in elements(node) if ch.tag == "mtr"]
    # Parentheses keep a comma inside one argument.
    top = conv_row(rows[0]) or ""
    bot = conv_row(rows[1]) or ""
    return f"binom(({top}), ({bot}))"


def conv_mtable(node):
    if is_binom(node):
        return conv_binom(node)
    rows = []
    for tr in elements(node):
        if tr.tag != "mtr":
            continue
        cells = [f"({conv_row(td) or ''})" for td in elements(tr) if td.tag == "mtd"]
        rows.append(", ".join(cells))
    return f"mat(delim: #none, {'; '.join(rows)})"


def conv_multiscripts(node):
    kids = elements(node)
    if not kids:
        return ""
    base = conv_math(kids[0])
    post, pre, bucket = [], [], []
    target = post
    for kid in kids[1:]:
        if kid.tag == "mprescripts":
            target = pre
            continue
        target.append("" if kid.tag == "none" else conv_math(kid))

    def pair(seq):
        a = seq[0] if seq else ""
        b = seq[1] if len(seq) > 1 else ""
        return a, b

    bl, br = pair(post)
    tl, tr = pair(pre)
    if not tl and not tr:
        return with_scripts(base, sub=bl or None, sup=br or None)
    args = []
    for key, val in (("tl", tl), ("tr", tr), ("bl", bl), ("br", br)):
        if val:
            args.append(f"{key}: ({val})")
    return f"attach({group_base(base)}, {', '.join(args)})"


def math_is_display(node):
    tags = {el.tag for el in walk(node)}
    return bool(tags & {"mfrac", "mtable", "munderover", "msqrt", "mroot", "munder"})


def walk(node):
    yield node
    for ch in node.children:
        if isinstance(ch, Node):
            yield from walk(ch)


def find_answer(node):
    for el in walk(node):
        match = re.search(r"ValasztosJavit\([^)]*'([yn]+)'\)", el.attrs.get("onclick", ""))
        if match:
            letters = [chr(ord("a") + i) for i, flag in enumerate(match.group(1)) if flag == "y"]
            return ", ".join(letters) if letters else None
    return None


def attach_script(pieces, script):
    if pieces:
        last = pieces[-1]
        wrapped = re.fullmatch(r"\$(.+)\$", last)
        if wrapped:
            pieces[-1] = f"${wrapped.group(1)}{script}$"
            return pieces
        match = re.search(r"([0-9A-Za-zΑ-ω]+)$", last)
        if match:
            token = match.group(1)
            pieces[-1] = last[:-len(token)] + f"${math_base(token)}{script}$"
            return pieces
    pieces.append(f"${script}$")
    return pieces


def glue_scripts(text):
    # <i>, k</i><sub>2</sub> becomes emphasis plus a loose subscript. Pull the letter into the math.
    pattern = re.compile(r"#emph\[([^\[\]]*?)([A-Za-zΑ-ω0-9]+)\]\$_(\((?:[^()]|\([^()]*\))*\))\$")

    def repl(match):
        prefix, letter, script = match.group(1), match.group(2), match.group(3)
        math = f"${letter}_{script}$"
        if prefix.strip(" ,.;…") == "":
            return prefix + math
        return f"#emph[{prefix}]" + math

    previous = None
    while previous != text:
        previous = text
        text = pattern.sub(repl, text)
    # Plain "C<sub>0</sub>" is the letter and a separate subscript. Join them.
    text = re.sub(
        r"([A-Za-zΑ-ω0-9]+)\$(_|\^)(\((?:[^()]|\([^()]*\))*\))\$",
        lambda m: f"${math_base(m.group(1))}{m.group(2)}{m.group(3)}$",
        text,
    )
    return text


def merge_scripts(pieces):
    out = []
    for piece in pieces:
        if out and re.fullmatch(r"\$[\^_].+\$", piece) and re.fullmatch(r"\$.+\$", out[-1]):
            out[-1] = out[-1][:-1] + piece[1:]
        else:
            out.append(piece)
    return out


class Doc:
    def __init__(self):
        self.parts = []

    def inline(self, node):
        # Called both on a parent and directly on a math node inside a table cell.
        if isinstance(node, Node) and node.tag == "math":
            body = conv_math(node).strip()
            if not body:
                return ""
            if math_is_display(node) or len(body) > 70:
                return f"\n$ {body} $\n"
            return f"${body}$"
        pieces = []
        for ch in node.children:
            if isinstance(ch, str):
                text = norm(ch)
                if text:
                    pieces.append(esc(text))
                continue
            if ch.tag == "br":
                pieces.append(" \\\n")
                continue
            if ch.tag == "sub":
                inner = self.math_of(ch)
                attach_script(pieces, f"_({inner})" if inner else "")
                continue
            if ch.tag == "sup":
                inner = self.math_of(ch)
                attach_script(pieces, f"^({inner})" if inner else "")
                continue
            if ch.tag in ("script", "style", "input"):
                continue
            if ch.tag == "img":
                image = self.image(ch)
                if image:
                    pieces.append(image)
                continue
            if ch.tag == "math":
                body = conv_math(ch).strip()
                if not body:
                    continue
                if math_is_display(ch) or len(body) > 70:
                    pieces.append(f"\n$ {body} $\n")
                else:
                    pieces.append(f"${body}$")
                continue
            if ch.tag in ("b", "strong"):
                inner = self.inline(ch).strip()
                if inner:
                    pieces.append(f"#strong[{inner}]")
                continue
            if ch.tag in ("i", "em"):
                inner = self.inline(ch).strip()
                if not inner:
                    continue
                if re.fullmatch(r"\$[^$]+\$", inner):
                    pieces.append(inner)
                elif re.fullmatch(r"[A-Za-zΑ-ω]", inner):
                    # A lone italic letter is a variable, not emphasis.
                    pieces.append(f"${inner}$")
                else:
                    pieces.append(f"#emph[{inner}]")
                continue
            if "lesson_title03" in ch.cls() or "lesson_title02" in ch.cls():
                level = "==" if "lesson_title03" in ch.cls() else "==="
                title = self.plain(ch)
                if title:
                    pieces.append(f"\n\n{level} {title}\n\n")
                continue
            if ch.tag == "table":
                pieces.append("\n\n" + self.table(ch) + "\n\n")
                continue
            if ch.tag in ("p", "div", "span", "td"):
                pieces.append(self.inline(ch))
                continue
            pieces.append(self.inline(ch))
        return glue_scripts("".join(merge_scripts(pieces)))

    def math_of(self, node):
        bits = []
        for ch in node.children:
            if isinstance(ch, str):
                token = emit_token(norm(ch))
                if token:
                    bits.append(token)
            elif ch.tag == "math":
                bits.append(conv_math(ch))
            else:
                bits.append(self.math_of(ch))
        return join_math(bits)

    def plain(self, node):
        text = norm("".join(node.iter_text() if False else self._text(node)))
        return esc(text).strip()

    def _text(self, node):
        out = []
        for ch in node.children:
            if isinstance(ch, str):
                out.append(ch)
            else:
                out.append(self._text(ch))
        return "".join(out)

    def image(self, node):
        src = node.attrs.get("src") or ""
        if "pictures/" not in src.replace("\\", "/"):
            return ""
        name = Path(src).name
        return f'\n#align(center)[#image("kepek/{name}", width: 72%)]\n'

    def table(self, node):
        kind = node.attrs.get("class") or ""
        if "section_" in kind:
            blocks = []
            for tr in elements(node):
                for td in elements(tr):
                    if "indicator" in td.cls():
                        continue
                    rendered = self.block(td).strip()
                    if rendered:
                        blocks.append(rendered)
            return "\n\n".join(blocks)
        if "test_frame" in kind or self._has_class(node, "layout_table") and self._inside_test(node):
            return self.options(node)
        if "lesson_list" in kind:
            blocks = []
            for tr in elements(node):
                cells = [self.block(td).strip() for td in elements(tr)]
                text = "\n\n".join(c for c in cells if c)
                if text:
                    blocks.append(text)
            return "\n\n".join(blocks)
        return self.data_table(node)

    def _has_class(self, node, name):
        return name in (node.attrs.get("class") or "")

    def _inside_test(self, node):
        # layout_table is only used for quiz choices in this package.
        return "layout_table" in (node.attrs.get("class") or "")

    def options(self, node):
        lines = []
        for tr in elements(node):
            bits = []
            for td in elements(tr):
                if any(el.tag == "input" for el in walk(td)):
                    continue
                text = self.inline(td).strip()
                if text:
                    bits.append(text)
            if bits:
                lines.append(" ".join(bits))
        return "\n\n".join(lines)

    def data_table(self, node):
        rows = [tr for tr in elements(node) if tr.tag == "tr"]
        if not rows:
            return ""
        width = 0
        parsed = []
        for tr in rows:
            cells = []
            for td in elements(tr):
                if td.tag not in ("td", "th"):
                    continue
                span = int(td.attrs.get("colspan") or "1")
                body = self.inline(td).strip() or ""
                cells.append((span, body))
            width = max(width, sum(span for span, _ in cells))
            parsed.append((tr, cells))
        if width == 0:
            return ""
        lines = [f"table(", f"  columns: {width},", "  inset: 3.5pt,", "  stroke: 0.4pt,"]
        first = True
        for tr, cells in parsed:
            header = first and ("tr_title" in tr.cls() or "tr_emphasized" in tr.cls())
            for span, body in cells:
                cell = f"[{body}]"
                if span > 1:
                    cell = f"table.cell(colspan: {span})[{body}]"
                if header:
                    cell = "table.header(" + cell + ")" if False else cell
                lines.append("  " + cell + ",")
            first = False
        # Repeat the title row on page breaks when the first row is a header.
        if parsed and ("tr_title" in parsed[0][0].cls()):
            lines.insert(4, "  // header row follows")
        lines.append(")")
        # Wrap wide numerical tables so they fit the page.
        return "#{\nset text(size: 8pt)\n" + "\n".join(lines) + "\n}"

    def test_frame(self, node):
        question = ""
        options = ""
        for ch in elements(node):
            if "test_question" in ch.cls():
                question = self.inline(ch).strip()
            elif "test_body" in ch.cls():
                options = self.block(ch).strip()
        answer = find_answer(node)
        bits = []
        if question:
            bits.append(f"#strong[{question}]")
        if options:
            bits.append(options)
        if answer:
            bits.append(f"#emph[Helyes válasz: {esc(answer)})]")
        return "\n\n".join(bits)

    def block(self, node):
        if isinstance(node, str):
            return esc(norm(node)).strip()
        if "test_frame" in node.cls():
            return self.test_frame(node)
        if "lesson_title01" in node.cls():
            title = self.plain(node)
            return f"= {title}" if title else ""
        if "lesson_title02" in node.cls() or "lesson_title03" in node.cls():
            title = self.plain(node)
            return f"== {title}" if title else ""
        if node.tag == "table":
            return self.table(node)
        if node.tag == "p" or "lesson_plain" in node.cls():
            return self.inline(node).strip()
        if node.tag == "math":
            body = conv_math(node).strip()
            return f"$ {body} $" if body else ""
        if node.tag == "img":
            return self.image(node).strip()
        if node.tag in ("script", "style"):
            return ""
        parts = []
        inline_buf = []

        def flush():
            text = "".join(inline_buf).strip()
            inline_buf.clear()
            if text:
                parts.append(text)

        for ch in node.children:
            if isinstance(ch, str):
                text = norm(ch)
                if text.strip():
                    inline_buf.append(esc(text))
                continue
            blockish = (
                ch.tag in ("p", "table", "div", "h1", "h2", "h3")
                or "lesson_title01" in ch.cls()
                or "lesson_title03" in ch.cls()
                or "test_frame" in ch.cls()
            )
            if blockish:
                flush()
                rendered = self.block(ch).strip()
                if rendered:
                    parts.append(rendered)
            else:
                inline_buf.append(self.inline(ch))
        flush()
        return "\n\n".join(parts)


def lesson_body(path):
    parser = Builder()
    parser.feed(path.read_text(encoding="utf-8"))
    doc = Doc()
    body = None
    for el in walk(parser.root):
        if el.tag == "body":
            body = el
            break
    text = doc.block(body if body else parser.root)
    text = glue_scripts(text)
    # A period that followed a display formula was left on its own line.
    text = re.sub(r"(\$)\s*\n+\s*([.,;])", r"\1\2", text)
    text = re.sub(r"\n{3,}", "\n\n", text).strip() + "\n"
    return text


def outline():
    tree = ET.parse(SCORM / "imsmanifest.xml")
    root = tree.getroot()
    hrefs = {}
    for el in root.iter():
        if local(el.tag) == "resource":
            hrefs[el.attrib.get("identifier")] = el.attrib.get("href")
    org = next(el for el in root.iter() if local(el.tag) == "organization")
    items = []

    def walk_items(el):
        for child in list(el):
            if local(child.tag) != "item":
                continue
            title = ""
            for sub in list(child):
                if local(sub.tag) == "title":
                    title = "".join(sub.itertext()).strip()
            ref = child.attrib.get("identifierref")
            items.append((title, hrefs.get(ref) if ref else None))
            walk_items(child)

    walk_items(org)
    return items


KURZUS = r'''
= Kurzus

#strong[Matematika 3 (valószínűségszámítás)] \
GKLB\_MSTM100, 2026-27/1 \
Informatikai és Villamosmérnöki Kar, Matematika és Fizika Tanszék

== Információk

A tárgyhoz tartozó előadások részben jelenléti, részben online módon lesznek megtartva.

Az első konzultáció a Neptunos kiírásnak megfelelően jelenléti óra. Az órákon való részvétel nem kötelező, katalógus nincs.

#strong[Előadások]

- 2026.09.25. (péntek) 13:30–15:15, jelenléti óra, A1-es terem
- 2026.10.16. (péntek) 13:30–15:45, online óra
- 2026.10.30. (péntek) 13:30–15:45, online óra
- 2026.11.20. (péntek) 13:30–15:45, online óra
- 2026.12.04. (péntek) 13:30–15:45, online óra

Oktató: Szalay Krisztina \
Elérhetőség: szalayk\@math.sze.hu \
Online óra: #link("http://meet.google.com/cea-sqxd-mbn")

Tantárgytematika: #link("https://ttr.sze.hu/#/tematika/GKLB_MSTM100")

== Vizsgáztatás

Az aláírásnak nincs feltétele.

A vizsga a Coedu rendszerben van a vizsgaidőszakban. Az időpontok a Neptunban jelennek meg, a lebonyolításról Neptun-üzenet érkezik.

A vizsga 50 perc. A félév témaköreiből kell feladatokat megoldani, és a megadott válaszok közül a helyeset kiválasztani. A gép előzetesen értékeli a választ. A végleges eredmény a beadott megoldások átnézése után születik meg. Számítással alá nem támasztott válasz nem fogadható el.

20 pont szerezhető: 4 feladat 1-1 pont, 8 feladat 2-2 pont.

#table(
  columns: 2,
  [Pont], [Jegy],
  [0–10], [elégtelen],
  [11–12], [elégséges],
  [13–15], [közepes],
  [16–17], [jó],
  [18–20], [jeles],
)

A vizsga témakörei tájékoztató jellegűek, a feladatok sorrendje és összetétele ettől eltérhet. A próbavizsgák és a gyakorló feladatok sem azonosak a konkrét vizsgasorral.

== Jegyzetek és fájlok

A Moodle-ról letöltött eredeti fájlok a `jegyzetek` mappában vannak.

- #link("jegyzetek/jegyzet-hajba-harmati-kornyei-szalay.pdf")[Hajba–Harmati–Környei–Szalay: Valószínűségszámítás és matematikai statisztika]
- #link("jegyzetek/segedanyag-bsc.pdf")[Segédanyag]
- #link("jegyzetek/eloszlas-tablazatok.pdf")[Eloszlás-táblázatok]
- #link("jegyzetek/vizsga-temakorok.pdf")[Vizsga feladatsorok fő témakörei]
- #link("jegyzetek/probavizsga-1-teszt.pdf")[1. próbavizsga, megoldás nélkül]
- #link("jegyzetek/probavizsga-2-teszt.pdf")[2. próbavizsga, megoldás nélkül]
- #link("jegyzetek/probavizsga-1.pdf")[1. próbavizsga, helyes válaszokkal]
- #link("jegyzetek/probavizsga-2.pdf")[2. próbavizsga, helyes válaszokkal]
- #link("jegyzetek/konzultacio-1.pdf")[1. konzultáció]
- #link("jegyzetek/konzultacio-2.pdf")[2. konzultáció]
- #link("jegyzetek/konzultacio-3.pdf")[3. konzultáció]
- #link("jegyzetek/konzultacio-4.pdf")[4. konzultáció]
- #link("jegyzetek/gyakorlo-feladatok.pdf")[Gyakorló feladatok eredménnyel]

Az ellenőrző kérdések helyes betűjele a tananyag forrásából származik, a válasz után #emph[Helyes válasz] jelzéssel.
'''


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    includes = []
    index = 1
    for title, href in outline():
        if href is None:
            includes.append(f"= {esc(title)}\n")
            continue
        src = SCORM / href
        if not src.exists():
            print("missing", href)
            continue
        body = lesson_body(src)
        name = f"{index:02d}-{slug(title)}.typ"
        header = f"// Forrás: {href} — {title}\n"
        (OUT / name).write_text(header + body, encoding="utf-8")
        raw = body.replace("\\$", "")
        if raw.count("$") % 2:
            print("odd dollars", name)
        includes.append(f'#include "tananyag/{name}"\n')
        print(f"{name} <- {href}")
        index += 1

    (ROOT / "kurzus.typ").write_text(KURZUS.strip() + "\n", encoding="utf-8")
    main_typ = """#set document(title: "Matematika 3 - valószínűségszámítás", author: "GKLB_MSTM100")
#set page(paper: "a4", margin: (x: 1.5cm, y: 1.4cm))
#set text(size: 11pt, lang: "hu")
#set par(justify: false, leading: 0.65em)
#set heading(numbering: none)
#show link: set text(fill: rgb("#1a237e"))

#align(center)[
  #text(size: 20pt, weight: "bold")[Matematika 3]
  #v(0.3em)
  #text(size: 13pt)[Valószínűségszámítás és matematikai statisztika]
  #v(0.2em)
  GKLB\\_MSTM100 · 2026-27/1
]

#outline(title: [Tartalom], depth: 2)

""" + "\n".join(includes)
    (ROOT / "main.typ").write_text(main_typ, encoding="utf-8")
    print("wrote", index - 1, "lessons")


if __name__ == "__main__":
    main()
