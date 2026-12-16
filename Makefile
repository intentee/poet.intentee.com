.DEFAULT_GOAL := public

node_modules/.package-lock.json: package-lock.json package.json
	npm ci

.PHONY: public watch fmt check
public: node_modules/.package-lock.json
	./jarmuz-make-static-pages.mjs
	node scripts/finish.mjs

watch: node_modules/.package-lock.json
	./jarmuz-watch.mjs

fmt: node_modules/.package-lock.json
	./jarmuz-fmt.mjs

check: public
	python3 scripts/check.py

.PHONY: clean
clean:
	rm -rf node_modules
