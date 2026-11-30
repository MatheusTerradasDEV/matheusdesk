#!/usr/bin/env bash
# Aplica a marca MatheusDesk no submodulo hbb_common (nome, servidor e chave).
set -euo pipefail
CFG=libs/hbb_common/src/config.rs
sed -i 's/RwLock::new("RustDesk".to_owned())/RwLock::new("MatheusDesk".to_owned())/' "$CFG"
sed -i 's/RwLock::new("com.carriez".to_owned())/RwLock::new("com.matheusdesk".to_owned())/' "$CFG"
sed -i 's/^pub const RENDEZVOUS_SERVERS: &\[&str\] = &\["rs-ny.rustdesk.com"\];/pub const RENDEZVOUS_SERVERS: \&[\&str] = \&["147.15.83.1"];/' "$CFG"
sed -i 's/^pub const RS_PUB_KEY: &str = "OeVuKk5nlHiXp+APNn0Y3pC1Iwpwn44JGqrQCsWqmBw=";/pub const RS_PUB_KEY: \&str = "jDMAPxjZESc9eP8NdlLsHzgmCrIcv0wytDlUF6Auckg=";/' "$CFG"
grep -q '"MatheusDesk"' "$CFG"
grep -q '"147.15.83.1"' "$CFG"
grep -q 'jDMAPxjZESc9eP8NdlLsHzgmCrIcv0wytDlUF6Auckg=' "$CFG"
echo "Marca MatheusDesk aplicada."
