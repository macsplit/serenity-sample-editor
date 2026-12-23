#!/usr/bin/env bash
# External SerenityOS port. Set SERENITY_SOURCE_DIR to a built SerenityOS checkout and run ./package.sh

# In-tree ports use a '../.port_include.sh' shebang, which cannot work from outside Ports/.
# When run directly, hand over to the checkout's port script, which then sources this file.
if ! declare -F buildstep > /dev/null; then
    cd "$(dirname "$(realpath "${BASH_SOURCE[0]}")")" || exit 1
    ports_dir="${SERENITY_SOURCE_DIR:-}/Ports"
    if [ -z "${SERENITY_SOURCE_DIR:-}" ] || [ ! -f "${ports_dir}/.port_include.sh" ]; then
        >&2 echo "Error: set SERENITY_SOURCE_DIR to your SerenityOS checkout, for example:"
        >&2 echo "    SERENITY_SOURCE_DIR=/opt/serenity ./package.sh"
        exit 1
    fi
    exec "${ports_dir}/.strip_env.sh" bash "${ports_dir}/.port_include.sh" ./package.sh "$@"
fi

port='SampleEditor'
version='1.0.0'
useconfigure='true'
files=()
configopts=("-DCMAKE_TOOLCHAIN_FILE=${SERENITY_BUILD_DIR}/CMakeToolchain.txt")

# The sources live next to this script, so there is nothing to download.
post_fetch() {
    mkdir -p "${workdir}"
    cp -a "${PORT_META_DIR}/CMakeLists.txt" "${PORT_META_DIR}/Source" "${PORT_META_DIR}/Resources" "${workdir}/"
}

configure() {
    run cmake -B build "${configopts[@]}"
}

build() {
    run cmake --build build
}

install() {
    run cmake --install build
    mkdir -p "${DESTDIR}/res" "${DESTDIR}/usr/share"
    cp -r "${workdir}/Resources/res/." "${DESTDIR}/res/"
    cp -r "${workdir}/Resources/usr/share/." "${DESTDIR}/usr/share/"
}

# Embed the icons as serenity_app() does in-tree; both sizes exist, so ImageMagick is not needed.
post_install() {
    local binary="${DESTDIR}/usr/local/bin/SampleEditor"
    "${OBJCOPY}" \
        --add-section serenity_icon_s="${workdir}/Resources/res/icons/16x16/app-sample-editor.png" \
        --add-section serenity_icon_m="${workdir}/Resources/res/icons/32x32/app-sample-editor.png" \
        "${binary}"
}
