<?xml version="1.0" encoding="UTF-8"?>
<!--
  ============================================================
  Smart Tourism Guide — Agadir, Morocco
  tourism.xsl  |  XSLT Stylesheet
  
  This file reads tourism_data.xml and transforms it into
  complete HTML with cards, sections, and modern design.
  
  XSLT version: 1.0 (works in all browsers natively)
  ============================================================
-->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"
    doctype-public="-//W3C//DTD HTML 4.01//EN"/>

  <!-- ═══════════════════════════════════════════════
       ROOT TEMPLATE — builds the full HTML page
  ═══════════════════════════════════════════════ -->
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Smart Tourism Guide — <xsl:value-of select="tourism_guide/meta/city"/></title>

        <!-- Google Fonts -->
        <link rel="preconnect" href="https://fonts.googleapis.com"/>
        <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,600;0,700;1,400&amp;family=Outfit:wght@400;500;600&amp;display=swap" rel="stylesheet"/>

        <!-- External stylesheet (your existing style.css) -->
        <link rel="stylesheet" href="style.css"/>

        <!-- Inline styles — design system tokens -->
        <style>
          /* ── DESIGN TOKENS ─────────────────────────── */
          :root {
            --bg:           #F7F2EA;
            --bg-card:      #FDFAF5;
            --border:       #E8DDD0;
            --accent:       #C17B3C;
            --accent-food:  #A63D2F;
            --accent-trans: #4A7B6F;
            --accent-hotel: #6B4E8A;
            --text-dark:    #2C1810;
            --text-body:    #5C4A38;
            --text-muted:   #9E8B6E;
            --text-faint:   #B5A48E;
            --header-bg:    #2C1810;
            --font-serif:   'Cormorant Garamond', Georgia, serif;
            --font-sans:    'Outfit', system-ui, sans-serif;
          }

          /* ── RESET ──────────────────────────────────── */
          *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
          html { scroll-behavior: smooth; }

          body {
            background: var(--bg);
            color: var(--text-dark);
            font-family: var(--font-sans);
            line-height: 1.6;
          }

          /* ── HEADER ─────────────────────────────────── */
          .site-header {
            background: var(--header-bg);
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 4px 24px rgba(0,0,0,0.3);
          }

          .header-rainbow {
            height: 3px;
            background: linear-gradient(90deg, #C17B3C, #A63D2F, #6B4E8A, #4A7B6F, #C17B3C);
          }

          .header-inner {
            max-width: 1100px;
            margin: 0 auto;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
          }

          .header-brand {
            display: flex;
            align-items: center;
            gap: 12px;
          }

          .brand-icon {
            width: 44px;
            height: 44px;
            border-radius: 10px;
            background: linear-gradient(135deg, var(--accent), var(--accent-food));
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            box-shadow: 0 4px 12px rgba(193,123,60,0.5);
          }

          .brand-title {
            font-family: var(--font-serif);
            font-size: clamp(20px, 4vw, 28px);
            font-weight: 700;
            color: #F5E6D0;
            letter-spacing: -0.02em;
            line-height: 1;
          }

          .brand-subtitle {
            color: #9E7B55;
            font-size: 11px;
            margin-top: 3px;
            letter-spacing: 0.18em;
            text-transform: uppercase;
            font-family: var(--font-sans);
          }

          /* Tab navigation */
          .tab-nav {
            display: flex;
            gap: 4px;
            flex-wrap: wrap;
          }

          .tab-btn {
            background: transparent;
            border: none;
            border-radius: 8px;
            color: #8A7060;
            padding: 8px 16px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            font-family: var(--font-sans);
            letter-spacing: 0.03em;
            transition: all 0.15s ease;
            display: flex;
            align-items: center;
            gap: 6px;
            white-space: nowrap;
          }

          .tab-btn:hover,
          .tab-btn.active {
            background: var(--accent);
            color: #fff;
          }

          .tab-btn .tab-count {
            background: rgba(255,255,255,0.2);
            border-radius: 10px;
            padding: 1px 7px;
            font-size: 11px;
          }

          .tab-btn:not(.active) .tab-count {
            background: rgba(255,255,255,0.08);
            color: #6B5040;
          }

          /* ── MAIN CONTENT ────────────────────────────── */
          .main-content {
            max-width: 1100px;
            margin: 0 auto;
            padding: 40px 24px 80px;
          }

          /* ── SECTION ─────────────────────────────────── */
          .section {
            margin-bottom: 64px;
            display: none; /* JS toggles sections */
          }

          .section.visible {
            display: block;
            animation: fadeUp 0.3s ease both;
          }

          @keyframes fadeUp {
            from { opacity: 0; transform: translateY(12px); }
            to   { opacity: 1; transform: translateY(0); }
          }

          .section-heading {
            display: flex;
            align-items: baseline;
            gap: 10px;
            margin-bottom: 8px;
            padding-bottom: 12px;
            border-bottom: 1px solid rgba(193,123,60,0.25);
          }

          .section-title {
            font-family: var(--font-serif);
            font-size: clamp(26px, 5vw, 36px);
            font-weight: 700;
            color: var(--text-dark);
            letter-spacing: -0.02em;
            line-height: 1;
          }

          .section-sub {
            font-family: var(--font-serif);
            font-size: 15px;
            color: var(--accent);
            font-style: italic;
          }

          .section-description {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 28px;
            font-family: var(--font-sans);
          }

          /* ── FILTER BAR ──────────────────────────────── */
          .filter-bar {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
            margin-bottom: 24px;
          }

          .filter-pill {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 6px 16px;
            font-size: 12px;
            font-weight: 500;
            color: #7A6550;
            cursor: pointer;
            font-family: var(--font-sans);
            transition: all 0.15s ease;
            white-space: nowrap;
          }

          .filter-pill:hover,
          .filter-pill.active {
            background: var(--accent);
            border-color: var(--accent);
            color: #fff;
            box-shadow: 0 2px 8px rgba(193,123,60,0.4);
          }

          /* ── CARD GRID ───────────────────────────────── */
          .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
          }

          /* ── CARD ────────────────────────────────────── */
          .card {
            background: var(--bg-card);
            border: 1px solid var(--border);
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.25s ease;
            cursor: pointer;
            box-shadow: 0 1px 6px rgba(0,0,0,0.06);
          }

          .card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 32px rgba(193,123,60,0.15), 0 2px 8px rgba(0,0,0,0.08);
            border-color: var(--accent);
          }

          .card-image-wrap {
            position: relative;
            height: 200px;
            overflow: hidden;
          }

          .card-image-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
          }

          .card:hover .card-image-wrap img {
            transform: scale(1.05);
          }

          .card-category-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: var(--accent);
            color: #fff;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            padding: 3px 10px;
            border-radius: 4px;
            font-family: var(--font-sans);
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
          }

          .card-price-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            background: rgba(44, 24, 16, 0.85);
            color: #F5E6D0;
            font-size: 12px;
            font-weight: 600;
            padding: 3px 10px;
            border-radius: 4px;
            font-family: var(--font-sans);
            backdrop-filter: blur(4px);
          }

          .card-body {
            padding: 16px 18px 20px;
          }

          .card-title {
            font-family: var(--font-serif);
            font-size: 18px;
            font-weight: 700;
            color: var(--text-dark);
            letter-spacing: -0.01em;
            margin-bottom: 6px;
            line-height: 1.2;
          }

          .card-meta {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 10px;
          }

          .stars {
            color: #C17B3C;
            font-size: 13px;
            letter-spacing: 1px;
          }

          .stars-empty { color: #D4C4A8; }

          .rating-num {
            font-family: var(--font-serif);
            font-size: 13px;
            color: var(--text-muted);
            margin-left: 3px;
          }

          .meta-dot {
            color: var(--border);
            font-size: 10px;
          }

          .meta-text {
            font-size: 12px;
            color: var(--text-faint);
            font-family: var(--font-sans);
          }

          .card-description {
            font-family: var(--font-serif);
            font-size: 14px;
            color: var(--text-body);
            line-height: 1.65;
            margin-bottom: 14px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
          }

          .card-tip {
            background: linear-gradient(135deg, rgba(193,123,60,0.1), rgba(193,123,60,0.04));
            border: 1px solid rgba(193,123,60,0.25);
            border-left: 3px solid var(--accent);
            border-radius: 6px;
            padding: 10px 12px;
            display: flex;
            gap: 8px;
            align-items: flex-start;
          }

          .tip-label {
            background: var(--accent);
            color: #fff;
            font-size: 9px;
            font-weight: 700;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            padding: 2px 7px;
            border-radius: 3px;
            flex-shrink: 0;
            margin-top: 1px;
            font-family: var(--font-sans);
          }

          .tip-text {
            font-family: var(--font-serif);
            font-size: 13px;
            color: var(--text-body);
            line-height: 1.55;
          }

          .card-tags {
            display: flex;
            gap: 6px;
            flex-wrap: wrap;
            margin-top: 12px;
          }

          .tag {
            background: rgba(193,123,60,0.1);
            color: var(--accent);
            border: 1px solid rgba(193,123,60,0.25);
            border-radius: 3px;
            padding: 2px 8px;
            font-size: 10px;
            font-weight: 600;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            font-family: var(--font-sans);
          }

          /* ── FOOTER ──────────────────────────────────── */
          .site-footer {
            background: var(--header-bg);
            color: #9E7B55;
            text-align: center;
            padding: 28px 24px;
            font-size: 13px;
            font-family: var(--font-sans);
          }

          .site-footer strong {
            color: var(--accent);
            font-family: var(--font-serif);
            font-size: 16px;
          }

          /* ── RESPONSIVE ──────────────────────────────── */
          @media (max-width: 640px) {
            .card-grid { grid-template-columns: 1fr; }
            .header-inner { flex-direction: column; align-items: flex-start; }
          }
        </style>
      </head>

      <body>

        <!-- ── HEADER ── -->
        <header class="site-header">
          <div class="header-rainbow"/>
          <div class="header-inner">
            <div class="header-brand">
              <div class="brand-icon">🧭</div>
              <div>
                <div class="brand-title">Smart Tourism Guide</div>
                <div class="brand-subtitle">
                  <xsl:value-of select="tourism_guide/meta/city"/> · Morocco
                </div>
              </div>
            </div>

            <!-- Tab navigation — JS will handle active state -->
            <nav class="tab-nav" id="tabNav">
              <button class="tab-btn active" data-section="places" onclick="showSection('places', this)">
                🗺️ Explore
                <span class="tab-count">
                  <xsl:value-of select="count(tourism_guide/places/place)"/>
                </span>
              </button>
              <button class="tab-btn" data-section="restaurants" onclick="showSection('restaurants', this)">
                🍽️ Eat &amp; Drink
                <span class="tab-count">
                  <xsl:value-of select="count(tourism_guide/restaurants/restaurant)"/>
                </span>
              </button>
              <button class="tab-btn" data-section="activities" onclick="showSection('activities', this)">
                🏄 Activities
                <span class="tab-count">
                  <xsl:value-of select="count(tourism_guide/activities/activity)"/>
                </span>
              </button>
            </nav>
          </div>
        </header>

        <!-- ── MAIN ── -->
        <main class="main-content">

          <!-- PLACES SECTION -->
          <section id="section-places" class="section">
            <div class="section-heading">
              <h2 class="section-title">Explore Agadir</h2>
              <span class="section-sub">— places &amp; attractions</span>
            </div>
            <p class="section-description">
              <xsl:value-of select="tourism_guide/meta/description"/>
            </p>

            <!-- Filter pills for places -->
            <div class="filter-bar" id="filter-places">
              <button class="filter-pill active" onclick="filterCards('places', 'all', this)">All</button>
              <button class="filter-pill" onclick="filterCards('places', 'beach', this)">Beach</button>
              <button class="filter-pill" onclick="filterCards('places', 'culture', this)">Culture</button>
              <button class="filter-pill" onclick="filterCards('places', 'nature', this)">Nature</button>
            </div>

            <div class="card-grid" id="grid-places">
              <!-- XSLT applies card template to every place -->
              <xsl:apply-templates select="tourism_guide/places/place"/>
            </div>
          </section>

          <!-- RESTAURANTS SECTION -->
          <section id="section-restaurants" class="section">
            <div class="section-heading">
              <h2 class="section-title">Eat &amp; Drink</h2>
              <span class="section-sub">— restaurants &amp; cafés</span>
            </div>
            <p class="section-description">
              From street food stalls to beachfront dining — all prices in Moroccan Dirham.
            </p>

            <div class="filter-bar" id="filter-restaurants">
              <button class="filter-pill active" onclick="filterCards('restaurants', 'all', this)">All</button>
              <button class="filter-pill" onclick="filterCards('restaurants', 'budget', this)">Budget</button>
              <button class="filter-pill" onclick="filterCards('restaurants', 'midrange', this)">Mid-range</button>
              <button class="filter-pill" onclick="filterCards('restaurants', 'premium', this)">Premium</button>
            </div>

            <div class="card-grid" id="grid-restaurants">
              <xsl:apply-templates select="tourism_guide/restaurants/restaurant"/>
            </div>
          </section>

          <!-- ACTIVITIES SECTION -->
          <section id="section-activities" class="section">
            <div class="section-heading">
              <h2 class="section-title">Activities</h2>
              <span class="section-sub">— things to do</span>
            </div>
            <p class="section-description">
              Adventures, cultural visits, and experiences — for every pace and budget.
            </p>

            <div class="filter-bar">
              <button class="filter-pill active" onclick="filterCards('activities', 'all', this)">All</button>
              <button class="filter-pill" onclick="filterCards('activities', 'adventure', this)">Adventure</button>
              <button class="filter-pill" onclick="filterCards('activities', 'culture', this)">Culture</button>
            </div>

            <div class="card-grid" id="grid-activities">
              <xsl:apply-templates select="tourism_guide/activities/activity"/>
            </div>
          </section>

        </main>

        <!-- ── FOOTER ── -->
        <footer class="site-footer">
          <strong>Smart Tourism Guide</strong>
          <p style="margin-top:6px">
            <xsl:value-of select="tourism_guide/meta/city"/> ·
            <xsl:value-of select="tourism_guide/meta/country"/> ·
            All prices in <xsl:value-of select="tourism_guide/meta/currency"/>
          </p>
        </footer>

        <!-- JavaScript — interactivity only, zero data storage -->
        <script src="app.js"/>

      </body>
    </html>
  </xsl:template>


  <!-- ═══════════════════════════════════════════════
       SHARED CARD TEMPLATE
       Called for places, restaurants, and activities
  ═══════════════════════════════════════════════ -->
  <xsl:template match="place | restaurant | activity">
    <div class="card"
      data-id="{id}"
      data-category="{category}"
      data-price-level="{price_level}">
      
      <xsl:attribute name="data-duration">
        <xsl:choose>
          <xsl:when test="contains(duration, 'h')">
            <xsl:value-of select="substring-before(duration, 'h')"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:text>8</xsl:text>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:attribute>

      <!-- Image -->
      <div class="card-image-wrap">
        <img src="{image}" alt="{name}" loading="lazy"/>
        <span class="card-category-badge">
          <xsl:value-of select="subcategory"/>
        </span>
        <span class="card-price-badge">
          <xsl:value-of select="price_label"/>
        </span>
      </div>

      <!-- Body -->
      <div class="card-body">

        <!-- Title -->
        <h3 class="card-title">
          <xsl:value-of select="name"/>
        </h3>

        <!-- Meta row: stars + area + hours -->
        <div class="card-meta">
          <!-- Star rating built from rating value -->
          <xsl:call-template name="stars">
            <xsl:with-param name="rating" select="rating"/>
          </xsl:call-template>
          <span class="rating-num"><xsl:value-of select="rating"/></span>

          <xsl:if test="area">
            <span class="meta-dot">·</span>
            <span class="meta-text">📍 <xsl:value-of select="area"/></span>
          </xsl:if>

          <xsl:if test="duration">
            <span class="meta-dot">·</span>
            <span class="meta-text">⏱ <xsl:value-of select="duration"/></span>
          </xsl:if>

          <xsl:if test="hours">
            <span class="meta-dot">·</span>
            <span class="meta-text"><xsl:value-of select="hours"/></span>
          </xsl:if>
        </div>

        <!-- Description -->
        <p class="card-description">
          <xsl:value-of select="description"/>
        </p>

        <!-- Local tip -->
        <div class="card-tip">
          <span class="tip-label">Local tip</span>
          <span class="tip-text"><xsl:value-of select="tip"/></span>
        </div>

        <!-- Tags -->
        <div class="card-tags">
          <xsl:for-each select="tags/tag">
            <span class="tag"><xsl:value-of select="."/></span>
          </xsl:for-each>
        </div>

      </div>
    </div>
  </xsl:template>


  <!-- ═══════════════════════════════════════════════
       NAMED TEMPLATE — renders ★ stars from rating
       Receives: rating (e.g. 4.6)
       Renders: filled ★ and empty ☆ characters
  ═══════════════════════════════════════════════ -->
  <xsl:template name="stars">
    <xsl:param name="rating"/>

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
    <!-- Star 2 -->
    <span>
      <xsl:choose>
        <xsl:when test="$rating >= 2">
          <xsl:attribute name="class">stars</xsl:attribute>★
        </xsl:when>
        <xsl:otherwise>
          <xsl:attribute name="class">stars stars-empty</xsl:attribute>☆
        </xsl:otherwise>
      </xsl:choose>
    </span>
    <!-- Star 3 -->
    <span>
      <xsl:choose>
        <xsl:when test="$rating >= 3">
          <xsl:attribute name="class">stars</xsl:attribute>★
        </xsl:when>
        <xsl:otherwise>
          <xsl:attribute name="class">stars stars-empty</xsl:attribute>☆
        </xsl:otherwise>
      </xsl:choose>
    </span>
    <!-- Star 4 -->
    <span>
      <xsl:choose>
        <xsl:when test="$rating >= 4">
          <xsl:attribute name="class">stars</xsl:attribute>★
        </xsl:when>
        <xsl:otherwise>
          <xsl:attribute name="class">stars stars-empty</xsl:attribute>☆
        </xsl:otherwise>
      </xsl:choose>
    </span>
    <!-- Star 5 -->
    <span>
      <xsl:choose>
        <xsl:when test="$rating >= 5">
          <xsl:attribute name="class">stars</xsl:attribute>★
        </xsl:when>
        <xsl:otherwise>
          <xsl:attribute name="class">stars stars-empty</xsl:attribute>☆
        </xsl:otherwise>
      </xsl:choose>
    </span>
  </xsl:template>

</xsl:stylesheet>
