# $NetBSD$
# XXX
# XXX This file was created automatically using createbuildlink-3.19.
# XXX After this file has been verified as correct, the comment lines
# XXX beginning with "XXX" should be removed.  Please do not commit
# XXX unverified buildlink3.mk files.

BUILDLINK_TREE+=	evolution

.if !defined(EVOLUTION_BUILDLINK3_MK)
EVOLUTION_BUILDLINK3_MK:=

# XXX
# XXX Packages that only install static libraries or headers should
# XXX include the following line:
# XXX
# XXX	BUILDLINK_DEPMETHOD.evolution?=	build

BUILDLINK_API_DEPENDS.evolution+=	evolution>=3.46.4nb3
BUILDLINK_PKGSRCDIR.evolution?=	../../mate/evolution

# XXX
# XXX Uncomment and keep only the buildlink3 lines below which are directly
# XXX needed for dependencies to compile, link, and run.  If this package
# XXX provides a wrappered API or otherwise does not expose the APIs of the
# XXX buildlink3 lines below to dependencies, remove them.
# XXX
.include "../../audio/libcanberra/buildlink3.mk"
.include "../../archivers/gnome-autoar/buildlink3.mk"
.include "../../databases/openldap-client/buildlink3.mk"
.include "../../databases/shared-mime-info/buildlink3.mk"
.include "../../mate/evolution-data-server/buildlink3.mk"
.include "../../mate/libgweather4/buildlink3.mk"
.include "../../mate/gnome-keyring/buildlink3.mk"
.include "../../mail/libytnef/buildlink3.mk"
.include "../../mate/bogofilter/buildlink3.mk"
.include "../../security/gcr/buildlink3.mk"
.include "../../sysutils/gsettings-desktop-schemas/buildlink3.mk"
.include "../../sysutils/libnotify/buildlink3.mk"
.include "../../textproc/gspell/buildlink3.mk"
.include "../../textproc/cmark/buildlink3.mk"
.endif	# EVOLUTION_BUILDLINK3_MK

BUILDLINK_TREE+=	-evolution
