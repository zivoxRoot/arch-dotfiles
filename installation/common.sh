#!/usr/bin/env bash

# Common functions used by install scripts
# To import, not to execute

if [ -t 1 ]; then
	C_R=$'\e[31m'; C_G=$'\e[32m'; C_Y=$'\e[33m'; C_B=$'\e[34m'; C_0=$'\e[0m'
else
	C_R=''; C_G=''; C_Y=''; C_B=''; C_0=''
fi

info() { printf "%s==>%s %s\n" "$C_B" "$C_0" "$*"; }
ok()   { printf "%s ok%s %s\n" "$C_G" "$C_0" "$*"; }
warn() { printf "%s !!%s %s\n" "$C_Y" "$C_0" "$*" >&2; }
die()  { printf "%sERROR:%s %s\n" "$C_R" "$C_0" "$*" >&2; exit 1; }
