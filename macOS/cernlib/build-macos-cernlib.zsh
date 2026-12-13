#!/bin/zsh
##
## Usage: CC=gcc-15 CXX=g++-15 FC=gfortran-15 ~/build-macos-cernlib.zsh 2026.01.08.0
##
## DISCLAIMER:
##
##    I TAKE NO RESPONSIBILITY FOR ANY LOSS OF DATA ARISING FROM THE
##    USE OF THIS SOFTWARE, HOWSOEVER CAUSED.
##
##    THIS SOFTWARE IS DISTRIBUTED IN THE HOPE THAT IT
##    WILL BE USEFUL BUT WITHOUT ANY WARRANTY.  ALL WARRANTIES, EXPRESSED OR
##    IMPLIED ARE HEREBY DISCLAIMED.
##
##    THIS INCLUDES BUT IS NOT LIMITED TO WARRANTIES OF MERCHANTABILITY OR
##    FITNESS FOR A PARTICULAR PURPOSE.
##

DATEVER="$1"
EPOCH=${DATEVER%%.*}

echo $EPOCH

cd /tmp
echo "Downloading the source ..."
wget https://cernlib.web.cern.ch/download/${EPOCH}_source/tar/cernlib-cernlib-${DATEVER}-free.tar.gz
#als cernlib-cernlib-${DATEVER}-free.tar.gz
echo "Unpacking the source ..."
aunpack cernlib-cernlib-${DATEVER}-free.tar.gz
echo "Building ..."
mkdir build_dir install_dir
cmake -S cernlib-cernlib-${DATEVER}-free -B /tmp/build_dir -DCMAKE_INSTALL_PREFIX=/tmp/install_dir \
      -DCMAKE_CXX_FLAGS="-Wno-missing-include-dirs" -DCMAKE_C_FLAGS="-Wno-missing-include-dirs" \
      -DCMAKE_Fortran_FLAGS="-Wno-missing-include-dirs"
cmake --build build_dir
cmake --install build_dir
echo "Testing ..."
cd build_dir/
ctest .
cd ..
mv install_dir cernlib
echo "Packaging ..."
apack cernlib-cernlib-${DATEVER}-free-cmake-bin.7z cernlib
arepack cernlib-cernlib-${DATEVER}-free.tar.gz cernlib-cernlib-${DATEVER}-free-src.7z
touch -r cernlib-cernlib-${DATEVER}-free.tar.gz cernlib-cernlib-${DATEVER}-free-src.7z
# mkdir -p ~/work/Local-packages/Cernlib
# mv -t ~/work/Local-packages/Cernlib cernlib-cernlib-${DATEVER}-free-src.7z cernlib-cernlib-${DATEVER}-free-cmake-bin.7z
# aunpack ~/work/Local-packages/Cernlib/cernlib-cernlib-${DATEVER}-free-cmake-bin.7z -X /LocalApps/

exit 0
