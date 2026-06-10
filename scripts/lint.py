#!/usr/bin/env python3
"""
lint.py — Validate the Council system for internal consistency.

The council's _meta files repeatedly reference a "lint" that cross-checks agent
frontmatter against phases.json, guilds.md, and the registry. This is that lint.
Pure stdlib — no pip installs.

Checks performed:
  1. Every agent file has the required frontmatter fields.
  2. `name:` matches the filename.
  3. `council: true` is present.
  4. Every phase listed in an agent's frontmatter is a valid phase (phases.json).
  5. Bidirectional phase consistency:
       agent lists phase P  <=>  phases.json default_subscribers[P] lists agent.
     (proposer is a template and is exempt from the "must be subscribed" half.)
  6. tier is one of T1/T2/T3; model is one of sonnet/opus/haiku.
  7. Guild integrity: a T3 with sponsor S must appear in S's guild (guilds.md),
     and every guild member must exist as an agent file.
  8. Agent count sanity (expects 54 by default).

Usage:
  python3 scripts/lint.py                 # lint the repo (./agents, ./council/_meta)
  python3 scripts/lint.py --claude-dir ~/.claude   # lint an installed copy
  python3 scripts/lint.py --quiet         # only print failures + final summary

Exit code 0 = clean, 1 = problems found.
"""
import argparse, json, os, re, sys

C = {"red":"\033[1;31m","grn":"\033[1;32m","yel":"\033[1;33m","cyn":"\033[1;36m","off":"\033[0m"}
def color(k, s): return f"{C[k]}{s}{C['off']}" if sys.stdout.isatty() else s

VALID_PHASES = {
    "watch","pre-flight-self-select","pre-flight-vote","frame","background",
    "proposals","critique","response","domain-check","arbitration","record",
}
REQUIRED_FIELDS = ["name","description","tools","model","tier","phases","sponsor","council"]
TEMPLATE_AGENTS = {"proposer"}  # spun per-question; exempt from subscriber back-check

def parse_frontmatter(path):
    with open(path) as f:
        text = f.read()
    m = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not m:
        return None
    fm = {}
    for line in m.group(1).splitlines():
        if ":" not in line:
            continue
        k, _, v = line.partition(":")
        fm[k.strip()] = v.strip()
    return fm

def parse_list(v):
    v = (v or "").strip()
    if v.startswith("["):
        v = v[1:-1]
    return [x.strip().strip('"').strip("'") for x in v.split(",") if x.strip()]

def load_phase_subscribers(meta_dir):
    with open(os.path.join(meta_dir, "phases.json")) as f:
        data = json.load(f)
    return {p: set(info.get("default_subscribers", [])) for p, info in data["phases"].items()}

def load_guilds(meta_dir):
    """Parse guilds.md markdown table: T1 sponsor -> set(T3 members)."""
    guilds = {}
    path = os.path.join(meta_dir, "guilds.md")
    if not os.path.exists(path):
        return guilds
    with open(path) as f:
        in_table = False
        for line in f:
            if line.strip().startswith("| `") or (line.strip().startswith("|") and "`" in line):
                cells = [c.strip() for c in line.strip().strip("|").split("|")]
                if len(cells) < 2:
                    continue
                sponsors = re.findall(r"`([^`]+)`", cells[0])
                members = re.findall(r"[a-z][a-z0-9-]+", cells[1].replace("`", " "))
                if members == ["no", "guild"] or "no guild" in cells[1]:
                    members = []
                for sp in sponsors:
                    guilds.setdefault(sp, set()).update(m for m in members if m not in ("no","guild"))
    return guilds

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--claude-dir", help="lint an installed copy (e.g. ~/.claude)")
    ap.add_argument("--quiet", action="store_true")
    ap.add_argument("--expect", type=int, default=54, help="expected agent count")
    args = ap.parse_args()

    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    if args.claude_dir:
        base = os.path.expanduser(args.claude_dir)
        agents_dir = os.path.join(base, "agents")
        meta_dir   = os.path.join(base, "council", "_meta")
    else:
        agents_dir = os.path.join(root, "agents")
        meta_dir   = os.path.join(root, "council", "_meta")

    errors, warnings = [], []
    def err(m): errors.append(m)
    def warn(m): warnings.append(m)
    def info(m):
        if not args.quiet: print(m)

    info(color("cyn", f"Linting agents: {agents_dir}"))
    info(color("cyn", f"Against meta:   {meta_dir}\n"))

    subscribers = load_phase_subscribers(meta_dir)
    guilds = load_guilds(meta_dir)

    # Gather all council agents
    council_agents = {}   # name -> frontmatter
    files = sorted(f for f in os.listdir(agents_dir) if f.endswith(".md"))
    for fn in files:
        path = os.path.join(agents_dir, fn)
        fm = parse_frontmatter(path)
        if fm is None:
            continue
        if fm.get("council") != "true":
            continue  # not a council agent; skip silently
        name = fm.get("name", "")
        stem = fn[:-3]
        # check 2: name matches filename
        if name != stem:
            err(f"{fn}: name '{name}' != filename '{stem}'")
        # check 1: required fields
        for field in REQUIRED_FIELDS:
            if field not in fm:
                err(f"{fn}: missing required frontmatter field '{field}'")
        # check 6: tier/model
        if fm.get("tier") not in ("T1","T2","T3"):
            err(f"{fn}: invalid tier '{fm.get('tier')}'")
        if fm.get("model") not in ("sonnet","opus","haiku"):
            err(f"{fn}: invalid model '{fm.get('model')}'")
        # check 4: valid phases
        for p in parse_list(fm.get("phases")):
            if p not in VALID_PHASES:
                err(f"{fn}: invalid phase '{p}'")
        council_agents[stem] = fm

    # check 8: count
    if len(council_agents) != args.expect:
        warn(f"expected {args.expect} council agents, found {len(council_agents)}")

    # check 5: bidirectional phase consistency
    for name, fm in council_agents.items():
        declared = set(parse_list(fm.get("phases")))
        for p in declared:
            subs = subscribers.get(p, set())
            if name not in subs and name not in TEMPLATE_AGENTS:
                err(f"{name}: declares phase '{p}' but phases.json default_subscribers['{p}'] omits it")
    # reverse direction: every subscriber must declare the phase
    for phase, subs in subscribers.items():
        for sub in subs:
            if sub == "researcher":
                continue  # external/reused agent, not shipped as a council file
            if sub not in council_agents:
                warn(f"phases.json '{phase}' lists subscriber '{sub}' with no agent file")
                continue
            declared = set(parse_list(council_agents[sub].get("phases")))
            if phase not in declared:
                err(f"phases.json '{phase}' lists '{sub}' but {sub}.md frontmatter omits it")

    # check 7: guild integrity
    for name, fm in council_agents.items():
        sponsor = fm.get("sponsor", "null")
        if sponsor and sponsor != "null":
            if sponsor not in guilds:
                warn(f"{name}: sponsor '{sponsor}' has no guild entry in guilds.md")
            elif name not in guilds.get(sponsor, set()):
                warn(f"{name}: sponsored by '{sponsor}' but not listed in that guild (guilds.md)")
    for sponsor, members in guilds.items():
        if sponsor not in council_agents and sponsor not in ("proposer",):
            warn(f"guilds.md: sponsor '{sponsor}' has no agent file")
        for m in members:
            if m not in council_agents:
                warn(f"guilds.md: guild member '{m}' (under {sponsor}) has no agent file")

    # Report
    print()
    for w in warnings:
        print(color("yel", f"  warn  {w}"))
    for e in errors:
        print(color("red", f"  FAIL  {e}"))
    print()
    if errors:
        print(color("red", f"✗ {len(errors)} error(s), {len(warnings)} warning(s)"))
        sys.exit(1)
    else:
        print(color("grn", f"✓ clean — {len(council_agents)} agents, {len(warnings)} warning(s)"))
        sys.exit(0)

if __name__ == "__main__":
    main()
