#!/bin/sh
# Stop at the first error, so that a failed build is never pushed.
set -e
rm -rf ./dist
npm run build
cd ./dist
touch .nojekyll
git init
git add .
git commit -m 'push to gh-pages'
## Change the line below to deploy to your gh-pages
git push --force git@github.com:anvaka/map-of-github.git main:gh-pages
cd ../
