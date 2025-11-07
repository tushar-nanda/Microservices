#!/bin/bash

# Loop through all directories in the current folder
for dir in */; do
  # Skip the docker-compose directory
  if [ "$dir" == "docker-compose/" ]; then
    continue
  fi

  echo "=============================="
  echo "Building project in: $dir"
  echo "=============================="

  # Go into the directory, build, then return
  (cd "$dir" && mvn compile jib:dockerBuild)

  # Check the exit code
  if [ $? -ne 0 ]; then
    echo "❌ Build failed for $dir"
    exit 1
  else
    echo "✅ Successfully built $dir"
  fi
done

echo "🎉 All projects built successfully!"
