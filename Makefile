# $NetBSD: Makefile,v 1.264 2022/11/23 16:18:51 adam Exp $

DISTNAME=	evolution-3.56.2
PKGREVISION=	4
CATEGORIES=	mate mail gnome
MASTER_SITES=	${MASTER_SITE_GNOME:=sources/evolution/${PKGVERSION_NOREV:R}/}
EXTRACT_SUFX=	.tar.xz

MAINTAINER=	pkgsrc-users@NetBSD.org
HOMEPAGE=	https://wiki.gnome.org/Apps/Evolution/
COMMENT=	Mail and calendar client from GNOME
LICENSE=	gnu-gpl-v2

USE_CMAKE=	yes
USE_TOOLS+=	pkg-config itstool
USE_TOOLS+=	intltool msgfmt msgmerge xgettext
USE_TOOLS+=	gdbus-codegen

DEPENDS+=	highlight-[0-9]*:../../textproc/highlight

LDFLAGS+=	${COMPILER_RPATH_FLAG}${PREFIX}/lib/evolution

CMAKE_CONFIGURE_ARGS=	${CMAKE_ARGS}

CMAKE_ARGS+=	-Wno-dev
CMAKE_ARGS+=	-DMAN_INSTALL_DIR=${PREFIX}/${PKGMANDIR}
CMAKE_ARGS+=	-DENABLE_GNOME_DESKTOP=OFF
CMAKE_ARGS+=	-DWITH_SPAMASSASSIN=OFF
CMAKE_ARGS+=	-DENABLE_CONTACT_MAPS=OFF
CMAKE_ARGS+=	-DENABLE_AUTOAR=ON
CMAKE_ARGS+=	-DENABLE_WEATHER=ON
CMAKE_ARGS+=	-DENABLE_YTNEF=OFF
CMAKE_ARGS+=	-DENABLE_PST_IMPORT=ON

PKGCONFIG_OVERRIDE+=	evolution-calendar.pc.in
PKGCONFIG_OVERRIDE+=	evolution-mail.pc.in
PKGCONFIG_OVERRIDE+=	evolution-shell.pc.in
PKGCONFIG_OVERRIDE+=	src/libemail-engine/libemail-engine.pc.in

# "gettext version 0.18.3+ required, but version '0.16.1' found instead."
_TOOLS_USE_PKGSRC.msgfmt=	yes
_TOOLS_USE_PKGSRC.msgmerge=	yes
_TOOLS_USE_PKGSRC.xgettext=	yes

.include "../../audio/libcanberra/buildlink3.mk"
.include "../../archivers/gnome-autoar/buildlink3.mk"
.include "../../databases/openldap-client/buildlink3.mk"
.include "../../databases/shared-mime-info/buildlink3.mk"
.include "../../devel/glib2/schemas.mk"
#.include "../../geography/libchamplain012/buildlink3.mk"
.include "../../graphics/hicolor-icon-theme/buildlink3.mk"
.include "../../mate/evolution-data-server/buildlink3.mk"
.include "../../mate/libgweather4/buildlink3.mk"
.include "../../mate/libpst/buildlink3.mk"
.include "../../mate/gnome-keyring/buildlink3.mk"
.include "../../mate/webkit-gtk-2.46/buildlink3.mk"
#.include "../../mail/libytnef/buildlink3.mk"
.include "../../mate/bogofilter/buildlink3.mk"
.include "../../security/gcr/buildlink3.mk"
.include "../../sysutils/gsettings-desktop-schemas/buildlink3.mk"
.include "../../sysutils/libnotify/buildlink3.mk"
.include "../../sysutils/desktop-file-utils/desktopdb.mk"
.include "../../textproc/gspell/buildlink3.mk"
.include "../../textproc/cmark/buildlink3.mk"
.include "../../mk/bsd.pkg.mk"
