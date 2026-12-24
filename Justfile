clean:
    rm -rf build

compile:
    ./gradlew compileJava

jar:
    ./gradlew jar

release-jars:
    ./gradlew buildReleaseJars

compile-common:
    ./gradlew :common:compileJava

test:
    ./gradlew test

release:
    ./gradlew release

ide:
    ./gradlew cleanIdea idea

pr:
    gh pr view --web 2>/dev/null || gh pr create --web

prs:
    {{ if os() == "macos" { "open" } else { "firefox" } }} https://github.com/pcal43/copper-hopper/pulls

deps:
    ./gradlew -q dependencies --configuration runtimeClasspath

clearCaches:
    ./gradlew --stop
    rm -rf "$HOME/.gradle/caches" "$HOME/.gradle/wrapper/dists" "$HOME/.gradle/daemon" "$HOME/.gradle/native"

chmod:
    chmod g+w gradle.properties
    chmod +a "group:staff allow list,search,add_file,add_subdirectory,delete_child,readattr,writeattr,readextattr,writeextattr,readsecurity,directory_inherit" . common fabric neoforge
    repo_path="$(pwd -P)"; if ! git config --global --get-all safe.directory | rg -Fxq "$repo_path"; then git config --global --add safe.directory "$repo_path"; fi
    find .git -type d -exec chmod +a "group:staff allow list,search,add_file,add_subdirectory,delete_child,readattr,writeattr,readextattr,writeextattr,readsecurity,directory_inherit" {} +
    find .git -type d -exec chmod +a "group:staff allow read,write,append,readattr,writeattr,readextattr,writeextattr,readsecurity,file_inherit,directory_inherit,only_inherit" {} +
    find .git -type f -exec chmod +a "group:staff allow read,write,append,readattr,writeattr,readextattr,writeextattr,readsecurity" {} +
    for dir in "$HOME/.gradle" "$HOME/.gradle/wrapper" "$HOME/.gradle/wrapper/dists" "$HOME/.gradle/caches" .gradle build common/.gradle common/build fabric/.gradle fabric/build fabric/run neoforge/.gradle neoforge/build neoforge/run; do \
        mkdir -p "$dir"; \
        chmod +a "group:staff allow list,search,add_file,add_subdirectory,delete_child,readattr,writeattr,readextattr,writeextattr,readsecurity,directory_inherit" "$dir"; \
        chmod +a "group:staff allow read,write,append,readattr,writeattr,readextattr,writeextattr,readsecurity,file_inherit,directory_inherit,only_inherit" "$dir"; \
    done
    find .gradle -type d -exec chmod g+rwx {} +
    find .gradle -type f -exec chmod g+rw {} +
    find .gradle -type d -exec chmod +a "group:staff allow list,search,add_file,add_subdirectory,delete_child,readattr,writeattr,readextattr,writeextattr,readsecurity,directory_inherit" {} +
    find .gradle -type d -exec chmod +a "group:staff allow read,write,append,readattr,writeattr,readextattr,writeextattr,readsecurity,file_inherit,directory_inherit,only_inherit" {} +
    find .gradle -type f -exec chmod +a "group:staff allow read,write,append,readattr,writeattr,readextattr,writeextattr,readsecurity" {} +

run-fabric:
    ./gradlew :fabric:runClient

run-fabric-server:
    ./gradlew :fabric:runServer

run-neoforge:
    ./gradlew :neoforge:runClient

run-neoforge-server:
    ./gradlew :neoforge:runServer
