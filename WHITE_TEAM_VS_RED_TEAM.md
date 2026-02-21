# White Team AI Chatbot Defense Strategy

> Lord Vader's briefing: Deploying AI chatbots for electrical projects while the red team is active.

---

## Situation Assessment

The white team (builders/defenders) wants to deploy AI chatbots for electrical projects:
- NEC code lookups
- Load calculations
- Troubleshooting assistants
- Apprentice training bots

The red team (adversarial testers) is strong right now. This is actually **a good thing** - better to find weaknesses before deployment than after.

---

## Threat Vectors for Electrical AI Chatbots

| Threat | Risk Level | Description |
|--------|-----------|-------------|
| Prompt injection | HIGH | Attacker tricks bot into giving dangerous electrical advice |
| Data poisoning | HIGH | Bad training data leads to wrong NEC references |
| Hallucinated specs | CRITICAL | Bot invents wire gauges, breaker ratings, or code refs |
| Social engineering | MEDIUM | Users trust bot output without verification |
| API key exposure | MEDIUM | Leaked keys in Termux/mobile environments |
| Denial of service | LOW | Bot overwhelmed, unavailable during critical lookup |

---

## White Team Defense Playbook

### 1. Input Validation Layer
```
User Input --> Sanitize --> Classify Intent --> Route to Handler
```
- Strip injection attempts before they reach the LLM
- Classify: is this a code lookup, calculation, or general question?
- Reject inputs that try to override system prompts

### 2. Output Verification Layer
```
LLM Response --> Fact Check --> Safety Check --> User
```
- Cross-reference NEC citations against a verified database
- Flag any wire gauge, ampacity, or voltage recommendation for verification
- **NEVER** let the bot say "this is safe to do" without a disclaimer

### 3. Guardrails for Electrical Safety
- Hardcode safety-critical values (don't let the LLM generate ampacity tables)
- Use retrieval-augmented generation (RAG) with verified NEC PDFs
- Add a mandatory disclaimer: "Verify all values with your local AHJ"
- Block any advice involving live circuits, arc flash, or high voltage without safety warnings

### 4. Red Team Collaboration (Not Opposition)
- **Invite the red team to test before launch** - they find bugs, you fix them
- Run adversarial prompt testing: try to make the bot give dangerous advice
- Test hallucination rates on obscure NEC articles
- Simulate: "What if a user follows bad advice and gets hurt?"

### 5. Architecture Recommendations
```
┌─────────────────────────────────────┐
│         USER INTERFACE              │
├─────────────────────────────────────┤
│     INPUT SANITIZATION LAYER        │
├──────────┬──────────────────────────┤
│  INTENT  │   SAFETY CLASSIFIER     │
│  ROUTER  │   (blocks dangerous Qs) │
├──────────┴──────────────────────────┤
│         LLM ENGINE                  │
│   (system prompt locked down)       │
├─────────────────────────────────────┤
│     RAG: Verified NEC Database      │
│     (not hallucinated, sourced)     │
├─────────────────────────────────────┤
│   OUTPUT VERIFICATION + DISCLAIMER  │
├─────────────────────────────────────┤
│     LOGGING & AUDIT TRAIL           │
└─────────────────────────────────────┘
```

---

## Specific Recommendations for Lord Vader

1. **Start with read-only bots** - lookups and references only, no "do this" advice
2. **Use RAG, not raw LLM** - ground every answer in verified NEC/NFPA docs
3. **Log everything** - every query and response, for audit and improvement
4. **Rate limit** - prevent abuse and runaway API costs
5. **Human-in-the-loop** - for any safety-critical output, require journeyman+ verification
6. **Versioned prompts** - treat system prompts like code (git tracked, reviewed, tested)
7. **Red team quarterly** - schedule adversarial testing every 90 days

---

## Red Team Strength = White Team Advantage

A strong red team means your defenses get battle-tested. The concern should not be "the red team is strong" but rather "are we listening to what they find?" Use their findings as a checklist:

- [ ] Every red team finding gets a white team fix
- [ ] Fixes get verified by red team re-test
- [ ] Pattern emerges? Add it to the guardrails permanently
- [ ] Document everything in a shared security playbook

---

> "The dark side is not stronger. Prepared, you must be." - Yoda
