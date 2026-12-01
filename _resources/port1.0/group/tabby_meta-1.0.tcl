# Shared boilerplate for tabby_* meta-ports: no source, no build,
# just a stub doc file so the port has something to install.
#
# Usage (immediately after PortSystem):
#   PortGroup           tabby_meta 1.0
#
# Ports still need to set name, version, revision, categories,
# description, long_description and their depends_run.
#
# NB: changes here don't trip the pre-commit hook's revision bump, so if
# you change what gets installed, bump the affected ports' revisions.

supported_archs     noarch
platforms           any
license             permissive
maintainers         nomaintainer
homepage            https://github.com/stupidpupil/tabby_ports

distfiles
use_configure       no
build {}
destroot {
    xinstall -d ${destroot}${prefix}/share/doc/${name}
    touch ${destroot}${prefix}/share/doc/${name}/${name}
}
