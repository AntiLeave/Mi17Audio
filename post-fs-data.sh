MODPATH=${0%/*}

# MODPATH=/data/adb/modules/Mi17Audio

cd "$MODPATH"
for i in `/bin/find odm system -type f -printf "%p "`; do
    /bin/mount "$MODPATH/$i" "/$i"
    restorecon "/$i"
done
