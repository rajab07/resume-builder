// lib/app/services/pdf_service.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/profile_model.dart';
import '../models/education_model.dart';
import '../models/experience_model.dart';
import '../models/skill_model.dart';
import '../models/project_model.dart';
import '../models/certificate_model.dart';
import '../models/language_model.dart';
import '../services/template_factory.dart';

/// PDF Generation Service with Template Support
class PdfService {
  
  /// Generate a professional resume PDF with template styling
  Future<File> generateResume({
    required ProfileModel profile,
    required List<EducationModel> education,
    required List<ExperienceModel> experience,
    required List<SkillModel> skills,
    required List<ProjectModel> projects,
    required List<CertificateModel> certificates,
    required List<LanguageModel> languages,
    required String templateId,
    TemplateData? templateData,
  }) async {
    final pdf = pw.Document();

    // Add resume page with template styling
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(0),
        build: (context) => [
          _buildStyledResume(
            profile: profile,
            education: education,
            experience: experience,
            skills: skills,
            projects: projects,
            certificates: certificates,
            languages: languages,
            templateData: templateData,
          ),
        ],
      ),
    );

    // Save PDF to temporary directory
    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/resume_${DateTime.now().millisecondsSinceEpoch}.pdf'
    );
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  /// Build styled resume with template colors and fonts
  pw.Widget _buildStyledResume({
    required ProfileModel profile,
    required List<EducationModel> education,
    required List<ExperienceModel> experience,
    required List<SkillModel> skills,
    required List<ProjectModel> projects,
    required List<CertificateModel> certificates,
    required List<LanguageModel> languages,
    TemplateData? templateData,
  }) {
    // Use template colors or defaults
    final colors = templateData?.colors ?? TemplateColors(
    primary: const Color(0xFF1976D2),
    secondary: Colors.white,
    accent: const Color(0xFF4CAF50),
    background: Colors.white,
  );
    
    final fonts = templateData?.fonts ?? TemplateFonts(
      heading: 'Helvetica-Bold',
      body: 'Helvetica',
    );

    // Convert Flutter Color to PdfColor
    final primaryColor = PdfColor.fromInt(colors.primary.value);
    final secondaryColor = PdfColor.fromInt(colors.secondary.value);
    final accentColor = PdfColor.fromInt(colors.accent.value);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        // ============ HEADER WITH PROFILE IMAGE ============
        _buildHeaderWithImage(profile, primaryColor, secondaryColor, fonts),
        
        // ============ BODY CONTENT ============
        pw.Padding(
          padding: const pw.EdgeInsets.all(20),
          child: pw.Column(
            mainAxisSize: pw.MainAxisSize.min,
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // About Section
              if (profile.about.isNotEmpty) ...[
                _buildStyledSection(
                  'About Me',
                  [pw.Text(profile.about, style: pw.TextStyle(fontSize: 11, font: pw.Font.helvetica()))],
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Experience Section
              if (experience.isNotEmpty) ...[
                _buildStyledSection(
                  'Work Experience',
                  experience.map((exp) => _buildExperienceItem(exp, primaryColor)).toList(),
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Education Section
              if (education.isNotEmpty) ...[
                _buildStyledSection(
                  'Education',
                  education.map((edu) => _buildEducationItem(edu, primaryColor)).toList(),
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Skills Section
              if (skills.isNotEmpty) ...[
                _buildStyledSection(
                  'Skills',
                  [_buildSkillsWidget(skills, primaryColor)],
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Projects Section
              if (projects.isNotEmpty) ...[
                _buildStyledSection(
                  'Projects',
                  projects.map((proj) => _buildProjectItem(proj, primaryColor)).toList(),
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Certificates Section
              if (certificates.isNotEmpty) ...[
                _buildStyledSection(
                  'Certificates',
                  certificates.map((cert) => _buildCertificateItem(cert, primaryColor)).toList(),
                  primaryColor,
                  accentColor,
                ),
                pw.SizedBox(height: 12),
              ],
              
              // Languages Section
              if (languages.isNotEmpty) ...[
                _buildStyledSection(
                  'Languages',
                  [_buildLanguagesWidget(languages, primaryColor)],
                  primaryColor,
                  accentColor,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// Build Header with Profile Image
  pw.Widget _buildHeaderWithImage(
    ProfileModel profile,
    PdfColor primaryColor,
    PdfColor secondaryColor,
    TemplateFonts fonts,
  ) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(16),
      color: primaryColor,
      child: pw.Row(
        children: [
          // Profile Image
          _buildProfileImage(profile),
          pw.SizedBox(width: 16),
          // Name and Info
          pw.Expanded(
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  profile.name.isEmpty ? 'Your Name' : profile.name,
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                    color: secondaryColor,
                    font: pw.Font.helveticaBold(),
                  ),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  profile.profession.isEmpty ? 'Your Profession' : profile.profession,
                  style: pw.TextStyle(
                    fontSize: 14,
                    color: secondaryColor,
                    font: pw.Font.helvetica(),
                  ),
                ),
                pw.SizedBox(height: 6),
                pw.Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    if (profile.email.isNotEmpty)
                      _buildContactChip(profile.email, secondaryColor),
                    if (profile.phone.isNotEmpty)
                      _buildContactChip(profile.phone, secondaryColor),
                    if (profile.address.isNotEmpty)
                      _buildContactChip(profile.address, secondaryColor),
                    if (profile.linkedin.isNotEmpty)
                      _buildContactChip(profile.linkedin, secondaryColor),
                    if (profile.github.isNotEmpty)
                      _buildContactChip(profile.github, secondaryColor),
                    if (profile.website.isNotEmpty)
                      _buildContactChip(profile.website, secondaryColor),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build Profile Image for PDF
  pw.Widget _buildProfileImage(ProfileModel profile) {
    if (profile.profileImage.isNotEmpty) {
      try {
        final imageFile = File(profile.profileImage);
        if (imageFile.existsSync()) {
          final imageBytes = imageFile.readAsBytesSync();
          return pw.Container(
            width: 60,
            height: 60,
            decoration: pw.BoxDecoration(
              shape: pw.BoxShape.circle,
              border: pw.Border.all(
                color: PdfColors.white,
                width: 2,
              ),
            ),
            child: pw.ClipOval(
              child: pw.Image(
                pw.MemoryImage(imageBytes),
                width: 60,
                height: 60,
                fit: pw.BoxFit.cover,
              ),
            ),
          );
        }
      } catch (e) {
        print('Error loading image for PDF: $e');
      }
    }
    
    // Default avatar if no image
    return pw.Container(
      width: 60,
      height: 60,
      decoration: pw.BoxDecoration(
        color: PdfColors.grey300,
        shape: pw.BoxShape.circle,
        border: pw.Border.all(
          color: PdfColors.white,
          width: 2,
        ),
      ),
      child: pw.Center(
        child: pw.Text(
          profile.name.isNotEmpty ? profile.name[0].toUpperCase() : '?',
          style:  pw.TextStyle(
            fontSize: 28,
            color: PdfColors.grey700,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// Build Contact Chip - Clean text only
  pw.Widget _buildContactChip(String text, PdfColor color) {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: pw.BoxDecoration(
        color: PdfColors.white,
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 8,
          color: PdfColors.black,
          font: pw.Font.helvetica(),
        ),
      ),
    );
  }

  /// Build Experience Item - Clean text only
  pw.Widget _buildExperienceItem(ExperienceModel exp, PdfColor primaryColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              exp.role,
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 13,
                color: primaryColor,
                font: pw.Font.helveticaBold(),
              ),
            ),
            pw.Text(
              '${exp.startDate} - ${exp.isCurrent ? 'Present' : exp.endDate}',
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.grey700,
                font: pw.Font.helvetica(),
              ),
            ),
          ],
        ),
        pw.Text(
          '${exp.company} - ${exp.location}',
          style: pw.TextStyle(
            fontSize: 11,
            color: PdfColors.grey700,
            font: pw.Font.helvetica(),
          ),
        ),
        if (exp.description.isNotEmpty) ...[
          pw.SizedBox(height: 4),
          pw.Text(
            exp.description,
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey800,
              font: pw.Font.helvetica(),
            ),
          ),
        ],
        pw.SizedBox(height: 8),
      ],
    );
  }

  /// Build Education Item - Clean text only
  pw.Widget _buildEducationItem(EducationModel edu, PdfColor primaryColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              edu.degree,
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 13,
                color: primaryColor,
                font: pw.Font.helveticaBold(),
              ),
            ),
            pw.Text(
              '${edu.startDate} - ${edu.endDate}',
              style: pw.TextStyle(
                fontSize: 10,
                color: PdfColors.grey700,
                font: pw.Font.helvetica(),
              ),
            ),
          ],
        ),
        pw.Text(
          edu.university,
          style: pw.TextStyle(
            fontSize: 11,
            color: PdfColors.grey700,
            font: pw.Font.helvetica(),
          ),
        ),
        if (edu.cgpa.isNotEmpty)
          pw.Text(
            'CGPA: ${edu.cgpa}',
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey600,
              font: pw.Font.helvetica(),
            ),
          ),
        pw.SizedBox(height: 8),
      ],
    );
  }

  /// Build Skills Widget - Clean text only, no icons
  pw.Widget _buildSkillsWidget(List<SkillModel> skills, PdfColor primaryColor) {
    return pw.Wrap(
      spacing: 6,
      runSpacing: 6,
      children: skills.map((skill) {
        return pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: pw.BoxDecoration(
            color: PdfColors.grey200,
            borderRadius: pw.BorderRadius.circular(6),
            border: pw.Border.all(
              color: primaryColor,
              width: 1,
            ),
          ),
          child: pw.Row(
            mainAxisSize: pw.MainAxisSize.min,
            children: [
              pw.Text(
                skill.name,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: primaryColor,
                  font: pw.Font.helveticaBold(),
                ),
              ),
              pw.SizedBox(width: 6),
              // Skill level indicator using dots - grey and blue
           
            ],
          ),
        );
      }).toList(),
    );
  }

  /// Build Project Item - Clean text only
  pw.Widget _buildProjectItem(ProjectModel project, PdfColor primaryColor) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          children: [
            pw.Text(
              project.title,
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                fontSize: 12,
                color: primaryColor,
                font: pw.Font.helveticaBold(),
              ),
            ),
            pw.SizedBox(width: 8),
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: pw.BoxDecoration(
                color: PdfColors.grey200,
                borderRadius: pw.BorderRadius.circular(4),
              ),
              child: pw.Text(
                project.technology,
                style: pw.TextStyle(
                  fontSize: 8,
                  color: primaryColor,
                  font: pw.Font.helvetica(),
                ),
              ),
            ),
          ],
        ),
        if (project.description.isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text(
            project.description,
            style: pw.TextStyle(
              fontSize: 10,
              color: PdfColors.grey700,
              font: pw.Font.helvetica(),
            ),
          ),
        ],
        pw.SizedBox(height: 6),
      ],
    );
  }

  /// Build Certificate Item - Clean text only
  pw.Widget _buildCertificateItem(CertificateModel cert, PdfColor primaryColor) {
    return pw.Row(
      children: [
        pw.Text(
          cert.name,
          style: pw.TextStyle(
            fontSize: 11,
            color: PdfColors.grey800,
            font: pw.Font.helvetica(),
          ),
        ),
        pw.SizedBox(width: 6),
        pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: pw.BoxDecoration(
            color: PdfColors.grey200,
            borderRadius: pw.BorderRadius.circular(4),
          ),
          child: pw.Text(
            cert.organization,
            style: pw.TextStyle(
              fontSize: 9,
              color: primaryColor,
              font: pw.Font.helvetica(),
            ),
          ),
        ),
        pw.Spacer(),
        pw.Text(
          cert.date,
          style: pw.TextStyle(
            fontSize: 9,
            color: PdfColors.grey500,
            font: pw.Font.helvetica(),
          ),
        ),
      ],
    );
  }

  /// Build Languages Widget - Blue and Grey only, NO YELLOW
  pw.Widget _buildLanguagesWidget(List<LanguageModel> languages, PdfColor primaryColor) {
    return pw.Wrap(
      spacing: 8,
      runSpacing: 6,
      children: languages.map((lang) {
        // Only use blue and grey - no other colors
        final isNative = lang.proficiency.toLowerCase() == 'native';
        final isFluent = lang.proficiency.toLowerCase() == 'fluent';
        final isIntermediate = lang.proficiency.toLowerCase() == 'intermediate';
        
        PdfColor textColor;
        if (isNative) {
          textColor = primaryColor; // Blue for native
        } else if (isFluent) {
          textColor = PdfColor.fromInt(0xFF42A5F5); // Light blue for fluent
        } else if (isIntermediate) {
          textColor = PdfColors.grey700; // Grey for intermediate
        } else {
          textColor = PdfColors.grey500; // Light grey for beginner
        }
        
        return pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: pw.BoxDecoration(
            color: PdfColors.grey200,
            borderRadius: pw.BorderRadius.circular(6),
            border: pw.Border.all(
              color: textColor,
              width: 1,
            ),
          ),
          child: pw.Row(
            mainAxisSize: pw.MainAxisSize.min,
            children: [
              pw.Text(
                lang.name,
                style: pw.TextStyle(
                  fontSize: 10,
                  color: textColor,
                  font: pw.Font.helveticaBold(),
                ),
              ),
              pw.SizedBox(width: 4),
              pw.Text(
                '(${lang.proficiency})',
                style: pw.TextStyle(
                  fontSize: 9,
                  color: PdfColors.grey600,
                  font: pw.Font.helvetica(),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  /// Build Styled Section - Clean no icons
  pw.Widget _buildStyledSection(
    String title,
    List<pw.Widget> children,
    PdfColor primaryColor,
    PdfColor accentColor,
  ) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Container(
          padding: const pw.EdgeInsets.only(bottom: 4),
          decoration: pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(
                color: primaryColor,
                width: 2,
              ),
            ),
          ),
          child: pw.Text(
            title,
            style: pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
              color: primaryColor,
              font: pw.Font.helveticaBold(),
            ),
          ),
        ),
        pw.SizedBox(height: 8),
        ...children,
      ],
    );
  }

  /// Share PDF file
  Future<void> sharePdf(File file) async {
    if (await file.exists()) {
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Check out my professional resume!',
      );
    }
  }

  /// Print PDF
  Future<void> printPdf(File file) async {
    if (await file.exists()) {
      await Printing.sharePdf(
        bytes: await file.readAsBytes(),
        filename: 'resume.pdf',
      );
    }
  }

  /// Download PDF to device
  Future<void> downloadPdf(File file) async {
    try {
      final downloads = await getDownloadsDirectory();
      if (downloads != null) {
        final newFile = await file.copy(
          '${downloads.path}/resume_${DateTime.now().millisecondsSinceEpoch}.pdf',
        );
        print('PDF saved to: ${newFile.path}');
      }
    } catch (e) {
      print('Error downloading PDF: $e');
    }
  }
}