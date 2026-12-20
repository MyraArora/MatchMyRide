import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import '../../../../constant.dart';
import '../../../../main.dart';
import '../../../../widgets/auth_button.dart';
import '../../../../widgets/dp_edit_dialogue.dart';
import '../../../../widgets/keys.dart';

class UploadIdScreen extends StatefulWidget {
  const UploadIdScreen({
    super.key,
  });

  @override
  State<UploadIdScreen> createState() => _UploadIdScreenState();
}

class _UploadIdScreenState extends State<UploadIdScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scaffold(
        bottomNavigationBar: Container(
          margin: const EdgeInsets.all(10),
          color: scaffoldBackgroundColor,
          height: 55,
          child: authButton(
            width: queryWidth,
            buttonText: 'Submit',
            onPressed: value.documentFrontBytes != null &&
                    value.documentBackBytes != null
                ? () async {
                    showDialog(
                      context: context,
                      builder: (context) => loadingDialogue(),
                    );
                    await value.mUploadDocument();
                    Navigator.pop(navigatorKey.currentContext!);
                    showDialog(
                      context: navigatorKey.currentContext!,
                      builder: (_) => AlertDialog(
                        title: const Text("Alert!"),
                        content: const Text(
                            "Your document has been successfully uploaded. You will be able to book ride or publish ride into the system once it has been approved. Thank you for your patience and understanding."),
                        actions: [
                          MaterialButton(
                            color: primaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            onPressed: () {
                              Navigator.pop(navigatorKey.currentContext!);
                              Navigator.pop(navigatorKey.currentContext!);
                            },
                            child: const Text(
                              "Ok",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                : null,
          ),
        ),
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Upload Identity Proof"),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Remix.arrow_left_s_line,
            ),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              children: [
                ///-----------------------------front side---------------------------///
                //heading
                const Text(
                  "Upload Front side of Document",
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //space
                gap10,

                //upload container
                value.documentFrontBytes == null
                    ? DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        padding: const EdgeInsets.all(2),
                        color: primaryColor,
                        dashPattern: const [10, 5],
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
                          child: Container(
                            height: 200,
                            width: queryWidth,
                            decoration: BoxDecoration(
                              color: grey.withOpacity(0.3),
                            ),
                            child: IconButton(
                              onPressed: () {
                                showModalBottomSheet<void>(
                                  backgroundColor: Colors.transparent,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return dpEditDialogue(

                                        ///actions camera, gallery, cancel
                                        onTapCamera: () async {
                                      try {
                                        Navigator.pop(context);
                                        final ImagePicker picker =
                                            ImagePicker();
                                        final image = await picker.pickImage(
                                            source: ImageSource.camera);
                                        final imageBytes =
                                            await image!.readAsBytes();
                                        final imagesname = image.name;
                                        value.mUpdateDocumentFront(
                                            documentFrontName: imagesname,
                                            documentFrontBytes: imageBytes);
                                        setState(() {});
                                      } catch (e) {
                                        Keys.scaffoldMessengerKey.currentState!
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString().replaceAll(
                                                "Null check operator used on a null value",
                                                "Please select an image for display picture (DP)")),
                                            duration:
                                                const Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }, onTapGallery: () async {
                                      try {
                                        Navigator.pop(context);
                                        final ImagePicker picker =
                                            ImagePicker();
                                        final image = await picker.pickImage(
                                            source: ImageSource.gallery);
                                        final imageBytes =
                                            await image!.readAsBytes();
                                        final imagesname = image.name;
                                        value.mUpdateDocumentFront(
                                            documentFrontName: imagesname,
                                            documentFrontBytes: imageBytes);
                                        setState(() {});
                                      } catch (e) {
                                        Keys.scaffoldMessengerKey.currentState!
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString().replaceAll(
                                                "Null check operator used on a null value",
                                                "Please select an image for display picture (DP)")),
                                            duration:
                                                const Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }, onTapCancel: () {
                                      Navigator.pop(context);
                                    });
                                  },
                                );
                              },
                              icon: const Icon(
                                Remix.add_fill,
                                size: 100,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ),
                      )
                    : DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        padding: const EdgeInsets.all(2),
                        color: primaryColor,
                        dashPattern: const [10, 5],
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
                          child: Column(
                            children: [
                              Container(
                                height: 200,
                                width: queryWidth,
                                decoration: BoxDecoration(
                                  color: grey.withOpacity(0.3),
                                  image: DecorationImage(
                                    image:
                                        MemoryImage(value.documentFrontBytes),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              ///remove button
                              SizedBox(
                                width: queryWidth,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: red,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                  ),
                                  onPressed: () {
                                    value.mRemoveDocumentFront();
                                  },
                                  child: const Text(
                                    "Remove",
                                    style: TextStyle(
                                      color: white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                //space
                gap25,

                ///-----------------------------back side---------------------------///
                //heading
                const Text(
                  "Upload Back side of Document",
                  style: TextStyle(
                    color: black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                //space
                gap10,

                //upload container
                value.documentBackBytes == null
                    ? DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        padding: const EdgeInsets.all(2),
                        color: primaryColor,
                        dashPattern: const [10, 5],
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
                          child: Container(
                            height: 200,
                            width: queryWidth,
                            decoration: BoxDecoration(
                              color: grey.withOpacity(0.3),
                            ),
                            child: IconButton(
                              onPressed: () {
                                showModalBottomSheet<void>(
                                  backgroundColor: Colors.transparent,
                                  context: context,
                                  builder: (BuildContext context) {
                                    return dpEditDialogue(

                                        ///actions camera, gallery, cancel
                                        onTapCamera: () async {
                                      try {
                                        Navigator.pop(context);
                                        final ImagePicker picker =
                                            ImagePicker();
                                        final image = await picker.pickImage(
                                            source: ImageSource.camera);
                                        final imageBytes =
                                            await image!.readAsBytes();
                                        final imagesname = image.name;
                                        value.mUpdateDocumentBack(
                                            documentBackName: imagesname,
                                            documentBackBytes: imageBytes);
                                        setState(() {});
                                      } catch (e) {
                                        Keys.scaffoldMessengerKey.currentState!
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString().replaceAll(
                                                "Null check operator used on a null value",
                                                "Please select an image for display picture (DP)")),
                                            duration:
                                                const Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }, onTapGallery: () async {
                                      try {
                                        Navigator.pop(context);
                                        final ImagePicker picker =
                                            ImagePicker();
                                        final image = await picker.pickImage(
                                            source: ImageSource.gallery);
                                        final imageBytes =
                                            await image!.readAsBytes();
                                        final imagesname = image.name;
                                        value.mUpdateDocumentBack(
                                            documentBackName: imagesname,
                                            documentBackBytes: imageBytes);
                                        setState(() {});
                                      } catch (e) {
                                        Keys.scaffoldMessengerKey.currentState!
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(e.toString().replaceAll(
                                                "Null check operator used on a null value",
                                                "Please select an image for display picture (DP)")),
                                            duration:
                                                const Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      }
                                    }, onTapCancel: () {
                                      Navigator.pop(context);
                                    });
                                  },
                                );
                              },
                              icon: const Icon(
                                Remix.add_fill,
                                size: 100,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ),
                      )
                    : DottedBorder(
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        padding: const EdgeInsets.all(2),
                        color: primaryColor,
                        dashPattern: const [10, 5],
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(12)),
                          child: Column(
                            children: [
                              Container(
                                height: 200,
                                width: queryWidth,
                                decoration: BoxDecoration(
                                  color: grey.withOpacity(0.3),
                                  image: DecorationImage(
                                    image: MemoryImage(value.documentBackBytes),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),

                              ///remove button
                              SizedBox(
                                width: queryWidth,
                                child: TextButton(
                                  style: TextButton.styleFrom(
                                    backgroundColor: red,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                  ),
                                  onPressed: () {
                                    value.mRemoveDocumentBack();
                                  },
                                  child: const Text(
                                    "Remove",
                                    style: TextStyle(
                                      color: white,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
