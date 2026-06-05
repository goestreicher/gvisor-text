#!/bin/sh

die() {
  reason=$1
  echo "$reason"
  exit 1
}

binary=$1
[ -z "$binary" ] && die "Need the binary to split"
[ -f $binary ] || die "Binary not found"

bin_dir="${binary}-chunks-binary"
text_dir="${binary}-chunks-text"

[ -d $bin_dir ] && rm -rf $bin_dir
[ -d $text_dir ] && rm -rf $text_dir

mkdir $bin_dir
mkdir $text_dir

echo "Splitting binary"
split -b 8192 -a 8 -d $binary "${bin_dir}/chunk"

echo "Converting to base64"
for chunk in ${bin_dir}/chunk*; do
  target=${chunk/-binary/-text}
  base64 $chunk > $target
done

rm -rf $bin_dir
