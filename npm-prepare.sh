#!/bin/bash

function prepare_naudiodon {
  echo "** Prepare for naudiodon"

  echo "**** building libportaudio"
  TMP=pa_temp
  mkdir $TMP && cd $TMP
  curl -O http://files.portaudio.com/archives/pa_stable_v190700_20210406.tgz
  tar xvf pa_stable_v190700_20210406.tgz
  cd portaudio
  sed -i '' 's/-Werror/-DNDEBUG/g' configure
  ./configure MACOSX_DEPLOYMENT_TARGET=11.0
  make
  cd ..

  echo "**** copying libportaudio binary"
  SOURCE_LIB=portaudio/lib/.libs/libportaudio.2.dylib
  NODE_LIB=node_modules/naudiodon/portaudio/bin/libportaudio.dylib
  USR_LIB=/usr/local/lib/libportaudio.2.dylib

  cp $SOURCE_LIB $NODE_LIB
  echo "****** $NODE_LIB done"

  cp $SOURCE_LIB $USR_LIB
  echo "****** $USR_LIB done"

  cd .. && rm -rf $TMP

  echo "**** rebuilding naudiodon library"
  npm rebuild naudiodon

  echo "** naudiodon configured"
}

if [[ $(uname -m) == 'arm64' ]]; then
  echo "ARM64 detected - performing additional preparations"

  prepare_naudiodon

fi
