# randomness

`randomness` provides a secure random integer generator, optionally retryable, and collision-free.

## Install

`$ go get github.com/thalesfsp/randomness@vX.Y.Z`

## Usage

See [`example_test.go`](example_test.go), and [`randomness_test.go`](randomness_test.go) file.

## Documentation

Run `$ make doc` or check out [online](https://pkg.go.dev/github.com/thalesfsp/randomness).

## Development

Requires Go 1.26.11 or newer. The local `mise.toml` pins Go to match CI, and
`make ci` runs the pinned linter. Run `mise install` and `mise exec -- make ci` locally.

Check out [CONTRIBUTION](CONTRIBUTION.md).

### Release

1. Update [CHANGELOG](CHANGELOG.md) accordingly.
2. Once changes from MR are merged.
3. Tag and release.

## Roadmap

Check out [CHANGELOG](CHANGELOG.md).
