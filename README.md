# 🌀 Mocking Text Generator

Transform any sentence into a chaotic masterpiece of alternating cases! Whether you're channeling meme energy, testing case-insensitive systems, or just mocking your own codebase, this generator delivers randomized casing with flair.

## 📦 Overview

This project offers multiple implementations of the mocking text generator across popular languages:

- 🧑‍💻 PowerShell: `GetMockingText.ps1`
- 🐪 Perl: `get_mocking_text.pl`
- 🐍 Python: `get_mocking_text.py`
- 🐚 Bash: `get_mocking_text.sh`
- 🌐 HTML/JavaScript: [`getMockingText.html`](https://dwhiteplume.github.io/getMockingText.html) — hosted version

Each version randomly alters the casing of alphabetic characters while preserving non-letter characters. The result? A delightfully unpredictable string every time.

## 🛠 Features

- Random casing for each alphabetic character
- Non-letter characters preserved
- Verbose mode for CLI versions (see how each character was processed)
- Cross-platform support
- Web interface for instant mocking

## 🔧 Usage

### PowerShell

```powershell
.\GetMockingText.ps1 -Text "Hello, World!" -Verbose
```

### Perl

```bash
perl get_mocking_text.pl --Text "Mocking is an art form" --Verbose
```

### Python

```bash
python3 get_mocking_text.py --Text "This is fine." --Verbose
```

### Bash

```bash
./get_mocking_text.sh "Why are we like this?" -v
```

### Web Version

Try it instantly in your browser:

👉 [Mocking Text Generator](https://dwhiteplume.github.io/getMockingText.html) — no setup required!

Just type your message and hit **Convert**. The mocking version will appear below.

## 📂 Output Example

Input:
```
Hello, World!
```

Possible Output:
```
HeLLo, wORLd!
```

Verbose Output:
```
VERBOSE: False
VERBOSE: True
VERBOSE: True
VERBOSE: False
VERBOSE: not letter
VERBOSE: False
VERBOSE: True
VERBOSE: True
VERBOSE: False
VERBOSE: not letter
VERBOSE: not letter
```

## 🤹‍♂️ Fun Fact

The mocking text format gained popularity from internet memes, especially the "SpongeBob mocking meme" — now you can generate it programmatically, with style and randomness baked in.

---

Mock boldly, mock often, and remember: alternating cases are a lifestyle.
