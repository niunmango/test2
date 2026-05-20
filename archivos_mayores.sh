#!/bin/bash

directorio=${1:-.}

du -ah "$directorio" | sort -rh | head -n 10