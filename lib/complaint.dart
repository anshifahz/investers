import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:investers/api/loginapi.dart'; // make sure baseurl is defined here

class Cmt extends StatefulWidget {
  const Cmt({super.key});

  @override
  State<Cmt> createState() => _CmtState();
}

class _CmtState extends State<Cmt> {
  final Dio dio = Dio();
  final ImagePicker picker = ImagePicker();

  final _formKey = GlobalKey<FormState>();
  final _complaintController = TextEditingController();
  final _titleController = TextEditingController();
  final _emailController = TextEditingController();

  String? _selectedCategory;
  String? _selectedPriority;
  File? _attachment;
  bool _isSubmitting = false;

  DateTime? _selectedDate;

  @override
  void dispose() {
    _complaintController.dispose();
    _titleController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// 📅 Pick complaint date
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  /// 📎 Pick attachment
  

  /// ❌ Remove attachment
  void _removeAttachment() {
    setState(() {
      _attachment = null;
    });
  }

  /// 📤 Submit complaint
  Future<void> cp() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      _showSnackBar("Please select a date");
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      FormData formData = FormData.fromMap({
        'title': _titleController.text,
   
        
        'email': _emailController.text,
        'description': _complaintController.text,
        'date': _selectedDate!.toIso8601String(),
      
      });

      final response = await dio.post(
        "$baseurl/complaint/$loginid",
        data: formData,
       
      );

      if (!mounted) return;

      if (response.statusCode == 200 || response.statusCode == 201) {
        _showSuccessDialog();
        _formKey.currentState!.reset();
        setState(() {
          _selectedCategory = null;
          _selectedPriority = null;
          _attachment = null;
          _selectedDate = null;
        });
      } else {
        _showSnackBar("Submission failed");
      }
    } catch (e) {
      _showSnackBar("Error: $e");
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('File a Complaint')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTitleField(),
              const SizedBox(height: 16),
              _buildDateField(),
              const SizedBox(height: 16),
              _buildEmailField(),
              const SizedBox(height: 16),
              _buildComplaintField(),
              const SizedBox(height: 20),
             
              const SizedBox(height: 30),
              _buildSubmitButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return Row(
      children: [
        Expanded(
          child: Text(
            _selectedDate == null
                ? "No date selected"
                : "Selected Date: ${_selectedDate!.toLocal().toString().split(' ')[0]}",
          ),
        ),
        ElevatedButton(
          onPressed: _pickDate,
          child: const Text("Pick Date"),
        ),
      ],
    );
  }

  Widget _buildAttachmentSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_attachment != null)
          Row(
           
          ),
       
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : cp,
        child: _isSubmitting
            ? const CircularProgressIndicator(color: Colors.white)
            : const Text("Submit Complaint"),
      ),
    );
  }



  Widget _buildTitleField() => TextFormField(
        controller: _titleController,
        decoration: const InputDecoration(labelText: 'Complaint Title'),
        validator: (v) =>
            v == null || v.length < 10 ? 'Minimum 10 characters' : null,
      );

  Widget _buildEmailField() => TextFormField(
        controller: _emailController,
        decoration: const InputDecoration(labelText: 'Email'),
        validator: (v) =>
            v != null && v.contains('@') ? null : 'Enter valid email',
      );

  Widget _buildComplaintField() => TextFormField(
        controller: _complaintController,
        maxLines: 5,
        decoration: const InputDecoration(labelText: 'Description'),
        validator: (v) =>
            v != null && v.length >= 20 ? null : 'Minimum 20characters',
      );

 

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Success"),
        content: const Text("Complaint submitted successfully"),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"))
        ],
      ),
    );
  }

  void _showSnackBar(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }
}
