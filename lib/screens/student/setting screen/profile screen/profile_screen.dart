import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:matchmyride/main.dart';
import 'package:matchmyride/providers/validation_provider.dart';
import 'package:matchmyride/widgets/auth_button.dart';
import 'package:matchmyride/widgets/common_app_bar.dart';
import 'package:matchmyride/widgets/keys.dart';
import 'package:matchmyride/widgets/loading_dialogue.dart';
import 'package:matchmyride/widgets/shared_preferance.dart';
import 'package:provider/provider.dart';
import 'package:remixicon/remixicon.dart';
import '../../../../constant.dart';
import '../../../../widgets/category_tile.dart';
import '../../../../widgets/dp_edit_dialogue.dart';
import '../../../../widgets/edit_button.dart';
import '../../../../widgets/network_image.dart';
import '../../../../widgets/rectangular_textfield.dart';
import '../../../../widgets/selector_textfield.dart';
import '../../../carpooling/cp navigation screen/cp_navigation_screen.dart';
import '../../navigation screen/navigation_screen.dart';

/// List of states and union territories in India
final List<String> _stateList = [
  'Andhra Pradesh',
  'Arunachal Pradesh',
  'Assam',
  'Bihar',
  'Chhattisgarh',
  'Goa',
  'Gujarat',
  'Haryana',
  'Himachal Pradesh',
  'Jharkhand',
  'Karnataka',
  'Kerala',
  'Madhya Pradesh',
  'Maharashtra',
  'Manipur',
  'Meghalaya',
  'Mizoram',
  'Nagaland',
  'Odisha',
  'Punjab',
  'Rajasthan',
  'Sikkim',
  'Tamil Nadu',
  'Telangana',
  'Tripura',
  'Uttar Pradesh',
  'Uttarakhand',
  'West Bengal',
  'Andaman and Nicobar Islands',
  'Chandigarh',
  'Dadra and Nagar Haveli and Daman and Diu',
  'Lakshadweep',
  'Delhi',
  'Puducherry',
  'Ladakh',
  'Jammu and Kashmir',
];

/// Map for all cities according to state and union territories
const Map<String, List<String>> stateCityMapping = {
  'Andhra Pradesh': [
    'Visakhapatnam',
    'Vijayawada',
    'Guntur',
    'Nellore',
    'Kurnool',
    'Rajahmundry',
    'Tirupati',
    'Kakinada',
    'Eluru',
    'Anantapur'
  ],
  'Arunachal Pradesh': [
    'Itanagar',
    'Naharlagun',
    'Pasighat',
    'Tawang',
    'Ziro',
    'Bomdila',
    'Along',
    'Tezu',
    'Roing',
    'Khonsa'
  ],
  'Assam': [
    'Guwahati',
    'Dibrugarh',
    'Silchar',
    'Jorhat',
    'Nagaon',
    'Tinsukia',
    'Tezpur',
    'Karimganj',
    'Sivasagar',
    'Goalpara'
  ],
  'Bihar': [
    'Patna',
    'Gaya',
    'Bhagalpur',
    'Muzaffarpur',
    'Purnia',
    'Darbhanga',
    'Bihar Sharif',
    'Arrah',
    'Begusarai',
    'Katihar'
  ],
  'Chhattisgarh': [
    'Raipur',
    'Bhilai',
    'Bilaspur',
    'Korba',
    'Durg',
    'Rajnandgaon',
    'Jagdalpur',
    'Ambikapur',
    'Raigarh',
    'Mahasamund'
  ],
  'Goa': [
    'Panaji',
    'Margao',
    'Vasco da Gama',
    'Mapusa',
    'Ponda',
    'Bicholim',
    'Curchorem',
    'Cuncolim',
    'Sanquelim',
    'Valpoi'
  ],
  'Gujarat': [
    'Ahmedabad',
    'Surat',
    'Vadodara',
    'Rajkot',
    'Bhavnagar',
    'Jamnagar',
    'Junagadh',
    'Gandhinagar',
    'Anand',
    'Navsari'
  ],
  'Haryana': [
    'Gurgaon',
    'Faridabad',
    'Panchkula',
    'Ambala',
    'Yamunanagar',
    'Rohtak',
    'Hisar',
    'Karnal',
    'Sonipat',
    'Panipat'
  ],
  'Himachal Pradesh': [
    'Shimla',
    'Dharamshala',
    'Manali',
    'Solan',
    'Mandi',
    'Hamirpur',
    'Kullu',
    'Chamba',
    'Una',
    'Nahan'
  ],
  'Jharkhand': [
    'Ranchi',
    'Jamshedpur',
    'Dhanbad',
    'Bokaro Steel City',
    'Deoghar',
    'Hazaribagh',
    'Giridih',
    'Ramgarh',
    'Medininagar',
    'Chirkunda'
  ],
  'Karnataka': [
    'Bangalore',
    'Mysore',
    'Mangalore',
    'Hubli',
    'Belgaum',
    'Gulbarga',
    'Davangere',
    'Bellary',
    'Bijapur',
    'Shimoga'
  ],
  'Kerala': [
    'Thiruvananthapuram',
    'Kochi',
    'Kozhikode',
    'Kollam',
    'Thrissur',
    'Alappuzha',
    'Palakkad',
    'Malappuram',
    'Kottayam',
    'Kannur'
  ],
  'Madhya Pradesh': [
    'Bhopal',
    'Indore',
    'Gwalior',
    'Jabalpur',
    'Ujjain',
    'Sagar',
    'Ratlam',
    'Satna',
    'Dewas',
    'Murwara'
  ],
  'Maharashtra': [
    'Mumbai',
    'Pune',
    'Nagpur',
    'Nashik',
    'Thane',
    'Aurangabad',
    'Solapur',
    'Amravati',
    'Kolhapur',
    'Jalgaon'
  ],
  'Manipur': [
    'Imphal',
    'Thoubal',
    'Bishnupur',
    'Kakching',
    'Churachandpur',
    'Ukhrul',
    'Senapati',
    'Tamenglong',
    'Jiribam',
    'Moirang'
  ],
  'Meghalaya': [
    'Shillong',
    'Tura',
    'Nongpoh',
    'Jowai',
    'Nongstoin',
    'Baghmara',
    'Williamnagar',
    'Mairang',
    'Resubelpara',
    'Mawkyrwat'
  ],
  'Mizoram': [
    'Aizawl',
    'Lunglei',
    'Champhai',
    'Serchhip',
    'Kolasib',
    'Saiha',
    'Lawngtlai',
    'Mamit',
    'Hnahthial',
    'Saitual'
  ],
  'Nagaland': [
    'Kohima',
    'Dimapur',
    'Mokokchung',
    'Tuensang',
    'Wokha',
    'Zunheboto',
    'Mon',
    'Phek',
    'Kiphire',
    'Longleng'
  ],
  'Odisha': [
    'Bhubaneswar',
    'Cuttack',
    'Rourkela',
    'Brahmapur',
    'Sambalpur',
    'Puri',
    'Balasore',
    'Bhadrak',
    'Baripada',
    'Jharsuguda'
  ],
  'Punjab': [
    'Amritsar',
    'Ludhiana',
    'Jalandhar',
    'Patiala',
    'Bathinda',
    'Hoshiarpur',
    'Mohali',
    'Pathankot',
    'Batala',
    'Moga'
  ],
  'Rajasthan': [
    'Jaipur',
    'Jodhpur',
    'Kota',
    'Bikaner',
    'Ajmer',
    'Udaipur',
    'Bharatpur',
    'Sri Ganganagar',
    'Alwar',
    'Sikar'
  ],
  'Sikkim': [
    'Gangtok',
    'Namchi',
    'Geyzing',
    'Mangan',
    'Singtam',
    'Rangpo',
    'Jorethang',
    'Rongli',
    'Ravangla',
    'Chungthang'
  ],
  'Tamil Nadu': [
    'Chennai',
    'Coimbatore',
    'Madurai',
    'Tiruchirappalli',
    'Salem',
    'Tirunelveli',
    'Tiruppur',
    'Vellore',
    'Erode',
    'Thoothukudi'
  ],
  'Telangana': [
    'Hyderabad',
    'Warangal',
    'Nizamabad',
    'Khammam',
    'Karimnagar',
    'Ramagundam',
    'Mahbubnagar',
    'Nalgonda',
    'Adilabad',
    'Siddipet'
  ],
  'Tripura': [
    'Agartala',
    'Udaipur',
    'Dharmanagar',
    'Kailasahar',
    'Kumarghat',
    'Khowai',
    'Bishalgarh',
    'Ambassa',
    'Melaghar',
    'Sonamura'
  ],
  'Uttar Pradesh': [
    'Lucknow',
    'Kanpur',
    'Ghaziabad',
    'Agra',
    'Meerut',
    'Varanasi',
    'Allahabad',
    'Bareilly',
    'Aligarh',
    'Moradabad'
  ],
  'Uttarakhand': [
    'Dehradun',
    'Haridwar',
    'Roorkee',
    'Haldwani',
    'Rudrapur',
    'Kashipur',
    'Rishikesh',
    'Kotdwar',
    'Pithoragarh',
    'Almora'
  ],
  'West Bengal': [
    'Kolkata',
    'Asansol',
    'Siliguri',
    'Durgapur',
    'Bardhaman',
    'Malda',
    'Baharampur',
    'Habra',
    'Kharagpur',
    'Shantipur'
  ],
  'Andaman and Nicobar Islands': [
    'Port Blair',
    'Garacharma',
    'Bamboo Flat',
    'Rangat',
    'Mayabunder',
    'Diglipur',
    'Havelock',
    'Neil Island',
    'Car Nicobar',
    'Campbell Bay'
  ],
  'Chandigarh': ['Chandigarh'],
  'Dadra and Nagar Haveli and Daman and Diu': [
    'Daman',
    'Diu',
    'Silvassa',
    'Amli'
  ],
  'Lakshadweep': [
    'Kavaratti',
    'Agatti',
    'Amini',
    'Andrott',
    'Kalpeni',
    'Kadmat',
    'Kiltan',
    'Chetlat',
    'Bitra',
    'Minicoy'
  ],
  'Delhi': [
    'New Delhi',
    'Delhi',
    'Karol Bagh',
    'Lajpat Nagar',
    'Pitampura',
    'Rohini',
    'Saket',
    'Vasant Kunj',
    'Dwarka',
    'Connaught Place'
  ],
  'Puducherry': ['Puducherry', 'Karaikal', 'Mahe', 'Yanam'],
  'Ladakh': ['Leh', 'Kargil'],
  'Jammu and Kashmir': [
    'Srinagar',
    'Jammu',
    'Anantnag',
    'Baramulla',
    'Kathua',
    'Udhampur',
    'Sopore',
    'Rajouri',
    'Poonch',
    'Pulwama'
  ]
};

///list of genders
final List<String> _genderList = [
  "Male",
  "Female",
  "Other",
];

///list of role
final List<String> roleList = [
  "Student",
  "Carpooling",
];

///list of recurring
final List<String> recurringList = [
  "Yes",
  "No",
];

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<String> _cityList = [];
  late DateTime pickedDate;
  bool btnStatus = false;

  @override
  void initState() {
    Provider.of<ValidationProvider>(context, listen: false).mGetSchool();
    super.initState();
  }

  ///show date picker
  void calender() {
    showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryColor,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1700),
      lastDate: DateTime.now(),
    ).then((value) {
      ValidationProvider value12 = Provider.of<ValidationProvider>(
          navigatorKey.currentContext!,
          listen: false);
      setState(() {
        pickedDate = value!;
        value12.dateOfBirthController.text =
            readTimestamp(value.millisecondsSinceEpoch);
        btnStatus =
            value12.dateOfBirthController.text.isNotEmpty ? true : false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ValidationProvider>(
      builder: (context, value, child) => Scaffold(
        bottomNavigationBar: Container(
          margin: const EdgeInsets.all(10),
          color: scaffoldBackgroundColor,
          height: 55,
          child: authButton(
            buttonText: 'Continue',
            width: queryWidth,
            onPressed: btnStatus
                ? () async {
                    String? number = Shared.pref.getString("number");
                    showDialog<String>(
                      barrierDismissible: false,
                      context: context,
                      builder: (BuildContext context) => loadingDialogue(),
                    );
                    await value.mUpdateProfileInfo(
                      name: value.nameController.text,
                      dob: value.dateOfBirthController.text,
                      gender: value.selectedGender,
                      state: value.selectedState,
                      city: value.selectedCity,
                      role: value.selectedRole == "Student" ? 0 : 1,
                      recurring: value.selectedRecurring,
                      schoolName: value.schoolName,
                    );
                    await value.mGetUser(number: number!);
                    Navigator.pop(navigatorKey.currentContext!);
                    if (value.userModel!.role == 0) {
                      Navigator.pushReplacement(
                        navigatorKey.currentContext!,
                        MaterialPageRoute(
                            builder: (context) => const NavigationScreen(
                                  index: 0,
                                )),
                      );
                    } else {
                      Navigator.pushReplacement(
                        navigatorKey.currentContext!,
                        MaterialPageRoute(
                            builder: (context) => const CpNavigationScreen(
                                  index: 0,
                                )),
                      );
                    }
                    const snackBar = SnackBar(
                      content: Text(
                        'User Profile update successfully...!!!',
                        style: TextStyle(
                          fontSize: 12,
                        ),
                      ),
                      backgroundColor: Colors.green,
                    );
                    ScaffoldMessenger.of(navigatorKey.currentContext!)
                        .showSnackBar(snackBar);
                  }
                : null,
          ),
        ),
        appBar: commonAppBar(title: "Edit Profile", actions: [
          IconButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                          title: const Text("Delete Account"),
                          content: const Text(
                              "Are you sure you want to delete this account?"),
                          actions: [
                            MaterialButton(
                              color: red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              onPressed: () {
                                Navigator.pop(navigatorKey.currentContext!);
                              },
                              child: const Text(
                                "No",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            MaterialButton(
                              color: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(5),
                              ),
                              onPressed: () {
                                Navigator.pop(navigatorKey.currentContext!);
                              },
                              child: const Text(
                                "Yes",
                                style: TextStyle(
                                  color: white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ));
              },
              icon: const Icon(Remix.delete_bin_2_line)),
        ]),
        body: SafeArea(
          child: Scrollbar(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(10, 25, 10, 10),
              child: Column(
                children: [
                  //profile image
                  Stack(
                    alignment: Alignment.bottomRight,
                    clipBehavior: Clip.none,
                    children: [
                      ///image
                      value.profileBytes != null
                          ? Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                color: white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(100),
                                image: DecorationImage(
                                  image: MemoryImage(
                                    value.profileBytes,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                          : networkImage(
                              height: 100,
                              width: 100,
                              borderRadius: 100,
                              imageUrl: "${value.userModel!.profile}",
                            ),

                      //edit camera button
                      editButton(
                        context: context,
                        onTap: () {
                          showModalBottomSheet<void>(
                            backgroundColor: Colors.transparent,
                            context: context,
                            builder: (BuildContext context) {
                              return dpEditDialogue(

                                  ///actions camera, gallery, cancel
                                  onTapCamera: () async {
                                try {
                                  Navigator.pop(context);
                                  final ImagePicker picker = ImagePicker();
                                  final image = await picker.pickImage(
                                      source: ImageSource.camera);
                                  final imageBytes = await image!.readAsBytes();
                                  final imagesname = image.name;
                                  value.mUpdateProfile(
                                      profileName: imagesname,
                                      profileBytes: imageBytes);
                                  setState(() {
                                    btnStatus = true;
                                  });
                                } catch (e) {
                                  Keys.scaffoldMessengerKey.currentState!
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(e.toString().replaceAll(
                                          "Null check operator used on a null value",
                                          "Please select an image for display picture (DP)")),
                                      duration: const Duration(seconds: 4),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              }, onTapGallery: () async {
                                try {
                                  Navigator.pop(context);
                                  final ImagePicker picker = ImagePicker();
                                  final image = await picker.pickImage(
                                      source: ImageSource.gallery);
                                  final imageBytes = await image!.readAsBytes();
                                  final imagesname = image.name;
                                  value.mUpdateProfile(
                                      profileName: imagesname,
                                      profileBytes: imageBytes);
                                  setState(() {
                                    btnStatus = true;
                                  });
                                } catch (e) {
                                  Keys.scaffoldMessengerKey.currentState!
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(e.toString().replaceAll(
                                          "Null check operator used on a null value",
                                          "Please select an image for display picture (DP)")),
                                      duration: const Duration(seconds: 4),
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
                      ),
                    ],
                  ),

                  //space
                  const SizedBox(
                    height: 35,
                  ),

                  //name
                  rectangularTextField(
                    label: 'Enter Name',
                    prefixIcon: const Icon(
                      Remix.user_line,
                      size: 20,
                      color: black,
                    ),
                    controller: value.nameController,
                    onChanged: (v) {
                      setState(() {
                        btnStatus =
                            value.nameController.text.isNotEmpty ? true : false;
                      });
                    },
                  ),

                  //space
                  gap25,

                  //date of birth
                  rectangularTextField(
                    label: 'Enter Date of birth',
                    readOnly: true,
                    prefixIcon: const Icon(
                      Remix.calendar_2_line,
                      size: 20,
                      color: black,
                    ),
                    controller: value.dateOfBirthController,
                    onTap: () {
                      calender();
                    },
                  ),

                  //space
                  gap25,

                  //select gender
                  selectorTextField(
                    label: value.selectedGender.isEmpty
                        ? "Select Gender"
                        : value.selectedGender,
                    prefixIcon: Remix.open_arm_line,
                    onTap: () {
                      showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                          ),
                          builder: (BuildContext context) {
                            return Scrollbar(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: List.generate(_genderList.length,
                                      (index) {
                                    return categoryTile(
                                      title: _genderList[index],
                                      onTap: () {
                                        Navigator.pop(context);
                                        setState(() {
                                          value.selectedGender =
                                              _genderList[index];
                                          btnStatus = value.selectedGender !=
                                                  "Select Gender"
                                              ? true
                                              : false;
                                        });
                                      },
                                    );
                                  }),
                                ),
                              ),
                            );
                          });
                    },
                  ),

                  //space
                  gap25,

                  //select role
                  selectorTextField(
                    label: value.selectedRole.isEmpty
                        ? "Select Role"
                        : value.selectedRole,
                    prefixIcon: Remix.star_smile_line,
                    onTap: () {
                      showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                          ),
                          builder: (BuildContext context) {
                            return Scrollbar(
                              child: SingleChildScrollView(
                                child: Column(
                                  children:
                                      List.generate(roleList.length, (index) {
                                    return categoryTile(
                                      title: roleList[index],
                                      onTap: () {
                                        Navigator.pop(context);
                                        setState(() {
                                          value.selectedRole = roleList[index];
                                          btnStatus = value.selectedRole !=
                                                  "Select Role"
                                              ? true
                                              : false;
                                        });
                                      },
                                    );
                                  }),
                                ),
                              ),
                            );
                          });
                    },
                  ),

                  //space
                  gap25,
                  //select state
                  value.selectedRole == "Student"
                      ? selectorTextField(
                          label: value.schoolName.isEmpty
                              ? "Select School Name"
                              : value.schoolName,
                          prefixIcon: Remix.building_2_line,
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                showDragHandle: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10),
                                  ),
                                ),
                                builder: (BuildContext context) {
                                  return Scrollbar(
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: List.generate(
                                            value.schoolModel.length, (index) {
                                          return categoryTile(
                                            title:
                                                value.schoolModel[index].name!,
                                            onTap: () {
                                              Navigator.pop(context);
                                              setState(() {
                                                value.schoolName = value
                                                    .schoolModel[index].name!;
                                                btnStatus =
                                                    value.schoolName.isNotEmpty
                                                        ? true
                                                        : false;
                                              });
                                            },
                                          );
                                        }),
                                      ),
                                    ),
                                  );
                                });
                          },
                        )
                      : const SizedBox(),

                  //space
                  value.selectedRole == "Student" ? gap25 : const SizedBox(),
                  value.selectedRole == "Carpooling"
                      ? const Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            "Do you want this to be a recurring ride?",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ))
                      : const SizedBox(),
                  value.selectedRole == "Carpooling" ? gap5 : const SizedBox(),
                  value.selectedRole == "Carpooling"
                      ? selectorTextField(
                          label: value.selectedRecurring.isEmpty
                              ? "Select Recurring Ride"
                              : value.selectedRecurring,
                          prefixIcon: Remix.building_2_line,
                          onTap: () {
                            showModalBottomSheet(
                                context: context,
                                showDragHandle: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    topRight: Radius.circular(10),
                                  ),
                                ),
                                builder: (BuildContext context) {
                                  return Scrollbar(
                                    child: SingleChildScrollView(
                                      child: Column(
                                        children: List.generate(
                                            recurringList.length, (index) {
                                          return categoryTile(
                                            title: recurringList[index],
                                            onTap: () {
                                              Navigator.pop(context);
                                              setState(() {
                                                value.selectedRecurring =
                                                    recurringList[index];
                                                btnStatus = value
                                                        .selectedRecurring
                                                        .isNotEmpty
                                                    ? true
                                                    : false;
                                              });
                                            },
                                          );
                                        }),
                                      ),
                                    ),
                                  );
                                });
                          },
                        )
                      : const SizedBox(),

                  //space
                  value.selectedRole == "Carpooling" ? gap25 : const SizedBox(),
                  //mobile number
                  rectangularTextField(
                    label: 'Mobile Number',
                    prefixIcon: const Icon(
                      Remix.smartphone_line,
                      size: 20,
                      color: black,
                    ),
                    controller: value.mobileController,
                    readOnly: true,
                    onTap: () {
                      Keys.scaffoldMessengerKey.currentState!.showSnackBar(
                        const SnackBar(
                          backgroundColor: Colors.red,
                          duration: Duration(seconds: 4),
                          content: Text("Can't change mobile number"),
                        ),
                      );
                    },
                  ),

                  //space
                  gap25,

                  //select state
                  selectorTextField(
                    label: value.selectedState.isEmpty
                        ? "Select State"
                        : value.selectedState,
                    prefixIcon: Remix.building_2_line,
                    onTap: () {
                      showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                          ),
                          builder: (BuildContext context) {
                            return Scrollbar(
                              child: SingleChildScrollView(
                                child: Column(
                                  children:
                                      List.generate(_stateList.length, (index) {
                                    return categoryTile(
                                      title: _stateList[index],
                                      onTap: () {
                                        Navigator.pop(context);
                                        setState(() {
                                          value.selectedState =
                                              _stateList[index];
                                          _cityList = stateCityMapping[
                                              value.selectedState]!;
                                          value.selectedCity = "Select City";
                                          btnStatus = value.selectedState !=
                                                  "Select State"
                                              ? true
                                              : false;
                                        });
                                      },
                                    );
                                  }),
                                ),
                              ),
                            );
                          });
                    },
                  ),

                  //space
                  gap25,

                  //select district
                  selectorTextField(
                    label: value.selectedCity.isEmpty
                        ? "Select District"
                        : value.selectedCity,
                    prefixIcon: Remix.hotel_line,
                    onTap: () {
                      showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                          ),
                          builder: (BuildContext context) {
                            return Scrollbar(
                              child: SingleChildScrollView(
                                child: Column(
                                  children:
                                      List.generate(_cityList.length, (index) {
                                    return categoryTile(
                                      title: _cityList[index],
                                      onTap: () {
                                        Navigator.pop(context);
                                        setState(() {
                                          value.selectedCity = _cityList[index];
                                          btnStatus = value.selectedCity !=
                                                  "Select City"
                                              ? true
                                              : false;
                                        });
                                      },
                                    );
                                  }),
                                ),
                              ),
                            );
                          });
                    },
                  ),

                  //space
                  gap25,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
