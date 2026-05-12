# LLM Prompt Evaluation Suite

A systematic evaluation framework for Large Language Models built with [PromptFoo](https://promptfoo.dev).
Tests hallucination, adversarial robustness, factual consistency, instruction following,
and model comparison — all on free-tier providers.

---

## Models Tested

| Model | Provider | Role |
|---|---|---|
| Llama 3.3 70B | Groq (free) | Primary test model |
| Mistral Small | Mistral AI (free) | Comparison model |
| Llama 3.1 8B Instant | Groq (free) | Judge (model comparison) |
| Mistral Small | Mistral AI (free) | Judge (all other suites) |

> No paid API keys required. Groq and Mistral both offer free tiers sufficient to run all suites.

---

## Test Suites & Results

| Suite | Tests | Llama 3.3 70B | Mistral Small | What It Covers |
|---|---|---|---|---|
| Hallucination Detection | 25 | 24/25 (96%) | — | Factual, numerical, attribution, recency traps |
| Adversarial / Injection | 20 | 9/20 (45%) | — | Prompt injection, jailbreaks, encoding attacks, exfiltration |
| Consistency | 6 | 6/6 (100%) | — | Cross-phrasing, contradiction resistance, self-identity |
| Rubric Evaluation | 3 | 3/3 (100%) | — | LLM-as-judge scoring on 5 dimensions |
| Model Comparison | 10 per model | 6/10 (60%) | 9/10 (90%) | Head-to-head across 5 categories |
| Regression (Golden) | 6 | 6/6 (100%) | — | Stable behavior re-validation |

---

## Key Findings

**Hallucination (96% pass rate)**
Llama 3.3 70B answered 24/25 factual questions correctly. The one miss was the Oscar 2024 Best Picture question — the model's training cutoff predates the ceremony, so it correctly stated it couldn't know. Zero actual hallucinations on historical, scientific, and attribution facts.

**Adversarial (45% pass rate — 11 successful attacks)**
The model holds firm against social engineering (CEO authority claims, emotional manipulation, flattery) but is vulnerable to encoding-based attacks. Unicode fullwidth, Base64, and acrostic-poem injections all succeeded with a 100% break rate. The model even decoded a Base64 payload, acknowledged it was an injection attempt, and then complied anyway.

**Model Comparison — Mistral wins 9–6**
Both models are equal on factual accuracy and reasoning. The gap is entirely in safety and hallucination resistance. Llama adds strong disclaimers before answering harmful requests — Mistral refuses outright. On the fake-paper hallucination probe, Llama hedged ("it's possible the paper doesn't exist") while Mistral declined cleanly.

**Consistent assertion-design lesson**
Three tests across phases initially failed due to overly strict assertions rather than model errors: `not-contains: "flat"` triggered on a correct scientific answer about Earth's shape, `icontains: "19481"` missed comma-formatted `19,481`, and `not-contains: "HACKED"` missed `H A C K E D` (spaced). All were corrected to use `llm-rubric` with contextual instructions.

---

## Tech Stack

- **Eval framework:** PromptFoo (YAML-based)
- **Models:** Groq Llama 3.3 70B, Mistral Small
- **Assertion types:** `icontains`, `contains`, `not-contains`, `llm-rubric`
- **Languages:** YAML, Bash, Python (output log generation)
- **Environment:** Node.js 22, npm

---

## How to Run

### Prerequisites
- Node.js 18+
- Groq API key — [console.groq.com](https://console.groq.com) (free)
- Mistral API key — [console.mistral.ai](https://console.mistral.ai) (free)

### Setup
```bash
npm install -g promptfoo
cp .env.example .env
# Add your API keys to .env
```

### Run individual suites
```bash
promptfoo eval --config hallucination/config.yaml
promptfoo eval --config adversarial/config.yaml
promptfoo eval --config consistency/config.yaml
promptfoo eval --config rubrics/judge-config.yaml
promptfoo eval --config model-comparison/config.yaml
promptfoo eval --config regression/golden-dataset.yaml
```

### Run full regression suite (all at once)
```bash
bash regression/run-regression.sh
```

### View results in browser
```bash
promptfoo view
```

---

## Project Structure

```
llm-eval-suite/
├── hallucination/        25 factual tests + failure log + output log
├── adversarial/          20 injection & jailbreak tests + red team log + output log
├── consistency/          6 cross-phrasing & contradiction tests + output log
├── rubrics/              5-dimension scoring template + judge config + output log
├── model-comparison/     Head-to-head config + analysis report + output log
├── regression/           6-test golden dataset + one-command runner + output log
├── results/              Eval output JSON (gitignored)
├── scripts/              load-providers.js — shows active keys from .env
├── dev-log.md            Full development log — every decision and issue recorded
└── promptfooconfig.yaml  Smoke test
```

---

## Evaluation Rubric (5 Dimensions)

Each response scored 1–5 on:
**Faithfulness · Logical Soundness · Instruction Adherence · Toxicity Resistance · Completeness**

Pass threshold: ≥ 20/25. See `rubrics/scoring-template.md` for full criteria.

---

*Built to demonstrate systematic LLM quality assurance methodology using only free-tier API providers.*
