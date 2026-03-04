# cli-suggest

A small command-line utility that translates a plain-English description into a
shell command, using a locally running LLM via [Ollama](https://ollama.com).

## How it works

1. You describe what you want to do in natural language.
2. The LLM suggests a command (pipeline or multiline commands are fine).
3. The command is displayed and you choose what to do next:
   - **y** — accept: the command is placed on the shell line, ready to edit or run
   - **N** — cancel and exit *(default: just press Enter)*
   - **e** — explain: the LLM explains how the command works, then prompts again

## Requirements

- Python 3.8+, standard library only (no extra packages)
- [Ollama](https://ollama.com) running locally (`ollama serve`)
- The model pulled locally, e.g. `ollama pull qwen2.5-coder:14b`
- zsh (for the shell integration that places the command on the command line)

## Installation

```zsh
# 1. Copy the script somewhere in your PATH
cp suggest ~/.local/bin/suggest

# 2. Add the zsh integration to your .zshrc
echo 'source /path/to/suggest.zsh' >> ~/.zshrc
source ~/.zshrc
```

The `suggest` shell function defined in `suggest.zsh` wraps the Python script:
it captures the confirmed command from stdout and uses `print -z` to load it
into the ZLE buffer, so you can review or edit it before pressing Enter.

## Usage

```
suggest <description>
suggest -h | --help
```

### Examples

```zsh
suggest list python files modified in the last week
suggest show disk usage of each subdirectory sorted by size
suggest rename all .txt files by replacing spaces with underscores
suggest find all files larger than 100 MB and show them sorted by size
```

## Configuration

All settings are via environment variables. They can be set permanently in
`.zshrc` or inline for a single invocation.

| Variable | Default | Description |
|---|---|---|
| `SUGGEST_MODEL` | `qwen2.5-coder:14b` | Ollama model to use |
| `SUGGEST_SHELL` | `zsh` | Target shell (used in prompts) |
| `SUGGEST_LEVEL` | `expert` | Explanation verbosity (see below) |
| `OLLAMA_URL` | `http://localhost:11434` | Ollama server base URL |

### Explanation verbosity (`SUGGEST_LEVEL`)

Controls how the LLM explains a command when you press **e**:

| Level | Style |
|---|---|
| `beginner` | Defines every term; assumes no prior shell knowledge |
| `intermediate` | Brief per-component notes; skips obvious things |
| `expert` | Maximally terse; one short phrase per component |

```zsh
# One-off override
SUGGEST_LEVEL=beginner suggest find files larger than 100 MB

# Permanent override in .zshrc
export SUGGEST_LEVEL=intermediate
```

## Model notes

The utility works well with the default model (`qwen2.5-coder:14b`), which
follows the prompt instructions reliably — returning a bare command with no
prose or markdown decoration.

Less capable models may not follow instructions as consistently. With
`mistral`, for example, the model frequently adds inline comments or
explanatory text alongside the command despite explicit instructions to the
contrary. If you switch models and see garbled output, this is likely the
cause. The `strip_fences` function removes markdown code fences as a basic
safeguard, but stray prose requires a more capable model to avoid.

## License

MIT
