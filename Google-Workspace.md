## Google Workspace

### Using a Google Workspace email account as an alias from Gmail

When setting email aliasing from another Gmail account, Gmail returns the following error message:

> Authentication failed. Please check your username/password.
Server returned error: "535-5.7.8 Username and Password not accepted. Learn more at 535 5.7.8 https://support.google.com/mail/?p=BadCredentials s21-20020a05640217d500b0046267f8150csm6336871edy.19 - gsmtp , code: 535"

Working around this needs multiple steps:

* Ask the Google Workspace administrator (root user) to turn on access for "Less secure apps" (either globally or specifically for your user).
* Go to the **Email settings** of the user you want to use as an alias and allow IMAP. To do so, Under "IMAP access: (access Gmail from other clients using IMAP)" select **Enable IMAP**.
* Go to the **Google Account settings** of the user you want use as an alias. Under **Security**, select **Less secure app access** and turn it to **ON**.

With these handled, you can now:

* Add your alias with its full username (`xx@yy.zz`) and password
* Receive the confirmation email, open the link and click **Confirm**.
