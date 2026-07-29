# -*- coding: utf-8 -*-
from sage.all import *

import io
import json
import os
import random as py_random
import shutil
import subprocess
import sys
from pathlib import Path

if len(sys.argv) != 3:
    raise SystemExit("Użycie: sage generate.sage config.json output.pdf")

config_path = Path(sys.argv[1]).resolve()
output_pdf = Path(sys.argv[2]).resolve()
config = json.loads(config_path.read_text(encoding="utf-8"))
seed = int(config["seed"])

# Ustawienie obu generatorów daje powtarzalny zestaw dla podanego ziarna.
set_random_seed(seed)
py_random.seed(seed)

# Funkcje z notebooka są ładowane po ustawieniu ziarna, ponieważ część list
# losuje wartości już podczas inicjalizacji pliku.
load("/app/sage/notebook_generators.sage")


def latex_escape(value):
    value = str(value or "")
    replacements = {
        "\\": r"\textbackslash{}",
        "&": r"\&",
        "%": r"\%",
        "$": r"\$",
        "#": r"\#",
        "_": r"\_",
        "{": r"\{",
        "}": r"\}",
        "~": r"\textasciitilde{}",
        "^": r"\textasciicircum{}",
    }
    return "".join(replacements.get(ch, ch) for ch in value)


def weighted_unique(pool, count):
    remaining = list(pool)
    chosen = []
    while remaining and len(chosen) < count:
        item = remaining[randrange(len(remaining))]
        chosen.append(item)
        remaining = [candidate for candidate in remaining if candidate != item]
    return chosen


def variant_header(number):
    fields = ""
    if config.get("show_student_fields", True):
        fields = r"""
\vspace{0.4cm}
\noindent\textbf{Imię i nazwisko:} \rule{9.2cm}{0.4pt}\hfill
\textbf{Grupa:} \rule{2.2cm}{0.4pt}
\vspace{0.45cm}
"""
    teacher = latex_escape(config.get("teacher_name", ""))
    group = latex_escape(config.get("group_name", ""))
    meta = []
    if teacher:
        meta.append(r"Prowadzący: " + teacher)
    if group:
        meta.append(r"Grupa: " + group)
    meta_line = (r"\\[2pt]{\small " + r" \quad\textbullet\quad ".join(meta) + "}") if meta else ""
    return rf"""
\begin{{center}}
{{\Large\bfseries {latex_escape(config['document_title'])}}}\\[4pt]
{{\large {latex_escape(config['course_name'])}}}\\[4pt]
{{\bfseries Zestaw {number}}}{meta_line}
\end{{center}}
{fields}
"""


def call_task(task_id, number, answer_buffer):
    fn = globals().get(task_id)
    if not callable(fn):
        raise RuntimeError(f"Brak funkcji generatora: {task_id}")
    before = len(answer_buffer.getvalue())
    fn(number)
    after = len(answer_buffer.getvalue())
    if after == before:
        answer_buffer.write(
            rf"\par\noindent\textit{{Zadanie {number}: oryginalny generator nie zawiera automatycznej odpowiedzi.}}\par\smallskip" + "\n"
        )


answer_buffer = io.StringIO()
variant_bodies = []
document = config["document"]

for variant_no in range(1, int(config["variants"]) + 1):
    task_buffer = io.StringIO()
    globals()["f"] = task_buffer
    globals()["g"] = answer_buffer
    answer_buffer.write(rf"\subsection*{{Zestaw {variant_no}}}" + "\n")

    if document["kind"] == "homework":
        task_ids = list(config["task_ids"])
    else:
        task_ids = weighted_unique(document["pool"], int(config["tasks_per_variant"]))

    for number, task_id in enumerate(task_ids, start=1):
        call_task(task_id, number, answer_buffer)

    variant_bodies.append(variant_header(variant_no) + task_buffer.getvalue())

preamble = r"""\documentclass[11pt,a4paper]{article}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[polish]{babel}
\usepackage{lmodern}
\usepackage[a4paper,margin=2cm,headheight=15pt]{geometry}
\usepackage{amsmath,amssymb,amsfonts,mathtools}
\usepackage{graphicx}
\usepackage{array}
\usepackage{fancyhdr}
\usepackage{xcolor}
\setlength{\parindent}{0pt}
\setlength{\parskip}{2pt}
\emergencystretch=2em
\sloppy
\newcommand{\RR}{\mathbb{R}}
\newcommand{\QQ}{\mathbb{Q}}
\newcommand{\FF}{\mathbb{F}}
\newcommand{\ZZ}{\mathbb{Z}}
\newcommand{\NN}{\mathbb{N}}
\newcommand{\N}{\mathbb{N}}
\newcommand{\CC}{\mathbb{C}}
\newcommand{\vv}[1]{\overrightarrow{#1}}
\newcommand{\question}[2][]{\par\medskip\noindent\textbf{Zadanie #1.}\quad #2\par\smallskip}
\newcommand{\sol}{\textbf{Rozwiązanie:}}
\pagestyle{fancy}
\fancyhf{}
\lhead{Generator SageMath}
\rhead{""" + latex_escape(config["course_name"]) + r"""}
\cfoot{\thepage}
\rfoot{\scriptsize seed: """ + str(seed) + r"""}
\begin{document}
"""

body = ("\n\\clearpage\n").join(variant_bodies)
answers = ""
if config.get("include_answers", True):
    answers = r"""
\clearpage
\section*{Odpowiedzi i wyniki generowane automatycznie}
\small
""" + answer_buffer.getvalue()

tex_source = preamble + body + answers + "\n\\end{document}\n"

work_dir = output_pdf.parent / "latex"
work_dir.mkdir(parents=True, exist_ok=True)
tex_path = work_dir / "main.tex"
tex_path.write_text(tex_source, encoding="utf-8")

command = [
    "pdflatex",
    "-interaction=nonstopmode",
    "-halt-on-error",
    "-file-line-error",
    "-output-directory",
    str(work_dir),
    str(tex_path),
]
last = None
for _ in range(2):
    last = subprocess.run(command, cwd=work_dir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    if last.returncode != 0:
        break

compiled = work_dir / "main.pdf"
if last is None or last.returncode != 0 or not compiled.exists():
    log_path = work_dir / "main.log"
    log = log_path.read_text(encoding="utf-8", errors="replace") if log_path.exists() else (last.stdout if last else "")
    sys.stderr.write(log[-12000:])
    raise SystemExit(2)

output_pdf.parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(compiled, output_pdf)
print(json.dumps({"status": "ok", "seed": seed, "output": str(output_pdf)}, ensure_ascii=False))
