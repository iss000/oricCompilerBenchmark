#!/bin/bash
clear
./clean.sh
./tools/bench.lua speed kickc frogmove
for j in bin/*-frogmove.bin; do ./share/oheader.lua "$j" 0x800; done
