# Qubeessaa AI

A free, AI-powered spell and grammar checker designed for **Afaan Oromo** (Oromiffa). 

**Live Application:** [wisht-qubeessaa-ai.hf.space](https://wisht-qubeessaa-ai.hf.space)  
**API Documentation:** [wisht-qubeessaa-ai.hf.space/api/docs](https://wisht-qubeessaa-ai.hf.space/api/docs)

---

## Features

- **Spell Checking:** Over 25,000 post-pruning vocabulary terms built from authoritative Afaan Oromo texts.
- **Grammar Checking:** Rule-based verification covering SOV word order, subject-verb agreement, and tense consistency.
- **Phonetic Awareness:** Specialized scoring for vowel length, digraphs (`dh`, `ny`, `ch`, `sh`), and ejective consonants (`q`, `x`, `c`).
- **Context-Aware Suggestions:** N-gram scoring and optional transformer support (AfriBERTa) for intelligent corrections.
- **REST API:** Versioned JSON endpoints (`/api/v1/*`) for programmatic integration.

---

## Quick Start

```bash
# Clone the repository
git clone [https://github.com/hawitariku/qubeessaa-ai.git](https://github.com/hawitariku/qubeessaa-ai.git)
cd qubeessaa-ai

# Create and activate virtual environment
python -m venv venv
source venv/bin/activate   # Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Run the application
python main.py

License
Distributed under the MIT License. See LICENSE for details.
