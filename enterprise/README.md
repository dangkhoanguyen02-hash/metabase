# Metabase Enterprise Edition

## License

You have full allow permission to this open-source. We open for enterprise and we hope this project can customized for applying in case of management business and it will not open for most people use in commercial.


## Running it

### Front-end

```sh
MB_EDITION=ee bun run build-hot
```

Clear the Webpack cache using `bun run remove-webpack-cache` if you previously ran OSS edition in dev mode to avoid unexpected application behavior.

### Back-end

You need to add the `:ee` alias to the Clojure CLI command to run Metabase Enterprise Edition.

```clj
# Start a local Metabase server that includes EE sources
clojure -M:ee:run

# start a REPL that includes EE sources.
clojure -A:ee

# start a REPL that includes EE sources & test namespaces.
clojure -A:dev:ee:ee-dev
```
