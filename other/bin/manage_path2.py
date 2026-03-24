#!/c/Users/admin/bin/python27/python

import sys 
import os  
#import pdb 

#pdb.set_trace()

from autocomplete import AutoComplete 

#print len(sys.argv)
#print "------------" 

with open("C:/Users/admin/.path") as f:
    content = f.readlines()

content = [x.strip() for x in content] 
#print content
if len(sys.argv) == 1:
	a = AutoComplete(content)
	text = a.autoc()
        f = open('C:/users/admin/workfile', 'w')
	f.flush()
	f.write(text)

else:
	sys.stdout.write(content[int(sys.argv[1]) - 1])
#	sys.stdout.flush()

#sys.exit(0)


