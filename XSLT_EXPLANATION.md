# XSLT Transformation Deep Dive

Complete technical explanation of how the tourism guide transforms XML into HTML.

---

## 📚 What is XSLT?

**XSLT** = **X**tensible **S**tylesheet **L**anguage for **T**ransformations

- **Purpose:** Convert XML data into another format (HTML, PDF, XML, etc.)
- **Standard:** W3C specification (World Wide Web Consortium)
- **Version Used:** XSLT 1.0 (universal browser support)
- **Processing:** Client-side (runs in browser, no server needed)

---

## 🔄 Transformation Process

```
tourism_data.xml            tourism.xsl
(Raw XML data)              (Transformation rules)
      ↓                            ↓
      └────────────────┬───────────┘
                       ↓
                XSLTProcessor
                (Browser built-in)
                       ↓
                     ↓
        Complete HTML Document
        (Styled, ready to display)
```

---

## 📄 tourism.xsl Breakdown

### **1. Document Declaration**

```xml
<?xml version="1.0" encoding="UTF-8"?>
```
- Declares this is XML
- Uses UTF-8 encoding (supports all characters)

### **2. Stylesheet Root Element**

```xml
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
```

- **`version="1.0"`** — XSLT 1.0 (compatible with all browsers)
- **`xmlns:xsl`** — Namespace for XSLT elements
  - Makes `<xsl:template>`, `<xsl:value-of>`, etc. recognized
  - Required by XML standard

### **3. Output Method**

```xml
<xsl:output method="html" encoding="UTF-8" indent="yes"
  doctype-public="-//W3C//DTD HTML 4.01//EN"/>
```

- **`method="html"`** — Output format is HTML
- **`encoding="UTF-8"`** — Use UTF-8 in output
- **`indent="yes"`** — Pretty-print (human readable)
- **`doctype-public`** — HTML 4.01 doctype declaration

---

## 🎯 Templates in tourism.xsl

### **1. Root Template**

```xml
<xsl:template match="/">
  <html lang="en">
    <head>
      <!-- Generates complete HTML structure -->
    </head>
    <body>
      <!-- Generates content sections -->
    </body>
  </html>
</xsl:template>
```

**What it does:**
- Matches document root `/`
- Executed **once** per XML document
- Creates entire HTML page
- Always fired first

**XPath explained:**
- `/` = Root of XML document (top level)
- `/tourism_guide` = `<tourism_guide>` element at root level

### **2. Card Template**

```xml
<xsl:template match="place | restaurant | activity">
  <div class="card" data-id="{id}" data-category="{category}">
    <!-- Card HTML structure -->
  </div>
</xsl:template>
```

**What it does:**
- Matches **any** element: `<place>` OR `<restaurant>` OR `<activity>`
- Executed **multiple times** (once per matched element)
- Transforms each item into card HTML
- This template is reused for all 16 items

**Pattern matching:**
- `place | restaurant | activity` — "OR" operator
- Allows one template for multiple element types

### **3. Star Rating Template**

```xml
<xsl:template name="stars">
  <xsl:param name="rating"/>
  
  <!-- Converts 4.6 to ★★★★☆ -->
  <!-- 5 separate blocks check each star -->
</xsl:template>
```

**What it does:**
- Named template (called explicitly, not auto-matched)
- Takes `rating` parameter (e.g., 4.6)
- Returns star HTML (full ★ or empty ☆)
- Reusable across all card types

---

## 🔧 Key XSLT Elements Explained

### **`<xsl:apply-templates>`**

```xml
<xsl:apply-templates select="tourism_guide/places/place"/>
```

**Purpose:** Find all matching elements and process them

**XPath breakdown:**
- `tourism_guide` — Container element
  - `/` — Child of
- `places` — Parent container
  - `/` — Child of
- `place` — Element to match

**Result:** Calls card template once for each `<place>`

**Example execution:**
```
For XML: <tourism_guide>
           <places>
             <place id="p1">...</place>    ← Template called
             <place id="p2">...</place>    ← Template called
             <place id="p3">...</place>    ← Template called
```

### **`<xsl:value-of>`**

```xml
<xsl:value-of select="name"/>
```

**Purpose:** Extract text from XML element

**Current context matters:**
```xml
<!-- Inside <xsl:template match="place"> -->
<xsl:value-of select="name"/>
<!-- Selects: <name>Agadir Beach</name> -->
<!-- Outputs: Agadir Beach -->

<xsl:value-of select="description"/>
<!-- Outputs: 10 km of golden sand... -->
```

**With full XPath:**
```xml
<xsl:value-of select="tourism_guide/meta/city"/>
<!-- Selects from document root -->
<!-- Outputs: Agadir -->
```

### **`<xsl:for-each>`**

```xml
<xsl:for-each select="tags/tag">
  <span class="tag"><xsl:value-of select="."/></span>
</xsl:for-each>
```

**Purpose:** Loop through multiple elements

**Inside loop:**
- `.` means "current element"
- `tag` becomes current element
- Loop once per `<tag>` child

**Example:**
```xml
<!-- Input XML -->
<tags>
  <tag>beach</tag>
  <tag>family</tag>
  <tag>free</tag>
</tags>

<!-- Output for each iteration -->
<span class="tag">beach</span>
<span class="tag">family</span>
<span class="tag">free</span>
```

### **`<xsl:if>`**

```xml
<xsl:if test="area">
  <span class="meta-text">📍 <xsl:value-of select="area"/></span>
</xsl:if>
```

**Purpose:** Conditional rendering

**Logic:**
- `test="area"` — Is there an `<area>` element?
- If YES → render content inside
- If NO → skip content

**Other test examples:**
```xml
<xsl:if test="@id='p1'">        <!-- Check attribute -->
<xsl:if test="rating > 4">      <!-- Numeric comparison -->
<xsl:if test="string-length(name) > 10">  <!-- String length -->
```

### **`<xsl:call-template>`**

```xml
<xsl:call-template name="stars">
  <xsl:with-param name="rating" select="rating"/>
</xsl:call-template>
```

**Purpose:** Call named template with parameters

**Flow:**
1. Find template named "stars"
2. Pass `rating` value as parameter
3. Execute template with that value
4. Return result to calling location

### **Attribute Value Templates `{}`**

```xml
<div class="card" data-id="{id}" data-category="{category}">
```

**Purpose:** Insert XML values into HTML attributes

**Syntax:** `{xpath-expression}`

**Example:**
```xml
<!-- XML: <place id="p1"> -->
<!-- Output: -->
<div class="card" data-id="p1" data-category="beach">
```

**Why useful:**
- JavaScript filters use `data-category`
- Allows dynamic filtering without JavaScript-to-XML bridge

---

## 📊 Data Extraction Examples

### **Example 1: Simple Text**

```xml
<!-- XML -->
<restaurant id="r1">
  <name>Fish Market Grills</name>
  <city>Agadir</city>
</restaurant>

<!-- XSLT -->
<xsl:value-of select="name"/>
<xsl:value-of select="city"/>

<!-- Output -->
Fish Market Grills
Agadir
```

### **Example 2: Nested Elements**

```xml
<!-- XML -->
<place id="p1">
  <location>
    <area>City Centre</area>
  </location>
</place>

<!-- XSLT (inside place template) -->
<xsl:value-of select="location/area"/>

<!-- Output -->
City Centre
```

### **Example 3: Multiple Items**

```xml
<!-- XML -->
<activity>
  <tags>
    <tag>adventure</tag>
    <tag>outdoor</tag>
    <tag>fun</tag>
  </tags>
</activity>

<!-- XSLT (inside activity template) -->
<xsl:for-each select="tags/tag">
  <span><xsl:value-of select="."/></span>
</xsl:for-each>

<!-- Output -->
<span>adventure</span>
<span>outdoor</span>
<span>fun</span>
```

### **Example 4: Conditional**

```xml
<!-- XML -->
<restaurant>
  <hours>9am – 6pm</hours>
  <area></area>
</restaurant>

<!-- XSLT -->
<xsl:if test="hours">
  <span><xsl:value-of select="hours"/></span>
</xsl:if>
<xsl:if test="area">
  <span><xsl:value-of select="area"/></span>  <!-- Skipped -->
</xsl:if>

<!-- Output -->
<span>9am – 6pm</span>
```

---

## ⭐ Star Rating Algorithm

### **Rating to Stars Conversion**

```xml
<xsl:template name="stars">
  <xsl:param name="rating"/>  <!-- e.g., 4.6 -->
  
  <!-- Star 1 -->
  <span>
    <xsl:choose>
      <xsl:when test="$rating >= 1">
        <xsl:attribute name="class">stars</xsl:attribute>★
      </xsl:when>
      <xsl:otherwise>
        <xsl:attribute name="class">stars stars-empty</xsl:attribute>☆
      </xsl:otherwise>
    </xsl:choose>
  </span>
  
  <!-- Repeat for Star 2-5... -->
</xsl:template>
```

### **Logic for each star:**

| Rating | Star 1 | Star 2 | Star 3 | Star 4 | Star 5 | Result |
|--------|--------|--------|--------|--------|--------|--------|
| 3.2 | ★ | ★ | ★ | ☆ | ☆ | ★★★☆☆ |
| 4.6 | ★ | ★ | ★ | ★ | ☆ | ★★★★☆ |
| 4.0 | ★ | ★ | ★ | ★ | ☆ | ★★★★☆ |
| 5.0 | ★ | ★ | ★ | ★ | ★ | ★★★★★ |

---

## 🔢 Counting Elements

### **Tab Display with Item Counts**

```xml
<button class="tab-btn">
  🗺️ Explore
  <span class="tab-count">
    <xsl:value-of select="count(tourism_guide/places/place)"/>
  </span>
</button>
```

**XPath `count()` function:**
- `count(tourism_guide/places/place)` — Count all places
- Returns: Number (e.g., 6)
- Result: "Explore 6" in tab button

---

## 🎨 Attribute Insertion Pattern

### **Why `data-*` attributes matter**

```xml
<!-- XSLT generates: -->
<div class="card"
  data-category="beach"
  data-price-level="">
```

### **JavaScript uses these attributes:**

```javascript
// JavaScript filter function reads attributes:
var cat = card.getAttribute("data-category");    // "beach"
var level = card.getAttribute("data-price-level"); // ""

// Decide to show/hide card:
var matches = (cat === value) || (level === value);
card.style.display = matches ? "" : "none";
```

### **How XSLT generates attributes:**

```xml
<!-- Pattern: attribute="{xml-element-value}" -->
<div data-category="{category}">
  <!-- category from XML becomes HTML attribute -->
</div>

<!-- Example with XML data -->
<!-- XML: <place><category>beach</category></place> -->
<!-- Output: <div data-category="beach"> -->
```

---

## 📋 Complete Transformation Example

### **Input XML Fragment**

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
  <description>10 km of golden sand...</description>
  <tip>Go before 9am for fewer crowds.</tip>
  <tags>
    <tag>beach</tag>
    <tag>family</tag>
    <tag>free</tag>
  </tags>
</place>
```

### **XSLT Processing**

```xml
<!-- Match this place element -->
<xsl:template match="place">
  <div class="card" 
    data-id="{id}"
    data-category="{category}">
    
    <!-- Extract image URL -->
    <div class="card-image-wrap">
      <img src="{image}" alt="{name}"/>
      <!-- Extract category label -->
      <span class="card-category-badge">
        <xsl:value-of select="subcategory"/>
      </span>
      <!-- Extract price -->
      <span class="card-price-badge">
        <xsl:value-of select="price_label"/>
      </span>
    </div>
    
    <div class="card-body">
      <!-- Extract name -->
      <h3 class="card-title">
        <xsl:value-of select="name"/>
      </h3>
      
      <!-- Convert rating to stars -->
      <xsl:call-template name="stars">
        <xsl:with-param name="rating" select="rating"/>
      </xsl:call-template>
      
      <!-- Extract meta info -->
      <span class="meta-text">
        <xsl:value-of select="area"/>
      </span>
      
      <!-- Extract description -->
      <p class="card-description">
        <xsl:value-of select="description"/>
      </p>
      
      <!-- Extract tip -->
      <div class="card-tip">
        <span class="tip-text">
          <xsl:value-of select="tip"/>
        </span>
      </div>
      
      <!-- Loop through tags -->
      <div class="card-tags">
        <xsl:for-each select="tags/tag">
          <span class="tag">
            <xsl:value-of select="."/>
          </span>
        </xsl:for-each>
      </div>
    </div>
  </div>
</xsl:template>
```

### **Output HTML**

```html
<div class="card" data-id="p1" data-category="beach">
  <div class="card-image-wrap">
    <img src="https://images.unsplash.com/..." alt="Agadir Beach"/>
    <span class="card-category-badge">Beach</span>
    <span class="card-price-badge">Free</span>
  </div>
  
  <div class="card-body">
    <h3 class="card-title">Agadir Beach</h3>
    
    <!-- From stars template -->
    <span class="stars">★</span>
    <span class="stars">★</span>
    <span class="stars">★</span>
    <span class="stars">★</span>
    <span class="stars stars-empty">☆</span>
    <!-- Result: ★★★★☆ -->
    
    <span class="meta-text">City Centre</span>
    
    <p class="card-description">10 km of golden sand...</p>
    
    <div class="card-tip">
      <span class="tip-text">Go before 9am for fewer crowds.</span>
    </div>
    
    <div class="card-tags">
      <span class="tag">beach</span>
      <span class="tag">family</span>
      <span class="tag">free</span>
    </div>
  </div>
</div>
```

---

## 🎓 Key Learning Points for Your Project

### **XSLT Mastery Demonstrated:**

1. ✅ **Template Matching** — Multiple template types
2. ✅ **XPath Navigation** — Finding elements with XPath
3. ✅ **Data Extraction** — Using `xsl:value-of`
4. ✅ **Looping** — Using `xsl:for-each` for tags
5. ✅ **Conditionals** — Using `xsl:if` for optional elements
6. ✅ **Named Templates** — Star rating template
7. ✅ **Attribute Generation** — Creating data-* attributes
8. ✅ **Count Functions** — Displaying item counts
9. ✅ **Parameter Passing** — Rating to stars conversion

### **Why This Matters for Academics:**

- Demonstrates understanding of XML transformation standards
- Shows integration with modern web design
- Proves client-side processing capability
- Explains real-world XSLT use cases
- Document-oriented data handling

---

## 🔗 XPath Quick Reference

| XPath | Meaning |
|-------|---------|
| `/` | Root of document |
| `place` | Element named "place" at current level |
| `places/place` | "place" child of "places" |
| `tourism_guide/places/place` | Full path from root |
| `//place` | Any "place" element anywhere in document |
| `place[@id='p1']` | "place" with id="p1" |
| `place[1]` | First "place" element |
| `.` | Current element |
| `..` | Parent element |
| `@id` | Attribute "id" |
| `count(place)` | Number of "place" elements |
| `text()` | Text content of element |

---

## 💾 Summary

| Concept | Purpose | Used In |
|---------|---------|---------|
| Root Template | Create HTML page structure | Once per document |
| Card Template | Create card for each item | 16 times (all items) |
| Star Template | Convert rating to stars | Multiple calls |
| apply-templates | Execute matching templates | 3 sections (places, restaurants, activities) |
| value-of | Extract text | Everywhere (name, description, etc.) |
| for-each | Loop elements | Tags section |
| if | Conditional display | Optional fields |
| Attributes `{}` | Add data to HTML | Filter attributes |

---

**This XSLT-driven approach is the core of your academic project's technical strength.** 🎓

Last Updated: April 9, 2026
