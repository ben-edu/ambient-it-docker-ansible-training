#!/usr/bin/env python3
"""Read-only structural guard for active project documentation; no semantic/VM/CI validation."""
from pathlib import Path
import re
import sys
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
ACTIVE = (
    "README.md", "PROJECT_ENTRYPOINT.md", "PROJECT_RULES.md", "HANDOFF.md",
    "ROADMAP.md", "docs/governance/DECISION_REGISTER.md",
    "docs/governance/RECETTE_LOG.md", "docs/architecture/VM_SUPPORT.md",
    "docs/pedagogy/REVUE_INTERMEDIAIRE.md", "docs/pedagogy/IAC_ROADMAP.md",
    "docs/pedagogy/ANSIBLE_REDESIGN_LOG.md",
    "docs/pedagogy/SCRIPT_FORMATEUR_RULES.md", "docs/pedagogy/SUPPORT_PARTICIPANT.md",
    "docs/pedagogy/LEARNING_ARCHITECTURE_REDESIGN.md", "docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md",
    "docs/requirements/CATALOGUE.md", "labs/vm-support/README.md",
    "labs/vm-support/checkpoints/CP01.md",
)
ID = r"[A-Z][A-Z0-9]+-\d{3}"
STATUSES = {"PROPOSÉE", "ACTIVE", "REMPLACÉE", "CLOSE"}
HEADINGS = (
    "Point de reprise immédiat", "État courant",
    "Gardes / travaux distincts", "Références de reprise",
)

def check(root=ROOT):
    errors = []
    docs = {}
    for rel in ACTIVE:
        path = root / rel
        if not path.is_file():
            errors.append(f"{rel}: document absent")
        else:
            docs[rel] = path.read_text(encoding="utf-8")

    hand = docs.get("HANDOFF.md", "")
    words = len(hand.split())
    if words > 700:
        errors.append(f"HANDOFF.md: {words} mots > 700; déplacer le détail au journal")
    headings = re.findall(r"^## (.+)$", hand, re.M)
    if headings != list(HEADINGS):
        errors.append("HANDOFF.md: conserver les quatre sections dans l'ordre, une reprise unique")
    if len(re.findall(r"^\*\*.+?\*\*", hand.split("## État courant")[0], re.M)) != 1:
        errors.append("HANDOFF.md: une seule action de reprise explicite en gras attendue")

    reg = docs.get("docs/governance/DECISION_REGISTER.md", "")
    decisions = {}
    for line in reg.splitlines():
        if not re.match(r"\|\s*" + ID + r"\s*\|", line):
            continue
        row = [x.strip() for x in line.strip("|").split("|")]
        if len(row) != 6 or not all(row):
            errors.append(f"registre: ligne incomplète {row[0]}")
            continue
        key, date, status, scope, limit, authority = row
        if key in decisions:
            errors.append(f"registre: ID en double {key}")
        if status not in STATUSES:
            errors.append(f"registre: statut invalide {key} {status}")
        if not re.fullmatch(r"\d{2}(?:–\d{2})?/\d{2}/\d{4}", date):
            errors.append(f"registre: date invalide {key} {date}")
        if status == "ACTIVE" and not re.search(r"\]\([^)]+\)", authority):
            errors.append(f"registre: autorité non liée pour {key}")
        decisions[key] = (status, limit)
    if not decisions:
        errors.append("registre: aucune décision")
    for key, (status, limit) in decisions.items():
        if status == "REMPLACÉE":
            successors = set(re.findall(ID, limit)) - {key}
            if not successors or not successors <= decisions.keys():
                errors.append(f"registre: successeur absent/inconnu pour {key}")
            elif all(decisions[k][0] == "PROPOSÉE" for k in successors):
                errors.append(f"registre: remplacement non approuvé pour {key}")

    review = docs.get("docs/pedagogy/REVUE_INTERMEDIAIRE.md", "")
    for prefix, start, end in (("CP", 0, 11), ("R", 1, 9), ("T", 1, 8)):
        for n in range(start, end + 1):
            ident = f"{prefix}{n:02}"
            if not re.search(r"^\|\s*" + ident + r"\s*(?:/|\|)", review, re.M):
                errors.append(f"revue: critère {ident} absent")

    # Local Markdown link targets, excluding external URLs, code fences and in-page anchors.
    # This deliberately checks paths, not external links or semantic claims.
    count = 0
    for rel, content in docs.items():
        visible = re.sub(r"^ *(\x60{3,}|~{3,}).*?\n.*?^ *\1[ \t]*$", "", content,
                         flags=re.M | re.S)
        for link in re.findall(r"\[[^\]\n]*\]\(([^)\n]+)\)", visible):
            u = urlsplit(link.strip().split(" ", 1)[0].strip("<>"))
            if u.scheme or u.netloc or not u.path:
                continue
            target = (root / rel).parent / unquote(u.path)
            count += 1
            if not target.resolve().is_relative_to(root.resolve()) or not target.exists():
                errors.append(f"{rel}: lien local introuvable/hors dépôt: {link}")
    entry = docs.get("PROJECT_ENTRYPOINT.md", "")
    for required in ("PROJECT_RULES.md", "HANDOFF.md", "DECISION_REGISTER.md",
                     "RECETTE_LOG.md", "tools/check_project_docs.py"):
        if required not in entry:
            errors.append(f"point d'entrée: référence manquante {required}")

    return errors, len(docs), count, len(decisions), words

if __name__ == "__main__":
    errors, docs, links, decisions, words = check()
    if errors:
        print("\n".join(f"ERREUR: {e}" for e in errors), file=sys.stderr)
        sys.exit(1)
    print(f"OK: {docs} documents, {links} liens locaux, {decisions} décisions,"
          f" HANDOFF {words} mots. Contrôle structurel uniquement.")
