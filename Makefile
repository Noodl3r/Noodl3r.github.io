.PHONY: build clean serve watch

build:
	mkdir -p build
	sh ./barf
	rsync -r public/ build/public

clean:
	rm -rf build/*

serve: build
	python3 -m http.server 8000 --directory build

watch:
	@echo "Starting local webserver on http://localhost:8000..."
	python3 -m http.server 8000 --directory build/ & \
	server_pid=$$! ; \
	\
	trap "echo '\nStopping server...'; kill $$server_pid 2>/dev/null; exit" INT TERM; \
	\
	(sleep 1 && firefox http://localhost:8000) & \
	\
	while true; do \
		ls -d .git/* * posts/* pages/* header.html 2>/dev/null | entr -cd make build-local ;\
	done
