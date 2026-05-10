import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _skillInputController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreedToTerms = false;

  final List<String> _skills = ['UI Design', 'Software Developer', 'QA Tester'];

  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  static const _teal = Color(0xFF2DC9A0);
  static const _labelGrey = Color(0xFF6B7280);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _skillInputController.dispose();
    super.dispose();
  }

  void _addSkill(String skill) {
    final s = skill.trim();
    if (s.isNotEmpty && !_skills.contains(s)) {
      setState(() => _skills.add(s));
    }
    _skillInputController.clear();
  }

  void _removeSkill(String skill) {
    setState(() => _skills.remove(skill));
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to the Terms & Privacy Policy.'),
          backgroundColor: Color(0xFFEF4444),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    // TODO: Replace with your actual registration logic (e.g. FirebaseAuth)
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 700;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: isWide
          ? null
          : AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Color(0xFF111827), size: 18),
                onPressed: () => Navigator.pop(context),
              ),
            ),
      body: SafeArea(
        child: isWide
            ? _WideLayout(
                fadeAnim: _fadeAnim,
                slideAnim: _slideAnim,
                child: _FormContent(
                  formKey: _formKey,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  emailController: _emailController,
                  usernameController: _usernameController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                  skillInputController: _skillInputController,
                  skills: _skills,
                  obscurePassword: _obscurePassword,
                  obscureConfirm: _obscureConfirm,
                  agreedToTerms: _agreedToTerms,
                  isLoading: _isLoading,
                  onTogglePassword: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  onToggleConfirm: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  onToggleTerms: () =>
                      setState(() => _agreedToTerms = !_agreedToTerms),
                  onAddSkill: _addSkill,
                  onRemoveSkill: _removeSkill,
                  onRegister: _handleRegister,
                  onBack: () => Navigator.pop(context),
                ),
              )
            : _NarrowLayout(
                fadeAnim: _fadeAnim,
                slideAnim: _slideAnim,
                child: _FormContent(
                  formKey: _formKey,
                  firstNameController: _firstNameController,
                  lastNameController: _lastNameController,
                  emailController: _emailController,
                  usernameController: _usernameController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                  skillInputController: _skillInputController,
                  skills: _skills,
                  obscurePassword: _obscurePassword,
                  obscureConfirm: _obscureConfirm,
                  agreedToTerms: _agreedToTerms,
                  isLoading: _isLoading,
                  onTogglePassword: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                  onToggleConfirm: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  onToggleTerms: () =>
                      setState(() => _agreedToTerms = !_agreedToTerms),
                  onAddSkill: _addSkill,
                  onRemoveSkill: _removeSkill,
                  onRegister: _handleRegister,
                  onBack: () => Navigator.pop(context),
                ),
              ),
      ),
    );
  }
}

// ── Wide layout ───────────────────────────────────────────────────────────────

class _WideLayout extends StatelessWidget {
  const _WideLayout({
    required this.child,
    required this.fadeAnim,
    required this.slideAnim,
  });

  final Widget child;
  final Animation<double> fadeAnim;
  final Animation<Offset> slideAnim;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Container(
            color: const Color(0xFF2DC9A0),
            padding: const EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _TaskTogetherLogo(size: 20, light: true),
                const SizedBox(height: 40),
                const Text(
                  'Join our\ncommunity\nof doers.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Connect with experts, share your\nskills, and get tasks done faster\nthan ever before.',
                  style: TextStyle(
                    color: Color(0xCCFFFFFF),
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                _StatBadge(
                    icon: Icons.group_outlined,
                    label: '100+ Active Collaborators'),
                const SizedBox(height: 12),
                _StatBadge(
                    icon: Icons.verified_outlined,
                    label: 'Verified Professionals'),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: FadeTransition(
            opacity: fadeAnim,
            child: SlideTransition(
              position: slideAnim,
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(40),
                  child: child,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ── Narrow layout ─────────────────────────────────────────────────────────────

class _NarrowLayout extends StatelessWidget {
  const _NarrowLayout({
    required this.child,
    required this.fadeAnim,
    required this.slideAnim,
  });

  final Widget child;
  final Animation<double> fadeAnim;
  final Animation<Offset> slideAnim;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnim,
      child: SlideTransition(
        position: slideAnim,
        child: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.all(24),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ── Stat badge ────────────────────────────────────────────────────────────────

class _StatBadge extends StatelessWidget {
  const _StatBadge({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        const SizedBox(width: 10),
        Text(label,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w500)),
      ],
    );
  }
}

// ── Form content ──────────────────────────────────────────────────────────────

class _FormContent extends StatelessWidget {
  const _FormContent({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.usernameController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.skillInputController,
    required this.skills,
    required this.obscurePassword,
    required this.obscureConfirm,
    required this.agreedToTerms,
    required this.isLoading,
    required this.onTogglePassword,
    required this.onToggleConfirm,
    required this.onToggleTerms,
    required this.onAddSkill,
    required this.onRemoveSkill,
    required this.onRegister,
    required this.onBack,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final TextEditingController skillInputController;
  final List<String> skills;
  final bool obscurePassword;
  final bool obscureConfirm;
  final bool agreedToTerms;
  final bool isLoading;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirm;
  final VoidCallback onToggleTerms;
  final Function(String) onAddSkill;
  final Function(String) onRemoveSkill;
  final VoidCallback onRegister;
  final VoidCallback onBack;

  static const _teal = Color(0xFF2DC9A0);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Profile photo
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:
                      Border.all(color: const Color(0xFFE5E7EB), width: 2),
                  color: const Color(0xFFF3F4F6),
                ),
                child: const Icon(Icons.person_outline_rounded,
                    color: Color(0xFF9CA3AF), size: 40),
              ),
              Positioned(
                bottom: 2,
                right: 2,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: _teal),
                  child: const Icon(Icons.edit, color: Colors.white, size: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Profile Photo',
              style: TextStyle(color: Color(0xFF6B7280), fontSize: 12)),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('First Name'),
                    const SizedBox(height: 6),
                    _TTField(
                      controller: firstNameController,
                      hint: 'Juan',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Last Name'),
                    const SizedBox(height: 6),
                    _TTField(
                      controller: lastNameController,
                      hint: 'dela Cruz',
                      validator: (v) =>
                          (v == null || v.trim().isEmpty) ? 'Required' : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Email
          const Align(
              alignment: Alignment.centerLeft,
              child: _FieldLabel('Email Address')),
          const SizedBox(height: 6),
          _TTField(
            controller: emailController,
            hint: 'you@example.com',
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Email is required';
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(v.trim())) {
                return 'Enter a valid email';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Username
          const Align(
              alignment: Alignment.centerLeft,
              child: _FieldLabel('Username')),
          const SizedBox(height: 6),
          _TTField(
            controller: usernameController,
            hint: '@username',
            prefixIcon: Icons.alternate_email_rounded,
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'Username is required'
                : null,
          ),
          const SizedBox(height: 16),

          // Skills
          const Align(
              alignment: Alignment.centerLeft, child: _FieldLabel('Skills')),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ...skills.map((s) => _SkillChip(
                      label: s,
                      onRemove: () => onRemoveSkill(s),
                    )),
                _AddSkillChip(
                  controller: skillInputController,
                  onAdd: onAddSkill,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Password + Confirm
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Password'),
                    const SizedBox(height: 6),
                    _TTField(
                      controller: passwordController,
                      hint: '••••••••',
                      prefixIcon: Icons.lock_outline_rounded,
                      obscureText: obscurePassword,
                      suffixIcon: GestureDetector(
                        onTap: onTogglePassword,
                        child: Icon(
                          obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: const Color(0xFF9CA3AF),
                          size: 18,
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Required';
                        if (v.length < 6) return 'Min 6 chars';
                        return null;
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _FieldLabel('Confirm Password'),
                    const SizedBox(height: 6),
                    _TTField(
                      controller: confirmPasswordController,
                      hint: '••••••••',
                      prefixIcon: Icons.lock_outline_rounded,
                      obscureText: obscureConfirm,
                      suffixIcon: GestureDetector(
                        onTap: onToggleConfirm,
                        child: Icon(
                          obscureConfirm
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: const Color(0xFF9CA3AF),
                          size: 18,
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Required';
                        if (v != passwordController.text) {
                          return 'Does not match';
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Terms checkbox
          GestureDetector(
            onTap: onToggleTerms,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: agreedToTerms ? _teal : Colors.transparent,
                    border: Border.all(
                      color: agreedToTerms ? _teal : const Color(0xFFD1D5DB),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: agreedToTerms
                      ? const Icon(Icons.check_rounded,
                          color: Colors.white, size: 12)
                      : null,
                ),
                const SizedBox(width: 10),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                        color: Color(0xFF6B7280), fontSize: 12, height: 1.5),
                    children: [
                      TextSpan(text: 'I agree to the '),
                      TextSpan(
                        text: 'Terms of Service',
                        style: TextStyle(
                            color: Color(0xFF2DC9A0),
                            fontWeight: FontWeight.w500),
                      ),
                      TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: TextStyle(
                            color: Color(0xFF2DC9A0),
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Create Account button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: isLoading ? null : onRegister,
              style: ElevatedButton.styleFrom(
                backgroundColor: _teal,
                disabledBackgroundColor: _teal.withOpacity(0.6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Text(
                      'Create My Account',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
                    ),
            ),
          ),
          const SizedBox(height: 20),

          // Sign in link
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Already have an account? ',
                  style:
                      TextStyle(color: Color(0xFF6B7280), fontSize: 13)),
              GestureDetector(
                onTap: onBack,
                child: const Text('Log in',
                    style: TextStyle(
                        color: Color(0xFF2DC9A0),
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Skill chip 

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label, required this.onRemove});
  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE6FAF5),
        borderRadius: BorderRadius.circular(20),
        border:
            Border.all(color: const Color(0xFF2DC9A0).withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: const TextStyle(
                  color: Color(0xFF0D9E7D),
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(Icons.close,
                size: 12, color: Color(0xFF0D9E7D)),
          ),
        ],
      ),
    );
  }
}

//Add skill chip 

class _AddSkillChip extends StatelessWidget {
  const _AddSkillChip({required this.controller, required this.onAdd});
  final TextEditingController controller;
  final Function(String) onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFD1D5DB)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.add, size: 12, color: Color(0xFF6B7280)),
          const SizedBox(width: 4),
          IntrinsicWidth(
            child: TextField(
              controller: controller,
              style:
                  const TextStyle(color: Color(0xFF374151), fontSize: 12),
              decoration: const InputDecoration(
                hintText: 'Add Skills',
                hintStyle:
                    TextStyle(color: Color(0xFF9CA3AF), fontSize: 12),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              onSubmitted: onAdd,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTogetherLogo extends StatelessWidget {
  const _TaskTogetherLogo({required this.size, this.light = false});
  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Task Together',
      style: TextStyle(
        fontFamily: 'serif',
        fontSize: size,
        fontWeight: FontWeight.w900,
        color: light ? Colors.white : const Color(0xFF2DC9A0),
        letterSpacing: -0.5,
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: Color(0xFF374151),
            fontSize: 13,
            fontWeight: FontWeight.w500));
  }
}

class _TTField extends StatelessWidget {
  const _TTField({
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(color: Color(0xFF111827), fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: const Color(0xFF9CA3AF), size: 18)
            : null,
        suffixIcon: suffixIcon != null
            ? Padding(
                padding: const EdgeInsets.only(right: 12), child: suffixIcon)
            : null,
        suffixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB))),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: Color(0xFF2DC9A0), width: 1.5)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFEF4444))),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide:
                const BorderSide(color: Color(0xFFEF4444), width: 1.5)),
        errorStyle:
            const TextStyle(color: Color(0xFFEF4444), fontSize: 11),
      ),
    );
  }
}