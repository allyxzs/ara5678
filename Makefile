CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5678-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5678 demo
grafico:
	./bin/ara5678 grafico assets/grafico.svg
serve:
	./bin/ara5678 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5678 demo
	./bin/ara5678 grafico /tmp/ara5678-grafico.svg
	diff assets/grafico.svg /tmp/ara5678-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5678-bin
clean:
	rm -f bin/ara5678-bin
