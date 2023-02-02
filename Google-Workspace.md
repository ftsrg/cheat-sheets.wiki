## Google Workspace

### Email forwarding

When setting email forwarding from another Gmail account, Gmail returns

> Authentication failed. Please check your username/password.
Server returned error: "535-5.7.8 Username and Password not accepted. Learn more at 535 5.7.8 https://support.google.com/mail/?p=BadCredentials s21-20020a05640217d500b0046267f8150csm6336871edy.19 - gsmtp , code: 535"

Workaround around needs multiple steps:

* Ask the Google Workspace administrator (root user) to turn on access for less secure apps. 
* Go to the user's settings and allow IMAP.
