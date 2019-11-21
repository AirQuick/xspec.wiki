XSpec is integrated with the <a href="http://www.oxygenxml.com" target="_blank">Oxygen XML editor</a> since version 14.0. Check out the <a href="https://www.oxygenxml.com/doc/ug-editor/topics/xslt-unit-test-xspec.html" target="_blank">official Oxygen documentation</a>.

Oxygen published a <a href="https://www.oxygenxml.com/events/2018/webinar_xspec_unit_testing_for_xslt_and_schematron.html" target="_blank">webinar on testing XSLT and Schematron with XSpec</a>.

<a href="https://www.oxygenxml.com/events/2018/webinar_xspec_unit_testing_for_xslt_and_schematron.html" target="_blank"><img src="https://img.youtube.com/vi/Njo4tauHZbQ/maxresdefault.jpg" alt="Oxygen Webinar - XSpec Unit Testing for XSLT and Schematron" width="800"/></a>

## Running the latest version of XSpec with Oxygen

Sometimes you may want to run the latest version of XSpec instead of the built-in version. There are several ways to do that:

* [Loading XSpec Framework via Oxygen Add-on](#loading-xspec-framework-via-oxygen-add-on)
* [Loading XSpec Framework via Oxygen Project](#loading-xspec-framework-via-oxygen-project)
* [Loading XSpec Framework via Oxygen Global Preferences](#loading-xspec-framework-via-oxygen-global-preferences)
* [Configuring XSpec Transformation Scenario](#configuring-xspec-transformation-scenario)
* [Overwriting the built-in XSpec Framework](#overwriting-the-built-in-xspec-framework) (not recommended)

Select one of them best suited to your needs.

### Loading XSpec Framework via Oxygen Add-on

(not available yet)

### Loading XSpec Framework via Oxygen Project

(not available yet)

### Loading XSpec Framework via Oxygen Global Preferences

(not available yet)

### Configuring XSpec Transformation Scenario

This way has the least impact on your Oxygen environment. In this way, the latest version of XSpec takes effect only when you run a specific Transformation Scenario. The latest version of XSpec schema does not take effect in your Oxygen editing environment.

To use this method, you duplicate the built-in transformation scenario and specify an external XSpec to use with it.

1. Clone this repository. For example, clone it into `/test/xspec/` (Linux/macOS) or `C:\test\xspec\` (Windows).

    Linux/macOS:
    ```shell
    git clone https://github.com/xspec/xspec.git /test/xspec
    ```
    Windows:
    ```winbatch
    git clone https://github.com/xspec/xspec.git C:\test\xspec
    ```
    Make sure you now have `/test/xspec/build.xml` or `C:\test\xspec\build.xml`.

1. In Oxygen, open your `.xspec` file.

1. In the **Transformation Scenarios** pane, duplicate **Run XSpec Test**.

1. In the **Options** tab of **Edit Ant Scenario** dialog, specify `/test/xspec` or `C:\test\xspec` in **Working 
directory**.

1. In the **Parameters** tab, set `xspec.project.dir` = `/test/xspec/` or `C:\test\xspec`.

1. If the **catalog** parameter uses `${pdu}`, replace it with `${pd}`.

1. Depending on your Oxygen version, you may need to edit or add more [parameters](Running-with-Ant#useful-properties) such as `test.type` or `xspec.fail`.

1. Click **OK** to close the **Edit Ant Scenario** dialog.

1. Apply the new duplicated transformation scenario.

    ==> Oxygen runs XSpec and will open the test result report HTML in your default browser.

### Overwriting the built-in XSpec Framework

Copying this repository over to the built-in `[Oxygen installation]/frameworks/xspec` folder would work, but this is not recommended.