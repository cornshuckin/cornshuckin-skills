# cornshuckin-skills

Agent-written pull requests pad their descriptions and drift off the change. Agent code reviews bury the author in findings nobody acts on, and leave no record of what happened to each one. These Claude Code skills review a branch until a round comes back clean, then open a pull request whose body records that review, finding by finding.

The skills are being built toward v0.1.0. The [spec](https://github.com/cornshuckin/cornshuckin-skills/issues/1) lists what's in it.

## Install

In Claude Code:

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

`yarn verify` runs the same checks as CI: `claude plugin validate` on the marketplace and the plugin, markdownlint, and Vale.

A new skill starts from [`TEMPLATE.md`](TEMPLATE.md).

## License

[MIT](LICENSE)
