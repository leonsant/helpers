# This script will list my scripts, projects, etc and provide some help about them
# It will search for help.json files to get the info it shows.
# It requires that jq is installed.
#
# Ideas:
# See if it is in github
# See if there are changes that were not pushed to github yet

help_files=$(find $1 -name help.json)
for hf in $help_files; do
    echo "########################################################"
    echo "Name: $(cat $hf | jq -r '.Name')"
    echo "Type: $(cat $hf | jq -r '.Type')"
    echo "Description: $(cat $hf | jq -r '.Description')"
    echo "########################################################"
done
