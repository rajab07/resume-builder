// lib/app/services/template_factory.dart
import 'package:flutter/material.dart';
import '../models/template_model.dart';

/// Template Factory for generating and managing template designs
class TemplateFactory {
  
  /// Generate template preview data based on template ID
  static TemplateData getTemplateData(TemplateModel template) {
    switch (template.id) {
      // ============ PROFESSIONAL TEMPLATES (1-5) ============
      case 'template_1':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF1A237E),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Certifications',
          ],
        );
      
      case 'template_2':
        return TemplateData(
          layout: TemplateLayout.split,
          colors: TemplateColors(
            primary: const Color(0xFF0D47A1),
            secondary: Colors.white,
            accent: const Color(0xFFFFA726),
            background: Colors.grey[50]!,
          ),
          fonts: TemplateFonts(
            heading: 'Montserrat',
            body: 'Lato',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Projects',
          ],
        );
      
      case 'template_3':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF263238),
            secondary: Colors.white,
            accent: const Color(0xFF78909C),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_4':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF455A64),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_5':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF4A148C),
            secondary: Colors.white,
            accent: const Color(0xFFFF6B6B),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Awards',
          ],
        );

      // ============ MODERN TEMPLATES (6-10) ============
      case 'template_6':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF6C63FF),
            secondary: Colors.white,
            accent: const Color(0xFF00D2FF),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
            'Portfolio',
          ],
        );
      
      case 'template_7':
        return TemplateData(
          layout: TemplateLayout.gradient,
          colors: TemplateColors(
            primary: const Color(0xFFFF6B6B),
            secondary: Colors.white,
            accent: const Color(0xFFFFD93D),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Poppins',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_8':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF1A1A2E),
            secondary: const Color(0xFFE0E0E0),
            accent: const Color(0xFF00D2FF),
            background: const Color(0xFF1A1A2E),
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_9':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF6200EA),
            secondary: Colors.white,
            accent: const Color(0xFF03DAC6),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_10':
        return TemplateData(
          layout: TemplateLayout.luxury,
          colors: TemplateColors(
            primary: const Color(0xFFD4AF37),
            secondary: const Color(0xFF1C1C1C),
            accent: const Color(0xFF8B4513),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Lato',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Achievements',
          ],
        );

      // ============ CREATIVE TEMPLATES (11-15) ============
      case 'template_11':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFFFF6B6B),
            secondary: const Color(0xFF4ECDC4),
            accent: const Color(0xFFFFE66D),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
            'Awards',
          ],
        );
      
      case 'template_12':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF6C5CE7),
            secondary: Colors.white,
            accent: const Color(0xFFFDCB6E),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_13':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF00FF41),
            secondary: Colors.white,
            accent: const Color(0xFFFF00FF),
            background: const Color(0xFF1A1A2E),
          ),
          fonts: TemplateFonts(
            heading: 'Orbitron',
            body: 'Rajdhani',
          ),
          sections: const [
            'Header',
            'Skills',
            'Experience',
            'Projects',
            'Education',
          ],
        );
      
      case 'template_14':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF0077B6),
            secondary: Colors.white,
            accent: const Color(0xFF90E0EF),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Nunito',
            body: 'Nunito',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_15':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFFFF1493),
            secondary: Colors.white,
            accent: const Color(0xFFFF69B4),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Pacifico',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );

      // ============ CLASSIC TEMPLATES (16-20) ============
      case 'template_16':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFFA41034),
            secondary: const Color(0xFFD4A843),
            accent: const Color(0xFF8D6E63),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Times New Roman',
            body: 'Georgia',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'References',
          ],
        );
      
      case 'template_17':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFF9E9E9E),
            secondary: Colors.white,
            accent: const Color(0xFF616161),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_18':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFFF5F5F5),
            secondary: const Color(0xFF333333),
            accent: const Color(0xFFBDBDBD),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Helvetica',
            body: 'Helvetica',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_19':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFF000000),
            secondary: Colors.white,
            accent: const Color(0xFF757575),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Arial',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_20':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFF546E7A),
            secondary: Colors.white,
            accent: const Color(0xFF90A4AE),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'References',
          ],
        );

      // ============ ATS FRIENDLY TEMPLATES (21-25) ============
      case 'template_21':
        return TemplateData(
          layout: TemplateLayout.ats,
          colors: TemplateColors(
            primary: const Color(0xFF1976D2),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Calibri',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Certifications',
          ],
        );
      
      case 'template_22':
        return TemplateData(
          layout: TemplateLayout.ats,
          colors: TemplateColors(
            primary: const Color(0xFF263238),
            secondary: Colors.white,
            accent: const Color(0xFF00E676),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Calibri',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Projects',
          ],
        );
      
      case 'template_23':
        return TemplateData(
          layout: TemplateLayout.ats,
          colors: TemplateColors(
            primary: const Color(0xFF0D47A1),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Calibri',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Certifications',
          ],
        );
      
      case 'template_24':
        return TemplateData(
          layout: TemplateLayout.ats,
          colors: TemplateColors(
            primary: const Color(0xFF6C63FF),
            secondary: Colors.white,
            accent: const Color(0xFFFF6584),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Calibri',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Portfolio',
          ],
        );
      
      case 'template_25':
        return TemplateData(
          layout: TemplateLayout.ats,
          colors: TemplateColors(
            primary: const Color(0xFF2196F3),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Arial',
            body: 'Calibri',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
            'Certifications',
          ],
        );

      // ============ ADDITIONAL TEMPLATES (26-50) ============
      case 'template_26':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF2E7D32),
            secondary: Colors.white,
            accent: const Color(0xFF66BB6A),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_27':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFFE65100),
            secondary: Colors.white,
            accent: const Color(0xFFFF9800),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Montserrat',
            body: 'Lato',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Projects',
          ],
        );
      
      case 'template_28':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF00695C),
            secondary: Colors.white,
            accent: const Color(0xFF00897B),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_29':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF4E342E),
            secondary: Colors.white,
            accent: const Color(0xFF8D6E63),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_30':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF0D47A1),
            secondary: Colors.white,
            accent: const Color(0xFF42A5F5),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );

      // Templates 31-40
      case 'template_31':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF4A148C),
            secondary: Colors.white,
            accent: const Color(0xFF7B1FA2),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_32':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF1B5E20),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Certifications',
          ],
        );
      
      case 'template_33':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFFBF360C),
            secondary: Colors.white,
            accent: const Color(0xFFFF6E40),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Times New Roman',
            body: 'Georgia',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'References',
          ],
        );
      
      case 'template_34':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFFF57F17),
            secondary: Colors.white,
            accent: const Color(0xFFFFB300),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_35':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF1565C0),
            secondary: Colors.white,
            accent: const Color(0xFF42A5F5),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );

      // Templates 36-40
      case 'template_36':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF5D4037),
            secondary: Colors.white,
            accent: const Color(0xFF8D6E63),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_37':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF00838F),
            secondary: Colors.white,
            accent: const Color(0xFF00BCD4),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_38':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF311B92),
            secondary: Colors.white,
            accent: const Color(0xFF7C4DFF),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_39':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFF1A237E),
            secondary: Colors.white,
            accent: const Color(0xFF3F51B5),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Times New Roman',
            body: 'Georgia',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'References',
          ],
        );
      
      case 'template_40':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF880E4F),
            secondary: Colors.white,
            accent: const Color(0xFFFF4081),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );

      // Templates 41-50
      case 'template_41':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF1B5E20),
            secondary: Colors.white,
            accent: const Color(0xFF66BB6A),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_42':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF3E2723),
            secondary: Colors.white,
            accent: const Color(0xFF795548),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_43':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF0D47A1),
            secondary: Colors.white,
            accent: const Color(0xFF64B5F6),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_44':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF4A148C),
            secondary: Colors.white,
            accent: const Color(0xFFAB47BC),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_45':
        return TemplateData(
          layout: TemplateLayout.classic,
          colors: TemplateColors(
            primary: const Color(0xFF1A237E),
            secondary: Colors.white,
            accent: const Color(0xFF5C6BC0),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Times New Roman',
            body: 'Georgia',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'References',
          ],
        );
      
      case 'template_46':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFFE65100),
            secondary: Colors.white,
            accent: const Color(0xFFFF9800),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Raleway',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_47':
        return TemplateData(
          layout: TemplateLayout.clean,
          colors: TemplateColors(
            primary: const Color(0xFF00695C),
            secondary: Colors.white,
            accent: const Color(0xFF26A69A),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Inter',
            body: 'Inter',
          ),
          sections: const [
            'Header',
            'About',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_48':
        return TemplateData(
          layout: TemplateLayout.traditional,
          colors: TemplateColors(
            primary: const Color(0xFF4E342E),
            secondary: Colors.white,
            accent: const Color(0xFFA1887F),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Georgia',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_49':
        return TemplateData(
          layout: TemplateLayout.creative,
          colors: TemplateColors(
            primary: const Color(0xFF1A237E),
            secondary: Colors.white,
            accent: const Color(0xFF7986CB),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Poppins',
            body: 'Open Sans',
          ),
          sections: const [
            'Header',
            'Portfolio',
            'Experience',
            'Education',
            'Skills',
          ],
        );
      
      case 'template_50':
        return TemplateData(
          layout: TemplateLayout.luxury,
          colors: TemplateColors(
            primary: const Color(0xFFD4AF37),
            secondary: const Color(0xFF1C1C1C),
            accent: const Color(0xFFB8860B),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Playfair Display',
            body: 'Lato',
          ),
          sections: const [
            'Header',
            'Experience',
            'Education',
            'Skills',
            'Achievements',
          ],
        );
      
      default:
        return TemplateData(
          layout: TemplateLayout.standard,
          colors: TemplateColors(
            primary: const Color(0xFF1976D2),
            secondary: Colors.white,
            accent: const Color(0xFF4CAF50),
            background: Colors.white,
          ),
          fonts: TemplateFonts(
            heading: 'Roboto',
            body: 'Roboto',
          ),
          sections: const [
            'Header',
            'Summary',
            'Experience',
            'Education',
            'Skills',
          ],
        );
    }
  }

  /// Get template preview widget
  static Widget getTemplatePreview(TemplateModel template) {
    final data = getTemplateData(template);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: data.colors.background,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with template primary color
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: data.colors.primary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JOHN DOE',
                  style: TextStyle(
                    color: data.colors.secondary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    fontFamily: data.fonts.heading,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Professional Title',
                  style: TextStyle(
                    color: data.colors.secondary.withOpacity(0.85),
                    fontSize: 12,
                    fontFamily: data.fonts.body,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          // Content preview with accent color
          ...data.sections.take(4).map((section) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  section,
                  style: TextStyle(
                    color: data.colors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    fontFamily: data.fonts.heading,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Container(
                  height: 2,
                  width: 30,
                  color: data.colors.accent,
                ),
                const SizedBox(height: 4),
                Text(
                  'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 9,
                    fontFamily: data.fonts.body,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          )),
          
          // Skill tags preview
          if (data.sections.contains('Skills'))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Wrap(
                spacing: 4,
                runSpacing: 4,
                children: ['Flutter', 'Dart', 'Firebase'].map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: data.colors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: data.colors.primary.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      skill,
                      style: TextStyle(
                        fontSize: 7,
                        color: data.colors.primary,
                        fontFamily: data.fonts.body,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}

/// Template Data Model
class TemplateData {
  final TemplateLayout layout;
  final TemplateColors colors;
  final TemplateFonts fonts;
  final List<String> sections;

  TemplateData({
    required this.layout,
    required this.colors,
    required this.fonts,
    required this.sections,
  });
}

/// Template Layout Enum
enum TemplateLayout {
  traditional,
  split,
  clean,
  gradient,
  creative,
  classic,
  ats,
  standard,
  luxury,
}

/// Template Colors
class TemplateColors {
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;

  TemplateColors({
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
  });
}

/// Template Fonts
class TemplateFonts {
  final String heading;
  final String body;

  TemplateFonts({
    required this.heading,
    required this.body,
  });
}