"""Tradução do Fallout Fixt: separa o que falta traduzir e monta o ZIP.

    python FIXT/montar.py separar   cria/atualiza as fichas em FIXT/DATA
    python FIXT/montar.py montar    junta tudo e grava FIXT/saida/*.zip

O que é igual ao jogo original vem da tradução do projeto na hora de montar.
Só o que o Fixt mudou ou criou fica em DATA, com as mesmas pastas de DATA_ENGLISH.
As anotações com # só aparecem nas fichas em que ainda falta traduzir algo.
"""
import collections
import difflib
import re
import sys
import zipfile
from pathlib import Path

AQUI = Path(__file__).resolve().parent
RAIZ = AQUI.parent
INGLES = AQUI / "DATA_ENGLISH"
FICHAS = AQUI / "DATA"
ZIP = AQUI / "saida" / "fallout1-ptbr-para-fixt-0.81alpha.zip"
DATA_ZIP = (2026, 1, 1, 0, 0, 0)  # não usar a hora atual: mudaria o hash a cada montagem
BASES = ["BASE v1.0", "PATCH v1.1", "PATCH v1.2"]

# Restos da demonstração: o próprio Fixt diz que não precisam de tradução.
DEMO = set("""BAKA BARSTOW CHEATER DEMOLEX DUMAR FKE_DUDE JUNKDEMO LENNY LEX PEZ
PHRAX RAYZE ROCK SKIPPY SKIZZER TEST""".split())

ENTRADA = re.compile(r"\{([^{}]*)\}(\s*)\{([^{}]*)\}(\s*)\{([^{}]*)\}")
CURVAS = str.maketrans({"\x91": "'", "\x92": "'", "\x93": '"', "\x94": '"',
                        "\x85": "...", "\x96": "-", "\x97": "-"})

Ref = collections.namedtuple("Ref", "arq num en pt")


def ler(p):
    return p.read_bytes().decode("latin-1")


def entradas(p):
    r = {}
    for m in ENTRADA.finditer(ler(p)):
        if m[1].strip().isdigit():
            r[int(m[1])] = m[5]
    return r


def vezes(p):
    """Quantas vezes cada número aparece no arquivo."""
    return collections.Counter(int(m[1]) for m in ENTRADA.finditer(ler(p)) if m[1].strip().isdigit())


def arquivos(d):
    return {p.relative_to(d).as_posix().upper(): p
            for p in sorted(d.rglob("*")) if p.is_file()} if d.exists() else {}


def limpo(s):
    return " ".join(s.translate(CURVAS).split())


def letras(s):
    return re.sub(r"[^a-z0-9%$]+", "", s.lower())


def final(s):
    return re.search(r"[.!?]*$", s.strip())[0]


def ajustar(pt, en_antigo, en_novo):
    """Leva para a tradução os espaços das pontas e a pontuação final do Fixt."""
    t = pt.strip()
    a, b = final(en_antigo), final(en_novo)
    simples = not re.search(r"[\])\"'*]$", en_antigo.strip()) and not re.search(r"[\])\"'*]$", en_novo.strip())
    if simples and a != b and len(b) <= 1 and final(t) == a:
        t = t[:len(t) - len(a)] + b
    ini = en_novo[:len(en_novo) - len(en_novo.lstrip())]
    fim = en_novo[len(en_novo.rstrip()):]
    return ini + t + fim


class Memoria:
    def __init__(self):
        self.chave = collections.defaultdict(list)
        self.texto = collections.defaultdict(list)
        self.letras = collections.defaultdict(list)
        for b in BASES:
            en, pt = (arquivos(RAIZ / b / d / "TEXT/ENGLISH") for d in ("DATA_ENGLISH", "DATA"))
            for f in en:
                if f.endswith(".MSG") and f in pt:
                    e, p = entradas(en[f]), entradas(pt[f])
                    # repetido só no inglês: a tradução renumerou, e o par não é confiável
                    ve, vp = vezes(en[f]), vezes(pt[f])
                    for k, t in e.items():
                        if t.strip() and k in p and ve[k] == vp[k]:
                            r = Ref(f, k, t, p[k])
                            self.chave[f, k].append(r)
                            self.texto[limpo(t)].append(r)
                            if letras(t):
                                self.letras[letras(t)].append(r)

    def origem(self, f, ent):
        """Arquivo original que virou este (o Fixt renomeou alguns)."""
        c = collections.Counter()
        n = 0
        for k, t in ent.items():
            if len(letras(t)) < 8:
                continue
            n += 1
            c.update({r.arq for r in self.letras.get(letras(t), []) if r.num == k})
        if c and f not in c:
            a, v = c.most_common(1)[0]
            if v >= 3 and v >= n * .3:
                return a
        return f

    def achar(self, f, orig, k, t):
        """Devolve (situação, referência)."""
        aqui = self.chave.get((f, k), []) or self.chave.get((orig, k), [])
        for r in aqui:
            if limpo(r.en) == limpo(t):
                return "igual", r
        for r in aqui:
            if letras(t) and letras(r.en) == letras(t):
                marcas = [c for c in t if c in "[]"] == [c for c in r.en if c in "[]"]
                return "igual" if marcas else "conferir", r
        c = self.texto.get(limpo(t)) or (self.letras.get(letras(t)) if letras(t) else None)
        if c:
            perto = [r for r in c if r.arq in (f, orig)]
            for grupo in (perto, c):
                if grupo and len({r.pt.strip() for r in grupo}) == 1:
                    r = grupo[0]
                    if grupo is perto or limpo(r.en) == limpo(t) and not re.search(r"\bobrigad[oa]\b", r.pt, re.I):
                        return "igual", r
            pt = collections.Counter(r.pt.strip() for r in perto or c).most_common(1)[0][0]
            return "conferir", next(r for r in c if r.pt.strip() == pt)
        if aqui:
            v, r = max((difflib.SequenceMatcher(None, limpo(r.en).lower(), limpo(t).lower(),
                                                autojunk=False).ratio(), r) for r in aqui)
            if v >= .6:
                return "alterada", r
        return "nova", None


def discos(ent):
    """Holodiscos do Pip-Boy: o texto corre de uma linha para a outra."""
    r, b = [], []
    for k in sorted(x for x in ent if x >= 1000):
        if b and k // 1000 != b[-1] // 1000:
            r.append(b)
            b = []
        b.append(k)
    return r + [b] if b else r


def blocos(mem, ent):
    """Traduz cada holodisco inteiro: {número: texto}, com as linhas a mais do português.

    A tradução quebra as linhas em outros pontos e quase sempre usa mais linhas
    que o inglês. Trocar só as que existem no Fixt cortaria o fim do disco.
    """
    nome = "GAME/PIPBOY.MSG"
    pt = {}
    for b in BASES:
        p = RAIZ / b / "DATA/TEXT/ENGLISH" / nome
        if p.exists():
            pt = entradas(p)
    r = {}
    for b in discos(ent):
        d = collections.Counter(x.num // 1000 for k in b for x in mem.texto.get(limpo(ent[k]), [])
                                if x.arq == nome and x.num >= 1000 and "**" not in x.en)
        if not d:
            continue
        disco = d.most_common(1)[0][0]
        r.update({k: "**END-DISK**" for k in b})
        r.update({b[0] // 1000 * 1000 + k % 1000: t for k, t in pt.items() if k // 1000 == disco})
    return r


def resolver(mem, f, ent):
    orig = mem.origem(f, ent)
    res = {}
    for k, t in ent.items():
        if not t.strip() or not re.search(r"[A-Za-z]", t):
            res[k] = ("fixa", None)
        else:
            res[k] = mem.achar(f, orig, k, t)
    if f == "GAME/PIPBOY.MSG":
        res.update({k: ("disco", None) for k in blocos(mem, ent) if k in ent})
    return res


def ler_ficha(p):
    return {k: t for k, t in entradas(p).items() if t.strip()} if p.exists() else {}


def fonte():
    """(nome no ZIP, nome da ficha, arquivo em inglês, arquivo traduzido de mesmo nome)"""
    pt = arquivos(RAIZ / "BASE v1.0/DATA/TEXT/ENGLISH")
    for f, p in arquivos(INGLES / "TEXT/ENGLISH").items():
        yield "DATA/TEXT/ENGLISH/" + p.relative_to(INGLES / "TEXT/ENGLISH").as_posix(), "TEXT/ENGLISH/" + f, f, p, pt.get(f)
    for f, p in arquivos(INGLES / "OPCIONAIS").items():
        yield "OPCIONAIS/" + p.name, "OPCIONAIS/" + f, "GAME/" + f, p, None


def problemas():
    """Erros de edição nas fichas que fariam uma fala sumir ou sair errada sem aviso."""
    r = []
    ingles = {nome: p for _, nome, _, p, _ in fonte()}
    for nome, p in arquivos(FICHAS).items():
        if nome not in ingles:
            r.append(f"{nome}: não existe arquivo com esse nome em DATA_ENGLISH")
            continue
        t = ler(p)
        utf8 = set(re.findall("[\xc2\xc3][\x80-\xbf]", t)) - set(re.findall("[\xc2\xc3][\x80-\xbf]", ler(ingles[nome])))
        if utf8 or t.startswith("\xef\xbb\xbf"):
            r.append(f"{nome}: salva em UTF-8, precisa ser ISO-8859-1")
        if not nome.endswith(".MSG"):
            continue
        resto = [x for x in ENTRADA.sub("", t).splitlines() if x.strip() and not x.lstrip().startswith("#")]
        if resto:
            r.append(f"{nome}: chave faltando ou texto solto perto de: {resto[0].strip()[:60]}")
        ent = entradas(ingles[nome])
        r += [f"{nome}: o número {k} não existe no inglês" for k in entradas(p) if k not in ent]
        r += [f"{nome}: o número {k} está repetido" for k, n in vezes(p).items() if n > 1]
    return r


def separar():
    erros = problemas()
    if erros:
        for e in erros:
            print("ERRO", e)
        print("Nada foi alterado. Corrija as fichas acima e rode de novo.")
        return 1
    mem = Memoria()
    conta, palavras = collections.Counter(), collections.Counter()
    en0 = arquivos(RAIZ / "BASE v1.0/DATA_ENGLISH/TEXT/ENGLISH")
    vistos = {}
    for _, nome, f, p, _ in fonte():
        if p.stem.upper() in DEMO:
            continue
        destino = FICHAS / nome
        if not f.endswith(".MSG"):
            if f in en0 and letras(ler(en0[f]).translate(CURVAS)) == letras(ler(p).translate(CURVAS)):
                continue
            conta["arquivo inteiro"] += 1
            if not destino.exists():
                destino.parent.mkdir(parents=True, exist_ok=True)
                destino.write_bytes(p.read_bytes())
            continue
        ent = entradas(p)
        pronto = ler_ficha(destino)
        linhas = []
        falta = False
        for k, (s, r) in resolver(mem, f, ent).items():
            if s in ("fixa", "igual", "disco"):
                conta[s] += 1
                if k in pronto:  # correção feita à mão: não apagar
                    linhas += [f"{{{k}}}{{}}{{{pronto[k]}}}", ""]
                continue
            if k not in pronto and nome.startswith("OPCIONAIS/") and vistos.get((f, k)) == ent[k]:
                continue  # já está na ficha do arquivo principal
            vistos[f, k] = ent[k]
            conta[s] += 1
            palavras[s] += len(ent[k].split())
            linhas.append(f"# [{s}]")
            linhas.append(f"#    fixt: {limpo(ent[k])}")
            if r:
                if s != "conferir":
                    linhas.append(f"#   antes: {limpo(r.en)}")
                linhas.append(f"#   pt-br: {limpo(r.pt)}")
            falta = falta or k not in pronto
            linhas += [f"{{{k}}}{{}}{{{pronto.get(k, '')}}}", ""]
        if linhas:
            if not falta:  # tudo traduzido: as anotações não servem mais
                linhas = [x for x in linhas if x and not x.startswith("#")] + [""]
            destino.parent.mkdir(parents=True, exist_ok=True)
            destino.write_bytes("\r\n".join(linhas).encode("latin-1"))
    print(f"{'situação':<16}{'falas':>7}{'palavras':>10}")
    for s, n in conta.most_common():
        print(f"{s:<16}{n:>7}{palavras[s] or '':>10}")


def gravar(z, nome, dado):
    """Grava no ZIP com data fixa: conteúdo igual gera sempre o mesmo hash."""
    i = zipfile.ZipInfo(nome, DATA_ZIP)
    i.compress_type = zipfile.ZIP_DEFLATED
    i.create_system = 0
    i.external_attr = 0o644 << 16
    z.writestr(i, dado)


def montar():
    mem = Memoria()
    n = collections.Counter()
    falta = collections.defaultdict(list)
    erros = problemas()
    en0 = arquivos(RAIZ / "BASE v1.0/DATA_ENGLISH/TEXT/ENGLISH")
    ZIP.parent.mkdir(exist_ok=True)
    parcial = ZIP.with_suffix(".parcial")  # só vira ZIP no fim, para não estragar o anterior
    with zipfile.ZipFile(parcial, "w", zipfile.ZIP_DEFLATED) as z:
        for alvo, nome, f, p, pt in fonte():
            if p.stem.upper() in DEMO:
                gravar(z, alvo, p.read_bytes())
                continue
            ficha = FICHAS / nome
            if not f.endswith(".MSG"):
                if ficha.exists():
                    dado = ficha.read_bytes()
                    if dado == p.read_bytes():
                        falta[nome].append("arquivo inteiro")
                else:
                    dado = pt.read_bytes()
                gravar(z, alvo, dado)
                continue
            ent = entradas(p)
            feito = ler_ficha(ficha)
            if nome.startswith("OPCIONAIS/"):
                principal = entradas(INGLES / "TEXT/ENGLISH" / f)
                feito = {k: t for k, t in ler_ficha(FICHAS / "TEXT/ENGLISH" / f).items()
                         if principal.get(k) == ent.get(k)} | feito
            res = resolver(mem, f, ent)
            disco = blocos(mem, ent) if f == "GAME/PIPBOY.MSG" else {}
            novo = {}
            for k, (s, r) in res.items():
                if s == "fixa" and k not in feito:
                    continue
                if s == "disco":
                    if k in feito:
                        erros.append(f"{nome} {k}: fala de holodisco, corrija na BASE v1.0")
                    novo[k] = disco[k]
                    n["linhas de holodisco"] += 1
                    continue
                if k in feito:
                    novo[k] = ajustar(feito[k], ent[k], ent[k])
                    n["traduzida para o Fixt"] += 1
                elif s == "igual":
                    novo[k] = ajustar(r.pt, r.en, ent[k])
                    n["reaproveitada"] += 1
                else:
                    falta[nome].append(k)
                    continue
                if re.findall(r"%[sd]", novo[k]) != re.findall(r"%[sd]", ent[k]):
                    erros.append(f"{nome} {k}: %s ou %d diferente do inglês")

            def troca(m):
                num = m[1].strip()
                t = novo.get(int(num)) if num.isdigit() else None
                return m[0] if t is None else f"{{{m[1]}}}{m[2]}{{{m[3]}}}{m[4]}{{{t}}}"

            texto = ENTRADA.sub(troca, ler(p))
            for k in sorted(set(disco) - set(ent), reverse=True):
                fim = max(x for x in ent if x // 1000 == k // 1000)
                texto = re.sub(r"(\{%d\}\{[^{}]*\}\{[^{}]*\})" % fim,
                               lambda m: m[1] + f"\r\n{{{k}}}{{}}{{{disco[k]}}}", texto, count=1)
            gravar(z, alvo, texto.encode("latin-1"))
        for q in sorted((RAIZ / "BASE v1.0/DATA/PREMADE").glob("*")):
            gravar(z, "DATA/PREMADE/" + q.name, q.read_bytes())
        leia = AQUI / "LEIA-ME-PTBR.txt"
        if leia.exists():
            gravar(z, leia.name, leia.read_bytes())
    try:
        parcial.replace(ZIP)
    except PermissionError:
        parcial.unlink()
        print(f"ERRO O ZIP está aberto em outro programa. Feche e rode de novo: {ZIP}")
        return 1
    for s, v in n.items():
        print(f"{s}: {v}")
    print(f"ainda em inglês: {sum(map(len, falta.values()))} em {len(falta)} arquivos")
    for f, ks in falta.items():
        print(f"  {f}: {', '.join(map(str, ks[:10]))}{'...' if len(ks) > 10 else ''}")
    for e in erros:
        print("ERRO", e)
    print(ZIP)
    return 1 if erros else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    acao = {"separar": separar, "montar": montar}.get(sys.argv[1] if len(sys.argv) == 2 else "")
    sys.exit(acao() if acao else __doc__)
