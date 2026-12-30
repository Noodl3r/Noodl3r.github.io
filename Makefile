.PHONY: build clean serve watch

build:
	sh ./barf
	rsync -a public/ build/public/
	cp CNAME build/

clean:
	rm -rf build

serve: build
	python3 -m http.server 8000 --directory build

watch: build
	@echo "Serving website at http://localhost:8000"
	@echo "Watching for changes... (Ctrl-C to stop)"
	@python3 -m http.server 8000 --directory build & \
	server_pid=$$!; \
	trap 'kill $$server_pid 2>/dev/null' EXIT; \
	trap 'exit 0' INT TERM; \
	while true; do \
		find . -type f \
			-not -path './build/*' \
			-not -path './.git/*' \
			-not -path './.direnv/*' \
			-not -path './.github/*' \
			| entr -dpn $(MAKE) build; \
		status=$$?; \
		[ $$status -eq 0 ] && break; \
		$(MAKE) build; \
	done
