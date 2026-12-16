# generate_templates.py
from PIL import Image, ImageDraw, ImageFont
import os

# Create templates directory
os.makedirs('assets/templates', exist_ok=True)

# Complete list of all 50+ templates with their colors
templates = [
    # ============ PROFESSIONAL TEMPLATES (1-5) ============
    {"name": "executive_pro", "color1": "#1A237E", "color2": "#4FC3F7"},
    {"name": "corporate_elite", "color1": "#0D47A1", "color2": "#B3E5FC"},
    {"name": "business_classic", "color1": "#263238", "color2": "#78909C"},
    {"name": "minimal_pro", "color1": "#455A64", "color2": "#CFD8DC"},
    {"name": "elegant_executive", "color1": "#4A148C", "color2": "#E1BEE7"},
    
    # ============ MODERN TEMPLATES (6-10) ============
    {"name": "glass_ui", "color1": "#6C63FF", "color2": "#00D2FF"},
    {"name": "gradient_pro", "color1": "#FF6B6B", "color2": "#FFD93D"},
    {"name": "dark_mode", "color1": "#1A1A2E", "color2": "#4A4A6A"},
    {"name": "material_3", "color1": "#6200EA", "color2": "#03DAC6"},
    {"name": "luxury_gold", "color1": "#D4AF37", "color2": "#1C1C1C"},
    
    # ============ CREATIVE TEMPLATES (11-15) ============
    {"name": "creative_studio", "color1": "#FF6B6B", "color2": "#4ECDC4"},
    {"name": "designer_pro", "color1": "#6C5CE7", "color2": "#FDCB6E"},
    {"name": "neon_pulse", "color1": "#00FF41", "color2": "#FF00FF"},
    {"name": "ocean_theme", "color1": "#0077B6", "color2": "#90E0EF"},
    {"name": "creative_pink", "color1": "#FF1493", "color2": "#FF69B4"},
    
    # ============ CLASSIC TEMPLATES (16-20) ============
    {"name": "harvard_classic", "color1": "#A41034", "color2": "#D4A843"},
    {"name": "elegant_gray", "color1": "#9E9E9E", "color2": "#F5F5F5"},
    {"name": "minimal_white", "color1": "#F5F5F5", "color2": "#333333"},
    {"name": "black_white", "color1": "#000000", "color2": "#FFFFFF"},
    {"name": "simple_classic", "color1": "#546E7A", "color2": "#ECEFF1"},
    
    # ============ ATS FRIENDLY TEMPLATES (21-25) ============
    {"name": "ats_optimized", "color1": "#1976D2", "color2": "#BBDEFB"},
    {"name": "developer_ats", "color1": "#263238", "color2": "#00E676"},
    {"name": "data_scientist", "color1": "#0D47A1", "color2": "#4CAF50"},
    {"name": "ui_designer_ats", "color1": "#6C63FF", "color2": "#FF6584"},
    {"name": "student_ats", "color1": "#2196F3", "color2": "#E3F2FD"},
]

def create_template_image(template):
    """Create a professional resume template preview image"""
    
    # Create image (300x400 for template thumbnail)
    img = Image.new('RGB', (300, 400), color='white')
    draw = ImageDraw.Draw(img)
    
    # Parse colors (convert hex to RGB)
    color1 = tuple(int(template['color1'].lstrip('#')[i:i+2], 16) for i in (0, 2, 4))
    color2 = tuple(int(template['color2'].lstrip('#')[i:i+2], 16) for i in (0, 2, 4))
    
    # Draw gradient background
    for i in range(400):
        ratio = i / 400
        r = int(color1[0] + (color2[0] - color1[0]) * ratio)
        g = int(color1[1] + (color2[1] - color1[1]) * ratio)
        b = int(color1[2] + (color2[2] - color1[2]) * ratio)
        draw.line([(0, i), (300, i)], fill=(r, g, b))
    
    # Draw resume preview card
    draw.rounded_rectangle([20, 20, 280, 380], radius=8, fill=(255, 255, 255, 200))
    
    # Draw header section
    draw.rounded_rectangle([20, 20, 280, 80], radius=8, fill=(color1[0], color1[1], color1[2], 230))
    
    # Draw profile circle
    draw.ellipse([35, 30, 75, 70], fill=(255, 255, 255, 180))
    
    # Draw name text
    try:
        font = ImageFont.truetype("arial.ttf", 14)
    except:
        font = ImageFont.load_default()
    
    draw.text((90, 38), "JOHN DOE", fill=(255, 255, 255), font=font)
    draw.text((90, 58), "Professional Title", fill=(255, 255, 255, 200), font=font)
    
    # Draw content sections (simulating resume layout)
    sections = [
        (100, "EXPERIENCE", [(50, 100, 250, 120), (50, 125, 200, 140), (50, 145, 230, 160)]),
        (185, "EDUCATION", [(50, 185, 250, 205), (50, 210, 180, 225)]),
        (245, "SKILLS", [(50, 245, 120, 265), (140, 245, 210, 265), (50, 270, 180, 285)])
    ]
    
    for y, title, rects in sections:
        draw.text((50, y), title, fill=(color1[0], color1[1], color1[2], 200), font=font)
        for rect in rects:
            draw.rounded_rectangle(rect, radius=4, fill=(color1[0], color1[1], color1[2], 60))
    
    # Add template name at bottom
    name = template['name'].replace('_', ' ').upper()
    draw.text((150, 370), name, fill=(255, 255, 255), font=font, anchor="mm")
    
    # Add category badge (top right)
    categories = {
        'executive_pro': 'PROFESSIONAL',
        'corporate_elite': 'PROFESSIONAL',
        'business_classic': 'PROFESSIONAL',
        'minimal_pro': 'PROFESSIONAL',
        'elegant_executive': 'PROFESSIONAL',
        'glass_ui': 'MODERN',
        'gradient_pro': 'MODERN',
        'dark_mode': 'MODERN',
        'material_3': 'MODERN',
        'luxury_gold': 'MODERN',
        'creative_studio': 'CREATIVE',
        'designer_pro': 'CREATIVE',
        'neon_pulse': 'CREATIVE',
        'ocean_theme': 'CREATIVE',
        'creative_pink': 'CREATIVE',
        'harvard_classic': 'CLASSIC',
        'elegant_gray': 'CLASSIC',
        'minimal_white': 'CLASSIC',
        'black_white': 'CLASSIC',
        'simple_classic': 'CLASSIC',
        'ats_optimized': 'ATS FRIENDLY',
        'developer_ats': 'ATS FRIENDLY',
        'data_scientist': 'ATS FRIENDLY',
        'ui_designer_ats': 'ATS FRIENDLY',
        'student_ats': 'ATS FRIENDLY'
    }
    
    category = categories.get(template['name'], 'TEMPLATE')
    
    # Draw category badge
    draw.rounded_rectangle([190, 25, 270, 40], radius=4, fill=(0, 0, 0, 100))
    draw.text((230, 33), category, fill=(255, 255, 255), font=font, anchor="mm")
    
    # Save image
    filename = f"assets/templates/{template['name']}.png"
    img.save(filename, "PNG")
    print(f"✅ Created: {filename}")

# Generate all templates
print("🚀 Generating 25+ template images...")
for template in templates:
    create_template_image(template)
print("✅ All templates created successfully!")
print(f"📁 Location: assets/templates/")
print(f"📊 Total templates: {len(templates)}")