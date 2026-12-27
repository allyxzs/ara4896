CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4896-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4896 demo
grafico:
	./bin/ara4896 grafico assets/grafico.svg
serve:
	./bin/ara4896 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4896 demo
	./bin/ara4896 grafico /tmp/ara4896-grafico.svg
	diff assets/grafico.svg /tmp/ara4896-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4896-bin
clean:
	rm -f bin/ara4896-bin
