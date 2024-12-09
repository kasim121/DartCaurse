/*

Step-by-Step Explanation with Examples
Scenario: Profile Management
Imagine we are building a Flutter app where the user can:

View their profile.
Edit their profile.
Bad Example (No SRP)
Here, a single class handles UI, business logic, and data fetching.




class ProfileScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(controller: nameController, decoration: InputDecoration(hintText: "Name")),
        TextField(controller: emailController, decoration: InputDecoration(hintText: "Email")),
        ElevatedButton(
          onPressed: () {
            // Handle save logic here
            String name = nameController.text;
            String email = emailController.text;

            // Simulate data save
            print("Saved: $name, $email");
          },
          child: Text("Save"),
        ),
      ],
    );
  }
  



Problems with the Above Code:

UI and Business Logic Mix:
The ProfileScreen class handles both the UI and save logic.

Difficult to Test:
You can't test save functionality independently.

Violation of SRP:
This class has multiple responsibilities: UI rendering, form handling, and saving data


}*/
