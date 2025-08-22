#!/usr/bin/env sh
DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
WRAPPER_JAR="$DIR/gradle/wrapper/gradle-wrapper.jar"
if [ ! -f "$WRAPPER_JAR" ]; then
  echo "Gradle wrapper JAR not found. Run 'gradle wrapper --gradle-version 8.10.2' or use GitHub Actions workflow."
  exit 1
fi
exec java -jar "$WRAPPER_JAR" "$@"
