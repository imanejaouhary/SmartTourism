# Smart Tourism Guide — Agadir 🧭

A modern, academically-designed XML-based tourism web application built for the **XML Module** university project. This application demonstrates how XML, XSLT, and JavaScript can work together to create a professional, interactive tourism guide without a database backend.

---

## 📋 Project Overview

### **The Problem**
Tourists often struggle to plan their trips mentally:
- Difficulty choosing places to visit
- Uncertainty about restaurant quality and pricing
- Limited information about activities and experiences
- Information scattered across multiple websites

### **The Solution**
A **Smart Tourism Guide for Agadir** that provides:
- ✅ Clear, structured information about attractions
- ✅ Transparent pricing in Moroccan Dirham (MAD)
- ✅ Professional ratings and local tips
- ✅ Organized by category (Places, Restaurants, Activities)
- ✅ Filter and search functionality
- ✅ Modern, clean interface

---

## 🏗️ Technical Architecture

### **Technology Stack**
- **XML** — Data source (no database needed)
- **XSLT** — Transforms XML into interactive HTML
- **HTML5** — Semantic structure
- **CSS3** — Modern design with Flexbox/Grid
- **JavaScript (ES5)** — Browser interactivity only

### **Why This Approach is Academically Valid**
1. ✅ **No complex backend** — All data in XML, transformation in browser
2. ✅ **Separation of concerns** — Data (XML) → Transform (XSLT) → Display (HTML/CSS)
3. ✅ **Demonstrates XML/XSLT mastery** — Shows understanding of W3C standards
4. ✅ **Scalable structure** — Easy to add more data to XML
5. ✅ **Pure frontend** — Works without PHP, Java, or databases

---

## 📁 Project Structure

```
tourism_app/
├── index.html              # Entry point (loads XML + XSLT)
├── tourism_data.xml        # Data source (places, restaurants, activities)
├── tourism.xsl             # XSLT stylesheet (XML → HTML transformation)
├── tourism_app.js          # Interactivity (filters, tabs, animations)
├── style.css               # (Optional) Additional styles if needed
└── README.md               # This file
```

### **File Descriptions**

#### **index.html**
- Main entry point
- Contains all CSS styling (embedded)
- Loads XML and XSLT via JavaScript
- Applies XSLT transformation on page load
- Initializes interactivity

#### **tourism_data.xml**
- **Single source of truth** for all tourism content
- Three main elements:
  - `<places>` — Attractions, beaches, landmarks
  - `<restaurants>` — Restaurants and cafés
  - `<activities>` — Tours, sports, experiences
- Each item has: name, description, price, rating, image URL, local tips, tags
- **Note:** Each element must have `<name>`, not `<n>`

#### **tourism.xsl**
- Transforms XML into complete HTML
- Renders card grid with:
  - Images
  - Titles and descriptions
  - Ratings (star visualization)
  - Pricing badges
  - Local tips
  - Categorization tags

#### **tourism_app.js**
- **Interactivity only** — no data storage
- Functions:
  - `showSection(name, btn)` — Tab switching
  - `filterCards(section, value, btn)` — Filter by category/price
  - Staggered card entrance animations
  - Keyboard shortcuts (Press 1, 2, or 3 for tabs)

---

## 🚀 How to Run

### **Option 1: Local HTTP Server (Recommended)**

Since XSLT processing requires HTTP and CORS, use a local server:

**Python 3:**
```bash
cd tourism_app/
python -m http.server 8000
```

**Node.js (http-server):**
```bash
npx http-server -p 8000
```

**Opening your browser:**
```
http://localhost:8000
```

### **Option 2: VS Code Live Server Extension**

1. Install "Live Server" extension in VS Code
2. Right-click `index.html` → "Open with Live Server"
3. Automatically opens in browser

### **Option 3: Opening Directly (Limited Support)**
⚠️ Not recommended — some browsers block XSLT processing for `file://` URLs due to CORS policies.

---

## 🎨 Design System

### **Color Palette**
```css
--bg:           #F7F2EA  /* Warm beige background */
--accent:       #C17B3C  /* Warm terracotta */
--accent-food:  #A63D2F  /* Moroccan red */
--accent-trans: #4A7B6F  /* Teal (activities) */
--accent-hotel: #6B4E8A  /* Purple (premium) */
--text-dark:    #2C1810  /* Deep brown text */
--header-bg:    #2C1810  /* Header background */
```

### **Typography**
- **Headers:** Cormorant Garamond (serif)
- **Body:** Outfit (modern sans-serif)
- Inspired by luxury travel design

### **Responsive Design**
- Desktop: 3-column card grid
- Tablet: 2-column grid
- Mobile: 1-column full-width cards

---

## 📊 XML Data Structure

### **Example: Place Entry**
```xml
<place id="p1">
  <name>Agadir Beach</name>
  <category>beach</category>
  <subcategory>Beach</subcategory>
  <rating>4.6</rating>
  <reviews>3240</reviews>
  <price_mad>0</price_mad>
  <price_label>Free</price_label>
  <duration>3h</duration>
  <hours>24/7</hours>
  <area>City Centre</area>
  <image>https://images.unsplash.com/...</image>
  <description>10 km of golden sand stretching along the bay...</description>
  <tip>Go before 9am for fewer crowds...</tip>
  <tags>
    <tag>beach</tag>
    <tag>family</tag>
    <tag>free</tag>
    <tag>swimming</tag>
  </tags>
  <coordinates>
    <lat>30.3906</lat>
    <lng>-9.6244</lng>
  </coordinates>
</place>
```

### **Example: Restaurant Entry**
```xml
<restaurant id="r1">
  <name>Agadir Fish Market Grills</name>
  <category>restaurant</category>
  <subcategory>Seafood</subcategory>
  <price_level>budget</price_level>
  <price_label>50 – 150 DH</price_label>
  <price_mad>100</price_mad>
  <rating>4.5</rating>
  <reviews>876</reviews>
  <hours>6am – 10pm</hours>
  <area>Port District</area>
  <image>https://images.unsplash.com/...</image>
  <description>Buy fresh fish directly from fishermen...</description>
  <tip>Go between 7–9am when the catch arrives...</tip>
  <tags>
    <tag>seafood</tag>
    <tag>local</tag>
    <tag>authentic</tag>
    <tag>budget</tag>
  </tags>
</restaurant>
```

---

## ✏️ How to Add Content

### **Adding a New Place**

Edit `tourism_data.xml` and add a new `<place>` inside `<places>`:

```xml
<place id="p99">
  <name>Your Place Name</name>
  <category>beach|culture|nature</category>
  <subcategory>Specific Type</subcategory>
  <rating>4.5</rating>
  <reviews>150</reviews>
  <price_mad>50</price_mad>
  <price_label>50 DH entry</price_label>
  <duration>2h</duration>
  <hours>9am – 6pm</hours>
  <area>Location in Agadir</area>
  <image>https://images.unsplash.com/...</image>
  <description>Detailed description of the place...</description>
  <tip>Expert local recommendation...</tip>
  <tags>
    <tag>tag1</tag>
    <tag>tag2</tag>
  </tags>
  <coordinates>
    <lat>30.3906</lat>
    <lng>-9.6244</lng>
  </coordinates>
</place>
```

### **Adding a New Restaurant**

```xml
<restaurant id="r99">
  <name>Restaurant Name</name>
  <category>restaurant|cafe</category>
  <subcategory>Cuisine Type</subcategory>
  <price_level>budget|midrange|premium</price_level>
  <price_label>Cost range</price_label>
  <price_mad>100</price_mad>
  <rating>4.4</rating>
  <reviews>200</reviews>
  <hours>11am – 10pm</hours>
  <area>District</area>
  <image>https://images.unsplash.com/...</image>
  <description>Restaurant description...</description>
  <tip>Local eating tip...</tip>
  <tags>
    <tag>cuisine</tag>
    <tag>occasion</tag>
  </tags>
</restaurant>
```

### **Adding a New Activity**

```xml
<activity id="a99">
  <name>Activity Name</name>
  <category>adventure|culture</category>
  <subcategory>Activity Type</subcategory>
  <rating>4.5</rating>
  <reviews>300</reviews>
  <price_mad>250</price_mad>
  <price_label>250 – 400 DH</price_label>
  <duration>3h</duration>
  <hours>8am – 5pm</hours>
  <area>Location</area>
  <image>https://images.unsplash.com/...</image>
  <description>Activity description...</description>
  <tip>Expert tip for the activity...</tip>
  <tags>
    <tag>experience</tag>
    <tag>group</tag>
  </tags>
</activity>
```

### **Finding Good Images**
Use free stock image services:
- [Unsplash.com](https://unsplash.com) — High quality, CC0 licensed
- [Pexels.com](https://pexels.com) — Great travel photography
- Search: "beach Morocco", "camel desert", "medina market", etc.

---

## 🔧 Customization Guide

### **Changing Colors**

Edit the `:root` CSS variables in `index.html`:

```css
:root {
    --accent:       #C17B3C;     /* Change this to your color */
    --text-dark:    #2C1810;
    --header-bg:    #2C1810;
}
```

### **Changing Fonts**

In `index.html`, update the `@import` for Google Fonts:

```html
<link href="https://fonts.googleapis.com/css2?family=YOUR_SERIF:wght@400;700&family=YOUR_SANS:wght@400;600&display=swap" rel="stylesheet">
```

### **Adding More Sections**

1. Add new category in XML (`<attractions>`, `<hotels>`, etc.)
2. Add new `<xsl:apply-templates>` in XSLT
3. Add new filter buttons and section in HTML
4. Update tab navigation

---

## 🔍 How XSLT Works

The XSLT file does the following:

1. **Reads XML data** — Accesses each `<place>`, `<restaurant>`, `<activity>`
2. **Applies templates** — Wraps each item in HTML card structure
3. **Generates stars** — Converts numeric rating to ★ characters
4. **Filters dynamically** — Adds `data-category` and `data-price-level` attributes
5. **Outputs HTML** — Complete, styled HTML document

**Key XSLT concepts used:**
- `<xsl:apply-templates>` — Process all matching elements
- `<xsl:for-each>` — Loop through tags
- `<xsl:call-template>` — Reusable template (star rating)
- `<xsl:if>` — Conditional display
- `<xsl:value-of>` — Extract text from XML

---

## 📱 Responsive Behavior

| Screen Size | Layout |
|-----------|--------|
| Desktop (1200px+) | 3-column card grid |
| Tablet (768px-1199px) | 2-column grid |
| Mobile (< 768px) | 1-column full-width |

All text scales with `clamp()` for fluid typography.

---

## 🎯 Features Implemented

### ✅ **Completed**
- [x] XML data structure for places, restaurants, activities
- [x] XSLT template transformations
- [x] Modern card-based UI
- [x] Filter by category and price level
- [x] Tab navigation between sections
- [x] Responsive design
- [x] Staggered card animations
- [x] Star rating visualization
- [x] Keyboard shortcuts (1=Places, 2=Restaurants, 3=Activities)
- [x] Local tips highlighting
- [x] Tag-based categorization

### 🚀 **Future Enhancements**
- [ ] Detail modal/page for each place
- [ ] Search functionality
- [ ] Map integration with coordinates
- [ ] User reviews/ratings
- [ ] Weather integration for Agadir
- [ ] Multi-language support (French, Arabic)
- [ ] Favorites/bookmarking
- [ ] Export as PDF guide

---

## 📚 Academic Notes

### **Why XML + XSLT?**
- **W3C Standard** — Industry-standard XML transformation
- **Separation of Concerns** — Data, transformation, and presentation are separate
- **Maintainability** — Easy to update content without touching code
- **Demonstrative** — Shows mastery of XML schema design and XSLT
- **Real-world Applicable** — Banks, insurance companies, governments use XSLT

### **Learning Outcomes**
This project demonstrates:
1. XML schema design and best practices
2. XSLT templating and transformations
3. Client-side XML processing
4. Integration with modern web design
5. User experience with data-driven content
6. Browser APIs (XMLHttpRequest, XSLTProcessor)

---

## 🐛 Troubleshooting

### **Issue: Content not loading in browser**

**Solution:** XSLT processing requires HTTP protocol. Use a local server:
```bash
python -m http.server 8000
```

### **Issue: Cards showing but no styling**

**Reason:** CSS is embedded in `index.html`. If styles missing, check:
1. Browser console for errors (F12)
2. Verify all CSS variables are set in `:root`

### **Issue: Filter buttons not working**

**Solution:** Ensure `data-category` and `data-price-level` attributes exist on cards. Check XSLT template has `data-category="{category}"`.

### **Issue: Images not loading**

**Reason:** Image URL broken or domain blocked by CORS. Use:
- Unsplash images (they allow CORS)
- Self-hosted images
- Verify URL is correct

---

## 📖 File References

### **tourism.xsl — Key Templates**

**Card Template:**
```xml
<xsl:template match="place | restaurant | activity">
  <!-- Creates card HTML from each item -->
</xsl:template>
```

**Star Rating Template:**
```xml
<xsl:template name="stars">
  <!-- Converts rating number to ★☆ characters -->
</xsl:template>
```

---

## 📝 License & Citation

**For Academic Submissions:**

```
Smart Tourism Guide — Agadir
University XML Module Project
Technology: XML, XSLT, HTML5, CSS3, JavaScript
Developed: 2026
```

---

## 🎓 Submission Checklist

- [x] XML file with well-formed, structured data
- [x] XSLT stylesheet with valid W3C syntax
- [x] HTML5 semantic markup
- [x] Responsive design (mobile, tablet, desktop)
- [x] No database — all data in XML
- [x] No complex backend — pure frontend solution
- [x] Interactive filtering and navigation
- [x] Professional design and UX
- [x] Documentation (this README)
- [x] Works without external dependencies (except fonts)

---

## 🤝 Support & Questions

If you encounter issues:
1. Check browser console (F12) for errors
2. Verify all files are in same directory
3. Ensure you're using an HTTP server
4. Review XML for well-formedness
5. Check XSLT syntax in validation tools

---

**Happy exploring Agadir! 🏖️🧭**

Last Updated: April 9, 2026
