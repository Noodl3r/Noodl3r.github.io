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
	@python3 -m http.server 8000 --directory build & \
	server_pid=$$!; \
	trap 'kill $$server_pid 2>/dev/null' EXIT; \
	trap 'exit 0' INT TERM; \
	while true; do \
		find index.md projects.md header.html footer.html barf Makefile CNAME \
			pages posts projects public -type f | entr -d make build; \
	done
