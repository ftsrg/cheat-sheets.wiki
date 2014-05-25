### Converting a slideshow with animations to PDF
* Script: https://github.com/szarnyasg/Technology-Cheat-Sheets/tree/master/PowerPoint
* Source: http://neilmitchell.blogspot.hu/2007/11/powerpoint-pdf-part-2.html

### Embedding fonts in the Powerpoint document

### Save slides in high quality PNG
If you select a part of a slide and choose **Save as picture** from the local menu, the quality of the exported image will be low. Instead save the whole slide and crop if necessary.
* Registry change: http://support.microsoft.com/kb/827745
* Use **Save as**, select PNG
* If you select **All**, a folder is created with a PNG for each slide
* If you select **Only this occurrence**, a single file is created from the current slide

### Create a polyline using the Curve tool
The default connector cannot be used to create sophisticated polylines and realignes automatically when you drag an endpoint. Instead you can use the Curve tool to create a polyline.
* Select the Curve from the Shapes
* Hold down `Ctrl` and click to start the polyline
* Keep holding `Ctrl` and place points in the polyline.
* Double-click or `Enter` to end the polyline.
* You can move the points in the line through Format tab, Format shape and Edit points.

### Selection pane
For managing complex slides, go to the **Home** tab on the ribbon. From the **Editing** group choose **Select** | **Selection pane**. This allows you to set the visibility of the objects on the current slide, thus allowing you to hide the objects you are not concerned with at the moment (e.g. when creating an animation).

See also http://www.powerpointninja.com/powerpoint-2007/new-selection-pane-will-keep-you-sane/.

### Changes in Slide Master not applied to slides

If you change the footer or other parts of the Slide Master slides, sometimes you find that these changes do not appear on your slides. This happens if you changed something in your slides (such as deleted the footer). You can reapply the layout by right clicking on the slide and selecting Layout and the selected template.

If that still doesn't help, you can try deleting the problematic elements from your slide and re-add them through Insert.

See also: http://office.microsoft.com/en-001/powerpoint-help/why-arent-slide-master-changes-showing-up-in-my-slides-HA104020628.aspx

### Powerpoint in VMware: the vector graphical image on the clipboard gets rasterized

This applies if you run Powerpoint in VMware on a Linux host machine. If you put a vector graphical image (e.g. an arrow) on the clipboard and switch to the host machine, the image gets rasterized. If you go back to the virtual machine an insert it, it will be inserted as a simple rasterized image.