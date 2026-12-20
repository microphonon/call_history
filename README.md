# Modify CWops call history file

This repository contains a simple bash script `cwops.sh` to add QTH data to the CWops [call history files](https://n1mmwp.hamdocs.com/mmfiles/categories/callhistory/) that can be downloaded from the N1MM website. These files are very useful in the weekly CWT operating events. Recent updates to the CWops call history files, however, no longer contain QTH information. The last file with this data appears to have been
CWOPS_4028-BBB.txt that (archived here) was created on 3 November 2026. 

This script appends QTH data from an older call history file into any newer file missing it.
It looks for matching callsigns and links the data to the entry if available. Callsigns that have been added to the database after 3 November 2026 will, of course, have to insert the QTH data manually.

The script uses the 50+ year-old AWK text processing language developed at Bell Labs. It was coded with the assistance of claude.ai and tested on Linux. It will probably work on MacOS and Windows with some effort, but I don't use those platforms and can't verify. To run the program, give it executable permission and place it in the same directory as the call history files. As an example, merging QTH data from CWOPS_4028-BBB.txt with the CWOPS_4058.txt file released on 12 December 2026 would enter the following at the command line:

`./cwops.sh CWOPS_4028-BBB.txt CWOPS_4058.txt`

The user is then prompted to specify a filename (eg. CWOPS_4058-AAA.txt) and the new merged call history file is created. It should load into any logging program that supports call history files. Instructions for loading this file into the N1MM software are [here](https://n1mmwp.hamdocs.com/setup/call-history/#downloading-call-history-text-files). The QTH of the station being worked will now appear in the GUI during the CWT. 

If you don't want to prepare your own file using the script, just download the CWOPS_*.txt file with the largest numeric index as it is the most current.  If there is enough community interest, updated call history files will be maintained in this repository. This is entirely free and open-source. Please report any issues or bugs.

Mike WB2FKO
