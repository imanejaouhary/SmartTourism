# 🚀 Quick Start Guide

Get your Smart Tourism Guide running in **3 minutes**.

---

## ⚡ Quick Setup (Windows)

### **Step 1: Download Python (if not installed)**
- Go to [python.org](https://python.org)
- Download Python 3.x
- Install (check "Add Python to PATH")

### **Step 2: Open Command Prompt**
- Press `Win + R`
- Type `cmd` and press Enter

### **Step 3: Navigate to Project Folder**
```bash
cd "C:\Users\HP\Downloads\files (1)"
```

### **Step 4: Start Local Server**
```bash
python -m http.server 8000
```

You'll see:
```
Serving HTTP on 0.0.0.0 port 8000 ...
```

### **Step 5: Open in Browser**
- Go to: `http://localhost:8000`
- Enjoy your Smart Tourism Guide! 🎉

---

## ⚡ Quick Setup (Mac/Linux)

### **Terminal**
```bash
cd /path/to/tourism_app
python3 -m http.server 8000
```

> Open: `http://localhost:8000`

---

## ⚡ Alternative: Using VS Code

### **If you have VS Code installed:**

1. Open the project folder in VS Code
2. Install "Live Server" extension (search in Extensions)
3. Right-click `index.html`
4. Click "Open with Live Server"
5. Automatically opens in browser ✅

---

## 📁 File Checklist

Before running, verify you have these 4 files in the same folder:

```
✅ index.html          (entry point)
✅ tourism_data.xml    (data source)
✅ tourism.xsl         (XSLT stylesheet)
✅ README.md           (documentation)
```

---

## 🎮 Using the App

### **Tabs**
- Click **Explore** to see places
- Click **Eat & Drink** to see restaurants
- Click **Activities** to see things to do

### **Filters**
- Click color pills to filter by category or price
- Click **All** to see everything again

### **Keyboard Shortcuts**
- Press **1** → Go to Places
- Press **2** → Go to Restaurants
- Press **3** → Go to Activities

### **Hover Effects**
- Hover over cards to see zoom animation
- Hover over filters to highlight them

---

## ✏️ Adding New Content

Want to add a place? Edit `tourism_data.xml`:

Find this section:
```xml
<places>
  <place id="p1">...existing places...</place>
</places>
```

Add a new place:
```xml
<place id="p7">
  <name>Your New Place</name>
  <category>beach</category>
  <subcategory>Beach</subcategory>
  <rating>4.5</rating>
  <reviews>100</reviews>
  <price_mad>50</price_mad>
  <price_label>50 DH entry</price_label>
  <duration>2h</duration>
  <hours>9am – 6pm</hours>
  <area>Your District</area>
  <image>https://images.unsplash.com/photo-xxxxx?w=600&q=80</image>
  <description>Your description here...</description>
  <tip>Local tip here...</tip>
  <tags>
    <tag>beach</tag>
    <tag>free</tag>
  </tags>
  <coordinates>
    <lat>30.3906</lat>
    <lng>-9.6244</lng>
  </coordinates>
</place>
```

**Save and reload browser** — Your new place appears automatically! ✨

---

## 🎨 Changing Colors

Edit `index.html` and find this section:
```css
:root {
    --accent: #C17B3C;  /* Change this hex code */
}
```

Try these colors:
- `#6B4E8A` — Purple
- `#4A7B6F` — Teal
- `#A63D2F` — Red
- `#2E5C4E` — Deep Green

Save and refresh! 🎨

---

## ❌ Troubleshooting

### **"Cannot GET /"**
→ Make sure you're in the right folder with all files

### **Blank page / No content**
→ Check browser console (F12) for errors

### **Page loads but no styling**
→ Page is loading, wait a moment, then refresh

### **Images won't show**
→ Check image URL is valid in XML

### **Filters not working**
→ Open browser console to see errors

---

## 📚 Next Steps

### **Learn More**
- Read [README.md](README.md) for full documentation
- Read [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md) for technical details

### **Enhanced Features**
- Add more places/restaurants/activities
- Change colors and fonts
- Add detail modal (click card to expand)
- Add search box

### **For Your Professor**
If submitting this:
1. Include all files in submission
2. Include instructions to run (`python -m http.server 8000`)
3. Mention: "Pure XML/XSLT solution, no database or backend"
4. Highlight: XML structure, XSLT transformation, responsive design

---

## 💡 Pro Tips

1. **Use different images** — Download from [Unsplash.com](https://unsplash.com)
2. **Keep XML organized** — Group by category, use consistent structure
3. **Test on phone** — Use `ipconfig` (Windows) or `ifconfig` (Mac) to get local IP, then visit from phone
4. **Keyboard navigation** — Press 1, 2, 3 to switch tabs
5. **Multiple filters** — Some cards match multiple filters (beach + family, etc.)

---

## 🎓 Academic Tips

### **For Your Project**

✅ **Strong Points:**
- Pure XML/XSLT (no database needed)
- Modern, professional design
- Responsive on all devices
- Educational value demonstrated

✅ **Submission Checklist:**
- [ ] Files properly organized
- [ ] XML is well-formed
- [ ] XSLT is valid W3C
- [ ] Works in modern browsers
- [ ] Documentation included
- [ ] No external dependencies

---

## 📞 Quick Help

| Problem | Solution |
|---------|----------|
| Page blank | Wait 2 seconds, refresh browser |
| Content not loading | Check internet/file location |
| Styling wrong | Press Ctrl+Shift+R (hard refresh) |
| Images missing | Update image URLs in XML |
| Can't run server | Verify Python installed correctly |

---

**Happy coding! Questions? Check README.md or INTEGRATION_GUIDE.md** 🚀

Last Updated: April 9, 2026
