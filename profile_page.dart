import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController(text: "Janica Abayon");
  final _emailController = TextEditingController(text: "abayon@gmail.com");
  final _genderController = TextEditingController(text: "female");
  final _dobController = TextEditingController(text: "10/19/2004");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 59, 47, 196),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 65,
              backgroundImage: NetworkImage(
                "https://scontent.fdvo2-1.fna.fbcdn.net/v/t39.30808-6/487289726_1974094226332722_6298175532450922970_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=cc71e4&_nc_eui2=AeEs-sqgz0tKmfkMfJ2UIx9mBe5j4GLflKcF7mPgYt-UpyD7W9W-tuH94epnzdRvbdZpgoaJoThJw5Y_cFYRPIfI&_nc_ohc=jqD-bD_Z1x0Q7kNvwGRJY3d&_nc_oc=AdnhWW-mzqcGZEbs8W3-eaP1e7SZdTerRZh5Dkkncli5vfdSNQfDIgze8r7wMF29wJ9843gBNegqKCmXOymL9oh8&_nc_zt=23&_nc_ht=scontent.fdvo2-1.fna&_nc_gid=kGjQ6Wocycl6pJpFuU7xzQ&oh=00_AfdnbbrveFQS5ZMaaY1ByVhV81mWzYmfMcm1-dOw4WBRDw&oe=68F79D40",
              ),
            ),

            const SizedBox(height: 25),

            Text(
              _nameController.text,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 0, 0),
              ),
            ),
            Text("@abayon.com", style: TextStyle(color: Colors.grey[700])),

            const SizedBox(height: 30),

            _buildTextField("Full Name", _nameController, Icons.person),
            _buildTextField("Email", _emailController, Icons.email),
            _buildTextField("Gender", _genderController, Icons.male),
            _buildTextField(
              "Date of Birth",
              _dobController,
              Icons.calendar_today,
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Profile saved successfully!"),
                    backgroundColor: Color.fromARGB(255, 79, 90, 206),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 80,
                  vertical: 14,
                ),
              ),
              child: const Text(
                "Save Changes",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.deepPurple),
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.deepPurpleAccent),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
