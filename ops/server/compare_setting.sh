#!/usr/bin/env bash
# compare_setting.sh
#
# Answers one question: does one named setting hold the same value in two
# env files? It never shows the value, or its length, or any part of it.
#
# Usage:
#   compare_setting.sh NAME FILE1 FILE2
#     NAME   the setting name: capital letters, digits and underscores,
#            starting with a capital letter
#     FILE1  path to the first file; its file name must be exactly .env
#     FILE2  path to the second file; same rule
#
# It takes no value as an argument and reads nothing from standard input.
#
# Output: exactly one line on standard output.
#   EQUAL                    both files hold the same value      exit 0
#   DIFFERENT                the two values are not the same     exit 1
#   MISSING <path>           that file has no NAME= line         exit 3
#   MISSING <path1> <path2>  neither file has a NAME= line       exit 3
# A refused argument prints one line on standard error and exits 2.
#
# How it reads a value: the first line that starts with NAME= is used, and
# one pair of surrounding double quotes is removed. This is the same reading
# as the val() function in METHODS/SENDGRID_KEYS.md.
#
# How it is run: upload it to the server, run it by its path as root, and
# remove it, all in the same step. It is not left on the server.

set +x; set -u
exec </dev/null
exec 3>&2 2>/dev/null

refuse() { printf '%s\n' "$1" >&3; exit 2; }

[ "$#" -eq 3 ] || refuse "usage: compare_setting.sh NAME FILE1 FILE2"

NAME=$1
F1=$2
F2=$3

[[ "$NAME" =~ ^[A-Z][A-Z0-9_]*$ ]] || refuse "bad setting name"

check_file() {
  # $1 = position word, $2 = path
  [ "${2##*/}" = ".env" ] || refuse "$1 file refused: its file name is not .env"
  [ -f "$2" ] || refuse "$1 file refused: not an existing regular file"
  [ -r "$2" ] || refuse "$1 file refused: not readable"
}
check_file first "$F1"
check_file second "$F2"

# Reads the value into the variable VALUE without starting any other program.
# Returns 0 when a NAME= line was found, 1 when there is none.
VALUE=''
read_value() {
  local line
  VALUE=''
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in
      "$NAME"=*)
        line=${line#*=}; line=${line#\"}; line=${line%\"}
        VALUE=$line
        return 0 ;;
    esac
  done < "$1"
  return 1
}

HAVE1=yes; HAVE2=yes
V1=''; V2=''
if read_value "$F1"; then V1=$VALUE; else HAVE1=no; fi
if read_value "$F2"; then V2=$VALUE; else HAVE2=no; fi
VALUE=''

if [ "$HAVE1" = no ] && [ "$HAVE2" = no ]; then
  printf 'MISSING %s %s\n' "$F1" "$F2"; exit 3
elif [ "$HAVE1" = no ]; then
  printf 'MISSING %s\n' "$F1"; exit 3
elif [ "$HAVE2" = no ]; then
  printf 'MISSING %s\n' "$F2"; exit 3
fi

if [ "$V1" = "$V2" ]; then
  printf 'EQUAL\n'; exit 0
fi
printf 'DIFFERENT\n'; exit 1
