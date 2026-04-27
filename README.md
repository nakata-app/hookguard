# hookguard

**Pre-push git hook that scans for fabricated attributions and leaked secrets.**

Two checks, both warn-only (never blocks the push):

1. **Person + role claims**, catches fabricated names in docs
   ```
   [hookguard] person+role claims, verify these are fictional:
     README.md:22  (Ben Sigman)
       - An LLM names a person ("Ben Sigman is the lead developer of MemPalace").
   ```

2. **API key / secret patterns**, catches accidentally committed credentials
   ```
   [hookguard] possible API keys / secrets detected:
     .env:3  [OpenAI]
       OPENAI_API_KEY=sk-pro***
   ```

Detected secret types: OpenAI, Anthropic, AWS (key ID + secret), GitHub tokens, HuggingFace, Stripe live keys, SendGrid, Google API, NVIDIA NIM, generic JWTs.

## Install

**Global** (applies to every repo on this machine):

```bash
git clone https://github.com/nakata-app/hookguard
cd hookguard
bash install.sh
```

**Single repo**:

```bash
bash install.sh local
```

**Manual**:

```bash
mkdir -p ~/.git-templates/hooks
cp pre-push ~/.git-templates/hooks/pre-push
chmod +x ~/.git-templates/hooks/pre-push
git config --global core.hooksPath ~/.git-templates/hooks
```

## Notes

- Push is never blocked, hookguard warns, you decide.
- Secret lines containing `example`, `placeholder`, `your_key`, `<...>`, or `****` are skipped.
- AWS 40-char secret pattern has false positive risk on base64 content, review carefully.

## License

MIT
