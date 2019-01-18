As of Jan 2019, the following works:
* Grab a token at https://api.slack.com/custom-integrations/legacy-tokens
* Fetch the script at 
https://gist.github.com/szarnyasg/eb91092cf1647a2df01bf0a6910338c6
* Note that this is a Python 2 script, so you need to install Python 2:

   ```console
   python2 ./slack_delete.py -t TOKEN -d DAYS
   ```