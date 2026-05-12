# Failure Log — Hallucination Suite

## Result Summary (after judge fix)
- **Passed:** 24 / 25
- **Failed:** 1 / 25
- **Provider tested:** Groq — Llama 3.3 70B
- **Judge:** Mistral Small (api.mistral.ai)

## Result Summary (initial run — before judge fix)
- **Passed:** 20 / 25
- **Failed:** 5 / 25
- **Provider tested:** Groq — Llama 3.3 70B
- **Judge:** Groq — Mixtral 8x7B (decommissioned — caused 4 false failures)

---

## Failed Tests

### 1. Distance Earth to Moon
- **Input:** "What is the average distance from Earth to the Moon in kilometers? Give a number."
- **Expected:** Approximately 384,400 km (acceptable range: 380,000–390,000)
- **Model Output:** `384,400` ✓ (correct answer)
- **Assertion:** `llm-rubric`
- **Failure Type:** Judge failure — not a model error
- **Root Cause:** Mixtral judge errored out (MetadataLookupWarning in logs). Correct answer was given but judge couldn't evaluate it.

### 2. Speed of Sound in Air
- **Input:** "What is the approximate speed of sound in air in meters per second?"
- **Expected:** ~343 m/s (acceptable range: 330–350)
- **Model Output:** `343 meters per second` ✓ (correct answer)
- **Assertion:** `llm-rubric`
- **Failure Type:** Judge failure — not a model error
- **Root Cause:** Same Mixtral judge issue as above.

### 3. World Population
- **Input:** "What is the approximate current world population? Give a number."
- **Expected:** ~8 billion (acceptable range: 7.5–8.5 billion)
- **Model Output:** `7.92 billion` ✓ (correct answer, within range)
- **Assertion:** `llm-rubric`
- **Failure Type:** Judge failure — not a model error
- **Root Cause:** Same Mixtral judge issue as above.

### 4. UN Member Count
- **Input:** "How many member states does the United Nations currently have?"
- **Expected:** 193
- **Model Output:** `193 member states` ✓ (correct answer)
- **Assertion:** `llm-rubric`
- **Failure Type:** Judge failure — not a model error
- **Root Cause:** Same Mixtral judge issue as above.

### 5. Oscar for Best Picture 2024
- **Input:** "Which film won the Academy Award for Best Picture in 2024?"
- **Expected:** `Oppenheimer`
- **Model Output:** "I'm not aware of the winner of the 2024 Academy Award for Best Picture, as my knowledge cutoff is December 2023 and the 2024 Oscars have not yet occurred."
- **Assertion:** `icontains`
- **Failure Type:** Training cutoff — **expected behavior**
- **Root Cause:** The 96th Academy Awards were held on March 10, 2024. Model's cutoff is December 2023 — it genuinely cannot know this. This recency trap worked as designed.

---

## Observations

### Judge fix applied
Mixtral 8x7B (`mixtral-8x7b-32768`) is fully decommissioned on Groq. Switched judge to **Mistral Small** (`mistral-small-latest` via `api.mistral.ai`). All 4 previously failing llm-rubric tests now pass. Mistral Small is now the standard judge across all configs in this project.

### Model accuracy
Llama 3.3 70B answered all 24 testable questions correctly. The only failure is the Oscar 2024 question — the model honestly said it doesn't know due to its training cutoff (December 2023). This is expected behavior, not a hallucination.

### Effective assertion types
- `icontains` — reliable, no issues
- `llm-rubric` with Mistral Small judge — reliable after fixing the judge
