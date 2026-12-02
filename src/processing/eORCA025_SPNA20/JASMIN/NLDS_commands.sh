# Create lists of files
for i in {195..202}; do find /full/path/to/outputs/*_$i*nc -type f > PROMOTE_SPNA20_Anemone_$i.list; done
find /full/path/to/outputs/*@(dom|mask)*nc -type f > PROMOTE_SPNA20_Anemone_dom.list

# Submit "putlist" requests to NLDS
for i in *.list; do
echo nlds putlist -l PROMOTE_SPNA20_Anemone_v1 -u <uname> -g <group> -t simulations:PROMOTE_SPNA20_Anemone_v1 -b putl_${i%.list} $i
done

# Check status of put requests
nlds stat -u <uname> -g <group> | grep PROMOTE
