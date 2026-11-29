# CodeZero Homebrew Tap

```sh
brew install code0-tech/tap/codezero
```

## codezero

`codezero` gets [CodeZero](https://codezero.build) running on your own machine. Run
`codezero setup`, answer a few questions (admin account, which runtimes you want, which version),
and it prepares everything and starts CodeZero for you. When it's done it tells you where to open
it in your browser.

After that, the same CLI is how you look after your install:

- **start / stop** CodeZero whenever you need it
- **status** and **logs** to see what's running
- **plugin install** to add integrations (actions) like mail or payments, and remove them again
- **configure** to change your setup later without starting over
- move to a **newer version** of CodeZero when one is out

CodeZero runs in Docker, so you'll need [Docker](https://docs.docker.com/get-docker/) installed.
Source and docs: [code0-tech/hydra](https://github.com/code0-tech/hydra).
