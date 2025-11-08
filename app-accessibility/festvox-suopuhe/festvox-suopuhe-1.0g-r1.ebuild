EAPI=8

COMMON_PV="1.0g-20051204-5"
MV_PV="20041119-3"

DESCRIPTION="SuoPuhe Finnish Festival voices (common dataset + male voice)"
HOMEPAGE="https://phon.joensuu.fi/suopuhe/"
LICENSE="LGPL-2"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE=""
RDEPEND="app-accessibility/festival"

SRC_URI=(
	"https://mirrors.edge.kernel.org/ubuntu/pool/universe/f/festvox-suopuhe-lj/festvox-suopuhe-common_${COMMON_PV}_all.deb -> festvox-suopuhe-common_${COMMON_PV}_all.deb"
	"https://mirrors.edge.kernel.org/ubuntu/pool/universe/f/festvox-suopuhe-mv/festvox-suopuhe-mv_${MV_PV}_all.deb -> festvox-suopuhe-mv_${MV_PV}_all.deb"
)

S="${WORKDIR}"

src_unpack() {
	cd "${WORKDIR}" || die
	for _deb in festvox-suopuhe-common_${COMMON_PV}_all.deb \
		festvox-suopuhe-mv_${MV_PV}_all.deb; do
		cp "${DISTDIR}/${DIST_SUBDIR}/${_deb}" "${_deb}" || die "cannot copy ${_deb}"
		ar x "${_deb}" || die "cannot unpack ${_deb}"
		for _archive in data.tar.*; do
			tar -xf "${_archive}" || die "failed to extract ${_archive}"
		done
		rm -f "${_deb}" debian-binary control.tar.* data.tar.*
	done
}

src_install() {
	dodir /usr/share/festival
	cp -a "${WORKDIR}/usr/share/festival/voices" "${D}/usr/share/festival/"

	dodir /usr/share/doc/festvox-suopuhe-common
	dodir /usr/share/doc/festvox-suopuhe-mv
	cp -a "${WORKDIR}/usr/share/doc/festvox-suopuhe-common/." "${D}/usr/share/doc/festvox-suopuhe-common/"
	cp -a "${WORKDIR}/usr/share/doc/festvox-suopuhe-mv/." "${D}/usr/share/doc/festvox-suopuhe-mv/"

	insinto /usr/bin
	doexe sano
	doexe sano-tiedostoon
	insinto /usr/share/doc/festvox-suopuhe-common
	doins festival.scm
}
