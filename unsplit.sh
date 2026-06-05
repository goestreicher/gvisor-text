#!/bin/sh

die() {
  reason=$1
  echo "$reason"
  exit 1
}

b64_dec() {
  orig=$1
  target=$2

  [ -z $orig ] && die "Base64 decoding: source file doesn't exist"

  case "$OSTYPE" in
    linux*) base64 -d $orig > $target ;;
    darwin*) base64 -d -i $orig -o $target ;;
    *) die "Unsupported OS $OSTYPE" ;;
  esac
}

binary=$1
[ -z "$binary" ] && die "Need the binary to unsplit"

text_dir="${binary}-chunks-text"
[ ! -d "${text_dir}" ] && die "No text chunks directory"

bin_dir="${binary}-chunks-binary"
[ -d "${bin_dir}" ] && rm -rf $bin_dir
mkdir $bin_dir

for chunk in ${text_dir}/chunk*; do
  target=${chunk/-text/-binary}
  b64_dec $chunk $target
done

cat ${bin_dir}/chunk* > $binary
rm -rf $bin_dir
