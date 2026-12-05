#!/bin/bash

if [ -d build ]; then
    echo deleting build/
    rm -rf build
fi

mkdir build

bloom build template.json -o colors -f rgb --skip-readme-update

echo moving necessary files into build/
cp -r colors build/colors
cp -r resources build/resources

echo "$(jq '
        .versions = [(
            .versions[.versions | length - 1]
            | to_entries
            | map(select(.key | (test("download") or test("install")) and . != "download_url" | not))
            | from_entries
        )]
        ' metadata.json)" > build/metadata.json

INSTALL_SIZE_RAW=$(du -b build | tail -1)
INSTALL_SIZE_RAW_ARR=($INSTALL_SIZE_RAW)
INSTALL_SIZE="${INSTALL_SIZE_RAW_ARR[0]}"

echo zipping package:

cd build
zip -r kicad-rose-pine-theme.zip *
cd ..

DOWNLOAD_SIZE_RAW=$(du -b build/kicad-rose-pine-theme.zip | tail -1)
DOWNLOAD_SIZE_RAW_ARR=($DOWNLOAD_SIZE_RAW)
DOWNLOAD_SIZE="${DOWNLOAD_SIZE_RAW_ARR[0]}"

HASH_RAW=$(sha256sum build/kicad-rose-pine-theme.zip)
HASH_RAW_ARR=($HASH_RAW)
HASH="${HASH_RAW_ARR[0]}"

echo "$(jq "
    .versions[.versions | length - 1] = (
        .versions[.versions | length - 1]
            | .download_size = $DOWNLOAD_SIZE
            | .install_size = $INSTALL_SIZE
            | .download_sha256 = \"$HASH\"
        )
        " metadata.json)" > metadata.json
echo updated metadata.json
