# cornshuckin-skills

Agent-written pull requests pad their descriptions and drift off the change. Agent code reviews bury the author in findings nobody acts on, and leave no record of what happened to each one. This repo is building two Claude Code skills to fix that: one reviews a branch until a round comes back clean, and one opens a pull request whose body records that review, finding by finding.

The `pull-requests` plugin has `review-pr`, which runs one review round so far. `create-pr` and the full review loop come with v0.1.0. The [spec](https://github.com/cornshuckin/cornshuckin-skills/issues/1) lists what's in it.

## Install

Each skill area is its own plugin, so you install only the areas you want. In Claude Code:

```text
/plugin marketplace add cornshuckin/cornshuckin-skills
/plugin install pull-requests@cornshuckin
```

## Develop

The toolchain comes from [asdf](https://asdf-vm.com) and Yarn through Corepack:

```sh
asdf plugin add nodejs
asdf plugin add vale
asdf install
npm install -g corepack@latest && corepack enable && asdf reshim nodejs
yarn install
yarn verify
```

`yarn verify` runs `claude plugin validate` on the marketplace and every plugin, markdownlint, and Vale. CI runs the same checks, plus `yarn npm audit`.

A new skill area is a new plugin: a folder under `src/`, listed in `.claude-plugin/marketplace.json`. A new skill starts from [`TEMPLATE.md`](TEMPLATE.md).

## License

[MIT](LICENSE)
