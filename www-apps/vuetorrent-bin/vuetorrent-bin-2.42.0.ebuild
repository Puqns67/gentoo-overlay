# Copyright 2024-2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

COMMIT="67f4cf8d0f701f1f96b9a02a4d87369a3dec8893"

DESCRIPTION="The sleekest looking WEBUI for qBittorrent made with Vuejs!"
HOMEPAGE="https://github.com/VueTorrent/VueTorrent"
SRC_URI="https://github.com/VueTorrent/VueTorrent/archive/${COMMIT}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/VueTorrent-${COMMIT}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~riscv"

RESTRICT="mirror"

src_install() {
	insinto /usr/share/vuetorrent
	doins -r *
}
