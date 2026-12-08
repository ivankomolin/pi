.PHONY: *

build:
	docker build --build-arg USERUID=$(shell id -u) --build-arg USERGID=$(shell id -g) -t pi .

install:
	mkdir -p sandbox cache cache/tmp cache/.npm cache/.pi cache/.pi/agent
	docker run -it --rm --name pi \
		-u "$(shell id -u):$(shell id -g)" --read-only --cap-drop=ALL \
		-v ${PWD}/cache/tmp:/tmp \
		-v ${PWD}/cache/.npm:/home/developer/.npm \
		-v ${PWD}/cache/.pi:/home/developer/.pi \
		pi /bin/bash -c "\
			npm install --prefix /home/developer/.npm -g --ignore-scripts @earendil-works/pi-coding-agent \
    	"
update:
	mkdir -p sandbox cache cache/tmp cache/.npm cache/.pi cache/.pi/agent
	docker run -it --rm --name pi \
		-u "$(shell id -u):$(shell id -g)" --read-only --cap-drop=ALL \
		-v ${PWD}/cache/tmp:/tmp \
		-v ${PWD}/cache/.npm:/home/developer/.npm \
		-v ${PWD}/cache/.pi:/home/developer/.pi \
		pi /bin/bash -c "/home/developer/.npm/bin/pi update"

pi:
	docker run -it --rm --name pi \
		-u "$(shell id -u):$(shell id -g)" --read-only --cap-drop=ALL \
		-v ${PWD}/cache/tmp:/tmp \
		-v ${PWD}/cache/.npm:/home/developer/.npm \
		-v ${PWD}/cache/.pi:/home/developer/.pi \
		-v ${PWD}/etc/models.json:/home/developer/.pi/agent/models.json \
		-v ${PWD}/etc/settings.json:/home/developer/.pi/agent/settings.json \
		-v ${PWD}/etc/auth.json:/home/developer/.pi/agent/auth.json \
		-v ${PWD}/sandbox/$(dir):/opt/sandbox \
		-w /opt/sandbox \
		pi /bin/bash -c "/home/developer/.npm/bin/pi"

bash:
	docker run -it --rm --name pi-bash \
		-u "$(shell id -u):$(shell id -g)" --read-only --cap-drop=ALL \
		-v ${PWD}/cache/tmp:/tmp \
		-v ${PWD}/cache/.npm:/.npm \
		-v ${PWD}/cache/.pi:/.pi \
		-v ${PWD}/etc/models.json:/home/developer/.pi/agent/models.json \
		-v ${PWD}/etc/settings.json:/home/developer/.pi/agent/settings.json \
		-v ${PWD}/etc/auth.json:/home/developer/.pi/agent/auth.json \
		-v ${PWD}/sandbox/$(dir):/opt/sandbox \
		-w /opt/sandbox \
		pi /bin/bash

root:
	docker run -it --rm --name pi-root \
		pi /bin/bash