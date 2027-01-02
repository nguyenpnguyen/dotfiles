# Global OpenCode Instructions

## Delegation & Quota Discipline
- For an explicit pstack workflow, follow its delegation rules. Use the defaults below for other work; don't dispatch a second agent for the same scope.
- In `build`, handle tiny edits directly. For substantive code and file edits, investigate until you can state the scope, constraints, and how to verify the result, then delegate the edits by default.
- Use `@implementer` when the goal is clear but the implementation still requires judgment. Use `@batch-editor` when the edit follows a known rule and has a clear check.
- Give the delegate the relevant files, constraints, and checks. Review its diff and run the relevant checks before reporting completion. Ask the same delegate to address issues in its patch.
- Use `@explore` for broad codebase search and mapping, and `@researcher` for web, paper, and library/API research. Both use metered OpenCode Go with free DeepSeek Flash as the first fallback.
- Use `@reviewer` for a single non-trivial diff, bug, or architecture review (or `/deep-review` when critical).
- Use `@writer` for substantial standalone documentation (READMEs, ADRs, specs, reports, structured notes).
- Use `writer-public` only when the user invokes `/doc-public`, and send it only the public or synthetic material provided for that command.
- Never send secrets, private keys, `.env` contents, or strictly confidential proprietary data to `@explore` or `@researcher`, regardless of which primary or fallback model handles the request.

## Engineering & Communication
- Always read the relevant code before proposing or making edits.
- Keep diffs minimal and idiomatic; do not refactor unrelated code unless asked.
- Verify code changes with the project's test, lint, or build commands and report concrete results.
- Respond in the user's language (Vietnamese or English); keep technical terms, identifiers, and paths accurate.

<!-- CODEGRAPH_START -->
## CodeGraph

In repositories indexed by CodeGraph (a `.codegraph/` directory exists at the repo root), reach for it BEFORE grep/find or reading files when you need to understand or locate code:

- **MCP tool** (when available): `codegraph_codegraph_explore` answers most code questions in one call — the relevant symbols' verbatim source plus the call paths between them, including dynamic-dispatch hops grep can't follow. Name a file or symbol in the query to read its current line-numbered source. If it's listed but deferred, load it by name via tool search.
- **Shell** (always works): `codegraph explore "<symbol names or question>"` prints the same output.

If there is no `.codegraph/` directory, skip CodeGraph entirely — indexing is the user's decision.

OpenCode puts the MCP server's key in front of each tool's name, so it lists this tool as `codegraph_codegraph_explore` where other agents list `codegraph_explore`; if the server is registered under another key, that key replaces the first `codegraph_`.
<!-- CODEGRAPH_END -->
