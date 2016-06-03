## Links

* [Tutorial](http://eclipsesource.com/blogs/tutorials/rcp-testing-tool-rcptt-basic-tutorial/)

## Troubleshooting

* `AUT Connection Error: <a feature project> does not exist`
  * Close the mentioned project in your workspace
* A test case fails indeterministically
  * Check for background jobs that can change any visible property, e.g. name or position
* A test case fails because a section is not found in the Properties view
  * Focus is handled a bit differently when executing a test, so make sure to explicitly click on a newly created item before using a selection-dependent view

## Guidelines of writing maintainable tests

* Query UI elements based on the underlying model
  * Introduce Java methods
  * Call them with the [`invoke` command](https://www.eclipse.org/rcptt/documentation/userguide/ecl/new-command-guide/)
  * Wrap the invocations in [procedures](https://www.eclipse.org/rcptt/documentation/userguide/procedures/)
* Derive UI strings from model using [`format`](http://download.xored.com/q7/docs/ecl-api/latest#format)
* Get raw property values with [`get-property <property> -raw`](https://www.eclipse.org/rcptt/documentation/faq/get-property-raw/)
* If something is not clear from the [ECL documentation](http://download.xored.com/q7/docs/ecl-api/latest), consult the following Ecore metamodels:
  * [ECL](http://git.eclipse.org/c/rcptt/org.eclipse.rcptt.git/plain/ecl/plugins/org.eclipse.rcptt.ecl.core/model/ecl.ecore)
  * [Tesla](http://git.eclipse.org/c/rcptt/org.eclipse.rcptt.git/plain/core/org.eclipse.rcptt.tesla.ecl/model/tesla.ecore)

