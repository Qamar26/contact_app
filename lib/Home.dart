import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'Card.dart';
import 'contactModel.dart';
import 'EmptyContacts.dart';
import 'splashscreen.dart';
import 'Data.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff29384D),
      body: Column(
        children: [
          _buildAppBar(),
          _buildContactList(),
        ],
      ),
      floatingActionButton: _buildFloatingActionButtons(),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 24),
      child: Row(
        children: [
          RouteImage(117, 39),
        ],
      ),
    );
  }

  Widget _buildContactList() {
    return Expanded(
      child: Contactmodel.Contacts.isEmpty
          ? const Emptycontacts()
          : Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemCount: Contactmodel.Contacts.length,
          itemBuilder: (context, index) => Contactcard(
            contact: Contactmodel.Contacts[index],
            index: index,
            callBackClick: (int index) {
              Contactmodel.Contacts.removeAt(index);
              setState(() {});
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingActionButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Visibility(
          visible: Contactmodel.Contacts.isNotEmpty,
          child: FloatingActionButton(
            onPressed: _deleteLastContact,
            child: const Icon(Icons.delete, color: Color(0xffffffff)),
            backgroundColor: const Color(0xffF93E3E),
          ),
        ),
        const SizedBox(height: 8),
        Visibility(
          visible: Contactmodel.Contacts.length <= 5,
          child: FloatingActionButton(
            onPressed: _showAddContactModal,
            child: const Icon(Icons.add, color: Color(0xff29384D)),
            backgroundColor: const Color(0xffFFF1D4),
          ),
        ),
      ],
    );
  }

  void _deleteLastContact() {
    setState(() {
      Contactmodel.Contacts.removeLast();
    });
  }

  void _showAddContactModal() async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xff29384D),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        ),
      ),
      builder: (context) => const AddContactScreen(),
    );

    // If a new contact was added, update the UI
    if (result == true) {
      setState(() {});
    }
  }
}