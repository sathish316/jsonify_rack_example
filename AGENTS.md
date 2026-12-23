# jsonify_rack_example

Example Rack app for the scrapify gem: `models/pizza.rb` scrapes a pizza menu
page and `Jsonify` serves it as a read-only JSON API at `/pizzas` and
`/pizzas/:id`. Part of APIfy (github.com/sathish316/scrapify).

## Commands

```sh
bundle install
bundle exec rackup                          # http://localhost:9292/pizzas
bundle exec ruby -Itest test/app_test.rb    # tests (CI runs the same)
```

## Layout

- `config.ru`: Rack routes, one `map` per JSON resource
- `jsonify_example.rb`: the Rack::Builder app, including `LowercaseHeaders`, which lowercases Jsonify's response headers for Rack 3
- `models/`: scrapify models
- `test/app_test.rb`: Rack::Test tests with the scraped page stubbed

## Conventions

- Tests stub the scraped page, so they must not need network access.
- `/pizzas.json` and `/pizzas/1.json` can't share one `map` entry (a Jsonify limitation); keep routes as `/pizzas` and `/pizzas/:id`.
- Keep `LowercaseHeaders` until scrapify's Jsonify returns lowercase header names itself.

<!-- agentic-engineering:skills:start (managed by apify-commons/agentic-engineering-setup.sh) -->
## Agent skills

Skills live in `.agents/skills`, and `.claude/skills` is a symlink to it.
`.agents/skills.yaml` lists them: the pstack skills (start with `poteto-mode`,
which picks the right workflow for a task), the `pdlc-*` product development
skills, and `ponytail-review` for reviewing a change before a PR.

The skills come from git repos pinned as submodules in `.agents/skills-repos`,
which `git clone --recurse-submodules` leaves out. After cloning, and after editing `.agents/skills.yaml`, run
`.agents/install-skills.sh`. Don't edit files under `.agents/skills-repos`:
change a source's `ref` in `.agents/skills.yaml` instead. A skill made for this
repo alone goes in `.agents/skills/<name>/SKILL.md` as a normal folder.
Skills that need per-repo settings (the `pdlc-*` skills) keep them under
`config:` in `.agents/skills.yaml`, which is committed.
<!-- agentic-engineering:skills:end -->
