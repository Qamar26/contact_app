import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import 'InputField.dart';
import 'contactModel.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  // Controllers
  late final TextEditingController _userNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneNumberController;

  final _formKey = GlobalKey<FormState>();
  final ImagePicker _imagePicker = ImagePicker();
  File? _pickedImage;

  @override
  void initState() {
    super.initState();
    _userNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneNumberController = TextEditingController();
  }

  @override
  void dispose() {
    _userNameController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    final image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = File(image.path);
      });
    }
  }

  void _addNewContact() {
    if (_formKey.currentState!.validate()) {
      if (_pickedImage == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select an image"),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Add the new contact
      Contactmodel.Contacts.add(
        Contactmodel(
          username: _userNameController.text,
          email: _emailController.text,
          phone: _phoneNumberController.text,
          image: _pickedImage,
        ),
      );

      // Notify the Homescreen to update the UI
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Material(
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xff29384D),
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildImageSection(),
                    const SizedBox(height: 16),
                    _buildInputFields(),
                    const SizedBox(height: 16),
                    _buildSubmitButton(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection() {
    return Row(
      children: [
        // Display picked image or placeholder
        _pickedImage != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.file(
            _pickedImage!,
            height: 146,
            width: 146,
            fit: BoxFit.cover,
          ),
        )
            : GestureDetector(
          onTap: _pickImageFromGallery,
          child: Container(
            height: 146,
            width: 146,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: const Color(0xffFFF1D4),
                width: 2,
              ),
            ),
            child: Lottie.asset(
              'assets/Lottie/image_picker.json',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildUserInfoPreview(),
        ),
      ],
    );
  }

  Widget _buildUserInfoPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildPreviewText(_userNameController, "User Name"),
        const Divider(color: Color(0xffFFF1D4), thickness: 1),
        _buildPreviewText(_emailController, "Email"),
        const Divider(color: Color(0xffFFF1D4), thickness: 1),
        _buildPreviewText(_phoneNumberController, "+200000000000"),
      ],
    );
  }

  Widget _buildPreviewText(TextEditingController controller, String placeholder) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (context, value, child) {
        return Text(
          value.text.isEmpty ? placeholder : value.text,
          style: const TextStyle(
            color: Color(0xFFFDF6E3),
            fontSize: 16,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.none,
          ),
        );
      },
    );
  }

  Widget _buildInputFields() {
    return Column(
      children: [
        CustomInputField(
          textInputType: TextInputType.name,
          controller: _userNameController,
          hintText: "Enter User Name",
          validator: (value) => value!.isEmpty ? "Enter Your name" : null,
        ),
        const SizedBox(height: 8),
        CustomInputField(
          textInputType: TextInputType.emailAddress,
          controller: _emailController,
          hintText: "Enter User Email",
          validator: (value) {
            if (value!.isEmpty) {
              return "Enter User Email";
            } else if (!RegExp(
                r'^[a-zA-Z0-9._%±]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                .hasMatch(value)) {
              return "Enter valid email";
            }
            return null;
          },
        ),
        const SizedBox(height: 8),
        CustomInputField(
          textInputType: TextInputType.phone,
          controller: _phoneNumberController,
          hintText: "Enter User Phone",
          validator: (value) => value!.isEmpty ? "Enter User Phone" : null,
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xffFFF1D4),
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: _addNewContact,
      child: const Text(
        "Enter user",
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 20,
          color: Color(0xff29384D),
        ),
      ),
    );
  }
}