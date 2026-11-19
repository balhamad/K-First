import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  DateTime? _dateOfBirth;
  List<String> _dormOptions = [];
  String? _selectedDorm;
  bool _isLoadingDorms = true;
  String? _dormError;
  bool _isLoading = false;
  String? _message;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDormOptions();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _loadDormOptions() async {
    setState(() {
      _isLoadingDorms = true;
      _dormError = null;
    });

    try {
      final response = await Supabase.instance.client.rpc('get_dorm_options');
      if (response is! List) {
        throw Exception('The dorm options response was not a list.');
      }

      final dormOptions = response.whereType<String>().toList();
      if (dormOptions.isEmpty) {
        throw Exception('No dorm options were returned by the database.');
      }

      if (!mounted) return;
      setState(() {
        _dormOptions = dormOptions;
        _isLoadingDorms = false;
      });
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingDorms = false;
        _dormError = 'Could not load dorm options: $error';
      });
    }
  }

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    final dateOfBirth = _dateOfBirth;
    if (dateOfBirth == null) return;

    setState(() {
      _isLoading = true;
      _message = null;
      _error = null;
    });

    try {
      final response = await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        data: {
          'first_name': _firstNameController.text.trim(),
          'last_name': _lastNameController.text.trim(),
          'date_of_birth': dateOfBirth.toIso8601String().split('T').first,
          'dorm': _selectedDorm,
        },
      );

      if (!mounted) return;
      if (response.session != null) {
        Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
      } else {
        setState(() {
          _message =
              'Account created. Check your email for a verification link, '
              'then sign in.';
        });
      }
    } on AuthException catch (error) {
      if (mounted) setState(() => _error = error.message);
    } on Exception catch (error) {
      if (mounted) setState(() => _error = 'Could not sign up: $error');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/buzzing trail 3.png',
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: SizedBox(
                width: screenSize.width > 450 ? 400 : screenSize.width,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 20,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF110C26),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Sign up',
                          style: GoogleFonts.alata(
                            color: const Color(0xFF110C26),
                            fontSize: 24,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildInputField(
                          'First Name',
                          _firstNameController,
                          validator: (value) => _required(value, 'First name'),
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          'Last Name',
                          _lastNameController,
                          validator: (value) => _required(value, 'Last name'),
                        ),
                        const SizedBox(height: 16),
                        _buildDateOfBirthField(),
                        const SizedBox(height: 16),
                        _buildDormField(),
                        const SizedBox(height: 16),
                        _buildInputField(
                          'abc@kzoo.edu',
                          _emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            final requiredError = _required(value, 'Email');
                            if (requiredError != null) return requiredError;
                            if (!value!.contains('@')) {
                              return 'Enter a valid email address';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          'Your password',
                          _passwordController,
                          isPassword: true,
                          validator: (value) {
                            final requiredError = _required(value, 'Password');
                            if (requiredError != null) return requiredError;
                            if (value!.length < 6) {
                              return 'Use at least 6 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildInputField(
                          'Confirm password',
                          _confirmPasswordController,
                          isPassword: true,
                          validator: (value) =>
                              value != _passwordController.text
                              ? 'Passwords do not match'
                              : null,
                        ),
                        if (_error != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            _error!,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ],
                        if (_message != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            _message!,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.alata(
                              color: const Color(0xFF477A45),
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        Center(
                          child: SizedBox(
                            width: 271,
                            height: 58,
                            child: ElevatedButton(
                              onPressed:
                                  _isLoading ||
                                      _isLoadingDorms ||
                                      _dormOptions.isEmpty
                                  ? null
                                  : _signUp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF59762),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      'SIGN UP',
                                      style: GoogleFonts.alata(
                                        fontSize: 16,
                                        letterSpacing: 1,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Text(
                            'OR',
                            style: GoogleFonts.alata(
                              color: const Color(0xFF9D9B9B),
                              fontSize: 16,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: GoogleFonts.alata(
                                color: const Color(0xFF110C26),
                                fontSize: 15,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Text(
                                'Sign in',
                                style: GoogleFonts.alata(
                                  color: const Color(0xFFFF9500),
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 60),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required';
    }
    return null;
  }

  Widget _buildDateOfBirthField() {
    return FormField<DateTime>(
      validator: (value) =>
          value == null ? 'Date of birth is required' : null,
      builder: (field) => InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () async {
          final today = DateTime.now();
          final date = await showDatePicker(
            context: context,
            initialDate: _dateOfBirth ?? DateTime(2000, 1, 1),
            firstDate: DateTime(1900),
            lastDate: DateTime(today.year, today.month, today.day),
          );
          if (date == null) return;
          field.didChange(date);
          setState(() => _dateOfBirth = date);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: 'Date of birth',
            errorText: field.errorText,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _dateOfBirth == null
                      ? 'Choose your date of birth'
                      : MaterialLocalizations.of(
                          context,
                        ).formatMediumDate(_dateOfBirth!),
                  style: GoogleFonts.alata(
                    color: _dateOfBirth == null
                        ? const Color(0xFF747688)
                        : const Color(0xFF110C26),
                    fontSize: 14,
                  ),
                ),
              ),
              const Icon(
                Icons.calendar_today_outlined,
                color: Color(0xFF747688),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDormField() {
    if (_isLoadingDorms) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (_dormError != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _dormError!,
            style: const TextStyle(color: Color(0xFFB3261E)),
          ),
          TextButton(
            onPressed: _loadDormOptions,
            child: const Text('Retry loading dorms'),
          ),
        ],
      );
    }

    return DropdownButtonFormField<String>(
      initialValue: _selectedDorm,
      decoration: InputDecoration(
        labelText: 'Dorm',
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
        ),
      ),
      items: _dormOptions
          .map(
            (dorm) => DropdownMenuItem<String>(
              value: dorm,
              child: Text(dorm),
            ),
          )
          .toList(),
      onChanged: (dorm) => setState(() => _selectedDorm = dorm),
      validator: (value) => value == null ? 'Choose your dorm' : null,
    );
  }

  Widget _buildInputField(
    String hintText,
    TextEditingController controller, {
    bool isPassword = false,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: GoogleFonts.alata(
          color: const Color(0xFF747688),
          fontSize: 14,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE4DEDE)),
        ),
      ),
    );
  }
}
