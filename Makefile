check:
	./bin/ai-rig-check

maintain:
	./bin/ai-rig-maintain

docker-clean:
	./scripts/cleanup-docker.sh

journal-clean:
	./scripts/cleanup-journal.sh

brew-update:
	./scripts/update-brew.sh

apt-update:
	./scripts/update-apt.sh
