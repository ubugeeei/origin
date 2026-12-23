runHook preInstall

expected=$(cat rust-toolchain-version)
case "$expected" in
  nightly-2026-08-21-*) ;;
  *) echo "kani expects $expected; update the toolchain in kani.tynix" >&2; exit 1 ;;
esac

mkdir -p "$out/bin" "$out/libexec"
cp -R . "$out/libexec/kani"
ln -s "$rustToolchain" "$out/libexec/kani/toolchain"

# Upstream's `cargo install kani-verifier` proxies pick the mode through argv[0].
for command in kani cargo-kani; do
  makeWrapper "$out/libexec/kani/bin/kani-driver" "$out/bin/$command" \
    --argv0 "$command" \
    --set RUSTUP_TOOLCHAIN "$expected" \
    --prefix PATH : "$out/libexec/kani/bin:$rustToolchain/bin"
done

runHook postInstall
