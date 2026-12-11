class SignUpModel {
  String firstName;
  String lastName;
  String email;
  String password;
  bool agreedToTerms;

  // Constructor
  SignUpModel({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    this.agreedToTerms = false,
  });

  // Validate first name
  String? validateFirstName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your first name';
    }

    return null;
  }

  // Validate last name
  String? validateLastName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your last name';
    }

    return null;
  }

  // Validate email
  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$')
        .hasMatch(value.trim())) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Validate password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  // Convert data into a Map
  Map<String, dynamic> toJson() {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
    };
  }
}
