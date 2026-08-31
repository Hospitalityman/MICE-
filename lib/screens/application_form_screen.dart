import 'package:flutter/material.dart';
import '../models/department.dart';
import '../models/club_application.dart';
import '../services/application_service.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_blob_background.dart';
import '../widgets/primary_cta_button.dart';
import 'application_success_screen.dart';

class ApplicationFormScreen extends StatefulWidget {
  final DepartmentId? preselectedDepartment;
  const ApplicationFormScreen({super.key, this.preselectedDepartment});

  @override
  State<ApplicationFormScreen> createState() => _ApplicationFormScreenState();
}

class _ApplicationFormScreenState extends State<ApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _studentIdController = TextEditingController();
  final _phoneController = TextEditingController();

  DepartmentId? _selectedDepartment;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _selectedDepartment = widget.preselectedDepartment;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _studentIdController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDepartment == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('희망 부서를 선택해주세요 🙏')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    final department = Department.byId(_selectedDepartment!);
    final application = ClubApplication(
      name: _nameController.text.trim(),
      studentId: _studentIdController.text.trim(),
      phone: _phoneController.text.trim(),
      department: department.name,
      submittedAt: DateTime.now(),
    );

    try {
      await ApplicationService.submit(application);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ApplicationSuccessScreen(
            application: application,
            department: department,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('제출 중 오류가 발생했어요: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBlobBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildAppBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeroBanner(),
                        const SizedBox(height: 26),
                        _buildLabel('이름', Icons.badge_rounded),
                        _buildTextField(
                          controller: _nameController,
                          hint: '실명을 입력해주세요',
                          validatorMsg: '이름을 입력해주세요',
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('학번', Icons.school_rounded),
                        _buildTextField(
                          controller: _studentIdController,
                          hint: '예: 30215',
                          keyboardType: TextInputType.number,
                          validatorMsg: '학번을 입력해주세요',
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('전화번호', Icons.smartphone_rounded),
                        _buildTextField(
                          controller: _phoneController,
                          hint: '예: 010-1234-5678',
                          keyboardType: TextInputType.phone,
                          validatorMsg: '전화번호를 입력해주세요',
                        ),
                        const SizedBox(height: 20),
                        _buildLabel('희망 부서', Icons.groups_rounded),
                        const SizedBox(height: 10),
                        _buildDepartmentSelector(),
                        const SizedBox(height: 36),
                        PrimaryCtaButton(
                          label: _isSubmitting ? '제출 중...' : '지원서 제출하기',
                          icon: _isSubmitting ? null : Icons.send_rounded,
                          onPressed: _isSubmitting ? () {} : _submit,
                        ),
                        const SizedBox(height: 14),
                        Center(
                          child: Text(
                            '제출된 정보는 동아리 모집 목적으로만 사용돼요',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.4),
                              fontSize: 11.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 20, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          ),
          const Text(
            '지원서 작성',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppColors.heroGradient,
      ),
      child: const Row(
        children: [
          Text('✍️', style: TextStyle(fontSize: 28)),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              '마지막 한 걸음!\n간단한 정보만 남겨주세요',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.pink, size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required String validatorMsg,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white, fontSize: 15),
        decoration: InputDecoration(hintText: hint),
        validator: (v) => (v == null || v.trim().isEmpty) ? validatorMsg : null,
      ),
    );
  }

  Widget _buildDepartmentSelector() {
    return Column(
      children: Department.all.map((d) {
        final isSelected = _selectedDepartment == d.id;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () => setState(() => _selectedDepartment = d.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: isSelected
                      ? d.color.withValues(alpha: 0.2)
                      : Colors.white.withValues(alpha: 0.05),
                  border: Border.all(
                    color: isSelected ? d.color : Colors.white.withValues(alpha: 0.12),
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Text(d.emoji, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            d.tagline,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.55),
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
                      color: isSelected ? d.color : Colors.white.withValues(alpha: 0.3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
