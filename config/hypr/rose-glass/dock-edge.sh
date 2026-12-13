#!/bin/sh
case ${1:-} in
    show) exec noctalia msg dock-show ;;
    hide) exec noctalia msg dock-hide ;;
    *) exit 2 ;;
esac
