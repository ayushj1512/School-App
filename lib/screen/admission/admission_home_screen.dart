import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';

class AdmissionScreen extends StatefulWidget {
  const AdmissionScreen({super.key});

  @override
  State<AdmissionScreen> createState() => _AdmissionScreenState();
}

class _AdmissionScreenState extends State<AdmissionScreen> {
  final _formKey = GlobalKey<FormState>();
  final ImagePicker _picker = ImagePicker();

  // Student Info
  String name = '';
  String dob = '';
  String gender = 'Male';
  String studentClass = '';
  String address = '';

  // Parent Info
  String parentName = '';
  String parentPhone = '';
  String emergencyContact = '';
  String email = '';

  // Files
  File? photoFile;
  File? aadharFile;
  File? birthCertFile;

  Future<void> pickFile(Function(File) onPicked) async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      onPicked(File(picked.path));
    }
  }

  void submitForm() {
    if (_formKey.currentState!.validate() &&
        photoFile != null &&
        aadharFile != null &&
        birthCertFile != null) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Admission form submitted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields and upload documents.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget sectionCard({required String title, required Widget child}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.manrope(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }

  Widget inputField(String label,
      {TextInputType? type,
      FormFieldValidator<String>? validator,
      FormFieldSetter<String>? onSave}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        style: GoogleFonts.manrope(fontSize: 15),
        decoration: InputDecoration(
          labelText: "$label *",
          labelStyle: GoogleFonts.manrope(),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        keyboardType: type,
        validator: validator ?? (val) => val!.isEmpty ? "Required" : null,
        onSaved: onSave,
      ),
    );
  }

  Widget fileUploader(String label, File? file, Function(File) onPicked) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$label *", style: GoogleFonts.manrope(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () => pickFile(onPicked),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                border: Border.all(color: Colors.deepOrange.shade200),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.upload_file, color: Colors.deepOrange.shade400),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      file == null
                          ? "Tap to upload"
                          : "Uploaded: ${file.path.split('/').last}",
                      style: GoogleFonts.manrope(fontSize: 14),
                    ),
                  ),
                  if (file != null)
                    const Icon(Icons.check_circle, color: Colors.green),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Admission Form", style: GoogleFonts.manrope()),
        backgroundColor: Colors.deepOrange,
        elevation: 3,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                sectionCard(
                  title: "Student Information",
                  child: Column(
                    children: [
                      inputField("Full Name", onSave: (val) => name = val!),
                      inputField("Date of Birth", onSave: (val) => dob = val!),
                      DropdownButtonFormField<String>(
                        value: gender,
                        items: ['Male', 'Female', 'Other']
                            .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) => setState(() => gender = val!),
                        decoration: InputDecoration(
                          labelText: "Gender *",
                          labelStyle: GoogleFonts.manrope(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                        ),
                      ),
                      const SizedBox(height: 8),
                      inputField("Class Applying For", onSave: (val) => studentClass = val!),
                      inputField("Residential Address", onSave: (val) => address = val!),
                    ],
                  ),
                ),

                sectionCard(
                  title: "Parent/Guardian Information",
                  child: Column(
                    children: [
                      inputField("Parent/Guardian Name", onSave: (val) => parentName = val!),
                      inputField(
                        "Phone Number",
                        type: TextInputType.phone,
                        onSave: (val) => parentPhone = val!,
                        validator: (val) => val!.length != 10 ? "Enter 10-digit number" : null,
                      ),
                      inputField(
                        "Email ID",
                        type: TextInputType.emailAddress,
                        onSave: (val) => email = val!,
                        validator: (val) => !val!.contains('@') ? "Enter a valid email" : null,
                      ),
                      inputField(
                        "Emergency Contact Number",
                        type: TextInputType.phone,
                        onSave: (val) => emergencyContact = val!,
                      ),
                    ],
                  ),
                ),

                sectionCard(
                  title: "Upload Required Documents",
                  child: Column(
                    children: [
                      fileUploader("Student Photo", photoFile, (file) => setState(() => photoFile = file)),
                      fileUploader("Aadhar Card", aadharFile, (file) => setState(() => aadharFile = file)),
                      fileUploader("Birth Certificate", birthCertFile, (file) => setState(() => birthCertFile = file)),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: submitForm,
                    icon: const Icon(Icons.check_circle_outline,color: Colors.white,),
                    label: const Text("Submit Application",style: TextStyle(color:Colors.white ),),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
