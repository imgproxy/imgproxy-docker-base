#!/bin/bash
set -e

my_dir="$(dirname "$0")"
versions_file="$my_dir/versions.sh"
source $versions_file

version_entry() {
  echo "export $1_VERSION=$2"
}

update_version() {
  name=$1
  old_version=$2
  new_version=$3

  if [ "$new_version" != "$old_version" ]; then
    old_entry=$(version_entry $name $old_version)
    new_entry=$(version_entry $name $new_version)
    sed -i '' "s/$old_entry/$new_entry/g" "$versions_file"
    echo "$name. Latest version: $new_version. Current version: $old_version"
  fi
}

check_version() {
  name=$1
  old_version=$2
  exclude=$4
  new_version=$(curl -s https://release-monitoring.org/api/project/$3 | jq -r --arg exclude "$exclude" \
    '.versions | map(select(match("^[0-9]+(\\.[0-9]+)*$"))) | map(select($exclude == "" or (test($exclude) | not)))[0]')

  update_version $name $old_version $new_version
}

check_version_github() {
  name=$1
  old_version=$2
  prefix=$4
  new_version=$(curl -sL https://api.github.com/repos/$3/releases | jq -r --arg prefix "$prefix" 'map(select(.prerelease == false)) | map(select(.draft == false)) | map(select(.tag_name | startswith($prefix))) | map(.tag_name)[0] | ltrimstr($prefix) | ltrimstr("v") | ltrimstr("V")')

  update_version $name $old_version $new_version
}

check_version "GOLANG" $GOLANG_VERSION "1227"
check_version_github "ZLIB" $ZLIB_VERSION "zlib-ng/zlib-ng"
check_version "BROTLI" $BROTLI_VERSION "15235"
check_version "FFI" "$FFI_VERSION" "1611"
check_version "GLIB" $GLIB_VERSION "10024"
check_version "PCRE2" $PCRE2_VERSION "5832"
check_version "HIGHWAY" $HIGHWAY_VERSION "205809"
check_version_github "QUANTIZR" $QUANTIZR_VERSION "Darthsim/quantizr"
check_version "LIBEXPAT" $LIBEXPAT_VERSION "770"
check_version "LIBXML2" $LIBXML2_VERSION "1783"
check_version "LIBEXIF" $LIBEXIF_VERSION "1607"
check_version "LCMS2" $LCMS2_VERSION "9815"
check_version "LIBJPEGTURBO" $LIBJPEGTURBO_VERSION "1648"
check_version "LIBJXL" $LIBJXL_VERSION "232764"
check_version "LIBPNG" $LIBPNG_VERSION "1705"
check_version "LIBWEBP" $LIBWEBP_VERSION "1761"
check_version "LIBTIFF" $LIBTIFF_VERSION "1738"
check_version_github "CGIF" $CGIF_VERSION "dloebl/cgif"
check_version "LIBDE265" $LIBDE265_VERSION "11239"
check_version "KVAZAAR" $KVAZAAR_VERSION "12418"
check_version "DAV1D" $DAV1D_VERSION "18920"
# check_version "RAV1E" $RAV1E_VERSION "75048"
check_version "AOM" $AOM_VERSION "17628"
check_version "LIBHEIF" $LIBHEIF_VERSION "64439"
check_version "FREETYPE" $FREETYPE_VERSION "854"
check_version "FONTCONFIG" $FONTCONFIG_VERSION "827"
check_version "HARFBUZZ" $HARFBUZZ_VERSION "1299"
check_version "PIXMAN" $PIXMAN_VERSION "3648"
check_version "CAIRO" $CAIRO_VERSION "247"
check_version "FRIBIDI" $FRIBIDI_VERSION "857"
check_version "PANGO" $PANGO_VERSION "11783"
check_version "LIBRSVG" $LIBRSVG_VERSION "5420" '\.9[0-9]$'

# 8.19.0 has breaking changes, we'll stick with 8.18.8 for now
# check_version "VIPS" $VIPS_VERSION "5097"

check_version_github "LYCHEE" $LYCHEE_VERSION "lycheeverse/lychee" "lychee-v"
