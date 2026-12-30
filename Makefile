API = src/github/api.json
AMEBA = bin/ameba

.PHONY: format lint spec build clean

default: format lint spec build

format:
	crystal tool format

lint: $(AMEBA)
	$(AMEBA)

spec: $(API)
	crystal spec

build: $(API)
	shards build --release

clean:
	rm -rf bin lib src/github/api.json

$(API):
	curl -sL -o $@ https://raw.githubusercontent.com/github/rest-api-description/main/descriptions/api.github.com/api.github.com.json

$(AMEBA): shard.lock
	shards install
	mkdir -p bin
	crystal build -o $@ lib/ameba/bin/ameba.cr
