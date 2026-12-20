# Jalebi

Jalebi is a small Go CLI for getting a quick overview of a software project.

It scans a project directory to report its structure, top programming languages, and developer notes such as `TODO`, `FIXME`, `BUG`, `REFACTOR`, `HACK`, and `NOTE`.

<p align="center">
  <img src="assets/demo.gif" alt="Jalebi CLI Demo" width="900"/>
</p>

## Project Status

Jalebi is currently in ***maintenance mode***.

The project is stable and usable. Development is focused on bug fixes, compatibility updates, and occasional maintenance rather than new features.

Issues and contributions are still welcome.

## What it offers

- Validates the project path before scanning.
- Recursively counts files and directories.
- Skips common directories such as `.git`, `node_modules`, and `bin`.
- Detects developer-note markers in supported source and project files.
- Reports the top three programming languages found in the project.
- Shows the file, line, column, tag, and surrounding line for each detected note.
- Supports selecting the analysis type with `--type`.
- Supports ignoring files or directories with `--ignore`.
- Supports limiting tag occurrences with `--limit` (`0` means unlimited).
- Supports filtering developer-note markers with `--tag`.
- Supports filtering tag scans by language with `--lang`.
- Supports `--help` / `-h` and `--version` / `-v`.
- Supports graceful cancellation while scanning.
- Handles oversized lines during tag scanning without aborting the entire analysis. *(Previously failed while scanning minified files, but now it drain tokens.)*

## Installation

### Go install

Requires Go 1.27.1 or newer.

If you already have Go installed, install Jalebi directly:

```bash
go install github.com/bhardwaj-shubham/jalebi/cmd/jalebi@latest
```

Make sure your Go binary directory is included in your `PATH`.

### Windows (WinGet)

Jalebi is available through the Windows Package Manager (WinGet).

Install:

```powershell
winget install ItsB.Jalebi
```

Upgrade:

```powershell
winget upgrade ItsB.Jalebi
```

### macOS (Homebrew)

Install using:

```bash
brew install --cask bhardwaj-shubham/tap/jalebi
```

### Download a binary

Download the latest release for your platform from [GitHub Releases](https://github.com/bhardwaj-shubham/jalebi/releases).

Jalebi provides prebuilt release binaries for Linux, macOS, and Windows.

On Linux and macOS, make the binary executable and move it to a directory in your `PATH`. Then run:

```bash
jalebi /path/to/project
```

On Windows, run `jalebi.exe` from your terminal or add its directory to `PATH` to invoke it from anywhere.

## Usage

Analyze a project with all available features:

```bash
jalebi /path/to/project
```

The default analysis type is `all`, which runs all three analyses.

### Select an analysis type

Run only a specific analysis:

```bash
jalebi --type files /path/to/project
jalebi --type languages /path/to/project
jalebi --type tags /path/to/project
```

### Ignore files and directories

Ignore files or directories by name:

```bash
jalebi --ignore 'prisma|generated|dist' /path/to/project
```

Multiple ignore patterns can be provided as a single string separated by `|` (pipe) characters.

### Filter developer-note markers

Filter tags by type:

```bash
jalebi --type tags --tag 'TODO|FIXME' /path/to/project
```

### Filter by programming language

Filter tag scanning by language:

```bash
jalebi --type tags --lang 'go|python' /path/to/project
```

### Limit matching occurrences

Limit the number of matching tag occurrences:

```bash
jalebi --type tags --tag TODO --limit 10 /path/to/project
```

The `--limit` option defaults to `0`, meaning unlimited.

### Combine filters

Combine tag, language, and occurrence-limit filters:

```bash
jalebi --type tags --tag 'TODO|FIXME' --lang 'go|typescript' --limit 20 /path/to/project
```

The `--tag` and `--lang` options accept pipe-separated values. Values are case-insensitive, duplicate selections are ignored, and unsupported values are rejected.

Language filtering applies only to tag scanning. With the default `all` analysis, file and language statistics remain complete even when a tag limit is reached.

## Limitations

Jalebi is designed to provide a lightweight project overview, but there are some trade-offs to be aware of:

### Memory usage

File contents are processed line by line, but collected analysis results, including project information and developer-note matches, are retained in memory before being displayed.

Large projects or projects containing many matching tags can cause temporary increases in memory usage.

You can use `--limit` to cap the number of matching developer-note occurrences:

```bash
jalebi --type tags --tag 'TODO|FIXME' --limit 20 /path/to/project
```

Keep in mind that `--limit` bounds matching tag occurrences, not total process memory usage.

### Project-specific exclusions

Jalebi skips a small set of common directories, such as `.git`, `node_modules`, and `bin`.

However, it does not automatically identify every framework-specific, generated, vendor, or build directory. Different projects have different structures, so you may need to configure exclusions using `--ignore`.

For example:

```bash
jalebi --ignore 'generated|dist|coverage|vendor' /path/to/project
```

You can provide multiple ignore patterns in a single pipe-separated string.

These limitations reflect Jalebi's intentionally simple approach to project analysis. Use the available filters and ignore patterns to adjust the scan to your project's structure and requirements.

## Build locally

### Requirements

- Go 1.27.1 or newer.

Clone the repository and run:

```bash
go run ./cmd/jalebi /path/to/project
```

Build a local binary:

```bash
go build -o jalebi ./cmd/jalebi
```

Run tests:

```bash
go test ./...
```

## Engineering decisions

Jalebi is intentionally kept small and incremental. Some of the implementation decisions include:

- **Single project traversal** - file statistics, language statistics, and the requested analyses are collected during a single `filepath.WalkDir` traversal instead of walking the project separately for each analysis.
- **Streaming file reads** — use `bufio.Reader` to process files line by line instead of loading complete files into memory.
- **Byte-based marker matching** — use byte searching and explicit word-boundary checks for fixed developer-note markers instead of introducing regular expressions.
- **Context-based cancellation** — pass `context.Context` through the analysis operations so a scan can stop cooperatively.
- **Focused file scanning** — only inspect known source/project file types when searching for developer notes rather than attempting to parse every file.
- **Automated releases** — use GitHub Actions and GoReleaser to build and publish release binaries for supported platforms.

## Why we built it

Jalebi started as a small project for learning Go by building something useful rather than following isolated examples.

The project is also a way to explore software and systems concepts incrementally, including filesystem traversal, file I/O, streaming, cancellation, and concurrency as the project evolves.

## Issues & contributions

Found a bug or have an idea for improving Jalebi?

Open an issue or submit a pull request on GitHub.

## License

Jalebi is licensed under the MIT [LICENSE](LICENSE).
