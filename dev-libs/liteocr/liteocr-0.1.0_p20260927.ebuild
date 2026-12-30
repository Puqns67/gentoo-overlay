# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

COMMIT="f90aa6ae43ad04dcd1e6345f21ca1a20b6cd4f5c"

DESCRIPTION="Lightweight OCR inference library based on ncnn"
HOMEPAGE="https://github.com/futz12/LiteOCR"
SRC_URI="https://github.com/futz12/LiteOCR/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/LiteOCR-${COMMIT}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

IUSE="vulkan"

RDEPEND="dev-libs/ncnn:=[vulkan?]"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-util/vulkan-headers
	vulkan? (
		dev-util/glslang
		dev-util/spirv-tools
	)
"

PATCHES=(
	"${FILESDIR}/${PN}-0.1.0_p20260927-glslang-only-for-vulkan.patch"
	"${FILESDIR}/${PN}-0.1.0_p20260927-vulkan-detect.patch"
	"${FILESDIR}/${PN}-0.1.0_p20260927-cmake-config.patch"
)

src_configure() {
	local mycmakeargs=(
		-DUSE_SYSTEM_NCNN=ON
		-DLITEOCR_BUILD_SHARED=ON
		-DLITEOCR_ENABLE_VULKAN="$(usex vulkan)"
	)
	cmake_src_configure
}

pkg_postinst() {
	elog "Model files are not shipped with this package. Download them at"
	elog "runtime from the mirror (see models/README.md in the source tree):"
	elog "  https://mirrors.sdu.edu.cn/ncnn_modelzoo/liteocr/"
}
