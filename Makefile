# Makefile simplifié
dev:
	# Lance Tailwind en arrière-plan et Jekyll en même temps
	(./_tailwind/tailwindcss -i ./assets/css/input.css -o ./assets/css/main.css --watch & jekyll serve)

build:
	# Compilation finale optimisée pour la production
	./_tailwind/tailwindcss -i ./assets/css/input.css -o ./assets/css/main.css --minify
	JEKYLL_ENV=production jekyll build