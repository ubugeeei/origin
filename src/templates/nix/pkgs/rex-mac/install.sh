runHook preInstall

mkdir -p "$out/Applications"
7zz x -snld -y "$src" -oimage >/dev/null
cp -R "$(find image -maxdepth 2 -name Rex.app -type d | head -n 1)" "$out/Applications/Rex.app"

runHook postInstall
