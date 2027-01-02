#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
SDK_DIR="${ANDROID_HOME:-/opt/android-sdk}"
BUILD_TOOLS="${SDK_DIR}/build-tools/35.0.0"
PLATFORM_JAR="${SDK_DIR}/platforms/android-35/android.jar"

SRC_DIR="${SCRIPT_DIR}/src/main"
BUILD_DIR="${SCRIPT_DIR}/build"
ASSETS_DIR="${BUILD_DIR}/assets"
RES_COMPILED="${BUILD_DIR}/res_compiled"
GEN_DIR="${BUILD_DIR}/gen"
CLASSES_DIR="${BUILD_DIR}/classes"
DEX_DIR="${BUILD_DIR}/dex"
OUT_DIR="${ROOT_DIR}/releases"
KEYSTORE="${HOME}/.android/jam2k-hoops.keystore"

rm -rf "${BUILD_DIR}"
mkdir -p "${ASSETS_DIR}" "${RES_COMPILED}" "${GEN_DIR}" "${CLASSES_DIR}" "${DEX_DIR}" "${OUT_DIR}"

# Sync latest web game build into Android assets
cp "${ROOT_DIR}/public/index.html" "${ASSETS_DIR}/index.html"

# Compile Android resources with aapt2
"${BUILD_TOOLS}/aapt2" compile --dir "${SRC_DIR}/res" -o "${RES_COMPILED}/resources.zip"

# Link resources + manifest + bundled assets into base APK and generate R.java
"${BUILD_TOOLS}/aapt2" link \
  -o "${BUILD_DIR}/app-unaligned.apk" \
  -I "${PLATFORM_JAR}" \
  --manifest "${SRC_DIR}/AndroidManifest.xml" \
  --java "${GEN_DIR}" \
  -A "${ASSETS_DIR}" \
  --min-sdk-version 24 \
  --target-sdk-version 35 \
  --version-code 1 \
  --version-name "1.0.0" \
  "${RES_COMPILED}/resources.zip"

# Compile Java sources to Java 11 bytecode
javac --release 11 \
  -classpath "${PLATFORM_JAR}" \
  -d "${CLASSES_DIR}" \
  "${SRC_DIR}/java/com/mrbusy079/jam2khoops/MainActivity.java" \
  "${GEN_DIR}/com/mrbusy079/jam2khoops/R.java"

# Convert .class files to classes.dex via d8
"${BUILD_TOOLS}/d8" \
  --min-api 24 \
  --lib "${PLATFORM_JAR}" \
  --output "${DEX_DIR}" \
  $(find "${CLASSES_DIR}" -name '*.class')

# Add classes.dex into the APK
(cd "${DEX_DIR}" && zip -q -u "${BUILD_DIR}/app-unaligned.apk" classes.dex)

# Align APK for Android runtime optimization
"${BUILD_TOOLS}/zipalign" -f -p 4 "${BUILD_DIR}/app-unaligned.apk" "${BUILD_DIR}/app-aligned.apk"

# Create signing keystore if missing (stored locally outside repo)
if [ ! -f "${KEYSTORE}" ]; then
  mkdir -p "$(dirname "${KEYSTORE}")"
  keytool -genkeypair -v \
    -keystore "${KEYSTORE}" \
    -alias jam2k \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -storepass jam2khoops \
    -keypass jam2khoops \
    -dname "CN=JAM 2K Hoops, OU=Arcade, O=MrBusy079, L=Chicago, ST=IL, C=US" >/dev/null 2>&1
fi

# Sign APK with v1 + v2 + v3 schemes
FINAL_APK="${OUT_DIR}/JAM-2K-Hoops.apk"
"${BUILD_TOOLS}/apksigner" sign \
  --ks "${KEYSTORE}" \
  --ks-key-alias jam2k \
  --ks-pass pass:jam2khoops \
  --key-pass pass:jam2khoops \
  --out "${FINAL_APK}" \
  "${BUILD_DIR}/app-aligned.apk"

# Verify APK signature
"${BUILD_TOOLS}/apksigner" verify --verbose "${FINAL_APK}"
ls -lh "${FINAL_APK}"
