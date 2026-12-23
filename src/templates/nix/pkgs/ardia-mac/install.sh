runHook preInstall

mkdir -p "$out/Applications"
unzip -q "$src" 'Ardia.app/*' -d "$out/Applications"

runHook postInstall
