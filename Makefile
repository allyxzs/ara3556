CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3556-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3556 demo
grafico:
	./bin/ara3556 grafico assets/grafico.svg
serve:
	./bin/ara3556 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3556 demo
	./bin/ara3556 grafico /tmp/ara3556-grafico.svg
	diff assets/grafico.svg /tmp/ara3556-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3556-bin
clean:
	rm -f bin/ara3556-bin
