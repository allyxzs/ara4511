CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4511-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4511 demo
grafico:
	./bin/ara4511 grafico assets/grafico.svg
serve:
	./bin/ara4511 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4511 demo
	./bin/ara4511 grafico /tmp/ara4511-grafico.svg
	diff assets/grafico.svg /tmp/ara4511-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4511-bin
clean:
	rm -f bin/ara4511-bin
