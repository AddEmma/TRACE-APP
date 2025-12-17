import 'package:flutter/material.dart';
import 'package:trace_app/image_field_screen.dart';
import 'package:trace_app/screens/final_entity_register_screen.dart';

class RegisterEntityNextScreen extends StatefulWidget {
  const RegisterEntityNextScreen({super.key});

  @override
  State<RegisterEntityNextScreen> createState() {
    return _RegisterEntityNextScreenState();
  }
}

// TextEditingController userInput = TextEditingController();

// Color c1 = Colors.amber;
// Color? selectedColor;
// String dropdownValue = 'Market Aggregation';
String? selectedAggregatorType;

class _RegisterEntityNextScreenState extends State<RegisterEntityNextScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Register new entity',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_outlined)),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 79),
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Register aggregator',
                          style: TextStyle(fontSize: 26),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: TextField(
                      // controller: userInput,
                      decoration: InputDecoration(
                        hintText: 'Enter your organization name here',
                        labelText: 'Your name goes here',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: TextField(
                      // controller: userInput,
                      decoration: InputDecoration(
                        hintText: 'Who should we contact?',
                        labelText: 'Contact person\'s name',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: TextField(
                      // controller: userInput,
                      decoration: InputDecoration(
                        hintText: 'Your phone number',
                        labelText: 'Enter a valid number',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: TextField(
                      // controller: userInput,
                      decoration: InputDecoration(
                        hintText: 'e.g 00000',
                        labelText: 'Tax Identification Number',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: TextField(
                      // controller: userInput,
                      decoration: InputDecoration(
                        hintText: 'Enter amount in GH',
                        labelText: 'Registration fee',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(1),
                    child: DropdownMenu<String>(
                      initialSelection: selectedAggregatorType,
                      onSelected: (String? newValue) {
                        setState(() {
                          selectedAggregatorType = newValue;
                        });
                      },
                      label: const Text('Select an option'),
                      // hintText: 'Aggregation type',

                      // enableSearch: true,
                      width: MediaQuery.sizeOf(context).width,
                      // width: 280,
                      inputDecorationTheme: const InputDecorationTheme(
                        border: OutlineInputBorder(),
                      ),
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(
                          value: 'Market Aggregation',
                          label: 'Market Aggregation',
                        ),
                        DropdownMenuEntry(
                          value: 'Aggregation',
                          label: 'Aggregation',
                        ),
                        DropdownMenuEntry(value: 'Market', label: 'Market'),
                      ],
                    ),
                  ),

                  // DropdownMenu(
                  //   enableSearch: true,
                  //   hintText: 'Tap to select',
                  //   dropdownMenuEntries: <DropdownMenuEntry<Color>>[
                  //     DropdownMenuEntry(
                  //       value: Colors.grey,
                  //       label: 'Market aggregation',
                  //     ),
                  //     DropdownMenuEntry(
                  //       value: Colors.grey,
                  //       label: 'Market aggregation',
                  //     ),
                  //   ],
                  // ),
                  SizedBox(height: 20),

                  ImageFieldScreen(),

                  SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return FinalEntityRegisterScreen();
                            },
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Register entity',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
