<svg xmlns="http://www.w3.org/2000/svg" width="800" height="390" viewBox="0 0 800 390">
  <title>$name · $title</title>
  <defs>
    <!-- Cyanotype paper: subtle vertical fall-off so the top reads slightly
         lighter than the bottom, like sun-bleached print. -->
    <linearGradient id="bp-paper" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#171A1C" stop-opacity="1"/>
      <stop offset="100%" stop-color="#171A1C" stop-opacity="1"/>
    </linearGradient>
    <!-- Light grid (every 20px). Faint enough to read as paper texture and
         not compete with foreground text. -->
    <pattern id="bp-grid" x="24" y="24" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#839895" stroke-width="0.5" stroke-opacity="0.22"/>
    </pattern>
    <!-- Heavier grid every 100px (every 5 cells) for a "section line" feel. -->
    <pattern id="bp-grid-major" x="24" y="24" width="100" height="100" patternUnits="userSpaceOnUse">
      <path d="M 100 0 L 0 0 0 100" fill="none" stroke="#839895" stroke-width="0.75" stroke-opacity="0.32"/>
    </pattern>
  </defs>

  <!-- Paper -->
  <rect width="800" height="390" fill="url(#bp-paper)" rx="4" ry="4"/>

  <!-- Grid (clipped to inside the sheet border) -->
  <rect x="24" y="24" width="752" height="342" fill="url(#bp-grid)"/>
  <rect x="24" y="24" width="752" height="342" fill="url(#bp-grid-major)"/>

  <!-- Sheet border + corner registration marks -->
  <rect x="24" y="24" width="752" height="342" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.52"/>
  <g>
    <line x1="19" y1="24" x2="29" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="19" x2="24" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="24" x2="781" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="19" x2="776" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="19" y1="366" x2="29" y2="366" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="361" x2="24" y2="371" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="366" x2="781" y2="366" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="361" x2="776" y2="371" stroke="#f1ece1" stroke-width="1"/>
  </g>

  <g font-family="ui-monospace, monospace" font-size="10" letter-spacing="2" fill="#a6b7b4">
    <text x="36" y="42">FIG. 01   /   CONTROL LOOP</text>
    <text x="764" y="42" text-anchor="end">@$handle</text>
  </g>
  <g transform="translate(16 63) scale(.8)"><circle cx="480" cy="104" r="67" fill="none" stroke="#53615e" stroke-width="2"/>
<circle cx="480" cy="104" r="39" fill="none" stroke="#53615e" stroke-width="2"/>
<path d="M120 108H257L279 83L296 126L321 108H415M545 108H643L673 94L704 115L724 108H840" fill="none" stroke="#b6c7bf" stroke-width="2.25" stroke-linecap="round"/>
<path d="M120 108V167H840V108M840 108V47H120V108" fill="none" stroke="#53615e" stroke-width="1.6" stroke-dasharray="4 9"/>
<circle cx="120" cy="108" r="7" fill="#171A1C" stroke="#b6c7bf" stroke-width="2"/>
<circle cx="840" cy="108" r="7" fill="#b6c7bf" stroke="none" stroke-width="1"/>
<path d="M21 0 L-3 -6 L-13 -21 L-19 -21 L-14 -6 L-27 -5 L-34 -11 L-38 -11 L-35 0 L-38 11 L-34 11 L-27 5 L-14 6 L-19 21 L-13 21 L-3 6 Z" fill="#f1ece1" transform="translate(480 96) rotate(-90) scale(.94)"/><circle cx="480" cy="104" r="50" fill="none" stroke="#b6c7bf" stroke-opacity=".6" stroke-width="2" stroke-dasharray="18 139"><animateTransform attributeName="transform" type="rotate" from="0 480 104" to="360 480 104" dur="12s" repeatCount="indefinite"/></circle></g>
  <text x="400" y="251" text-anchor="middle" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="27" font-weight="500" letter-spacing="2">$name</text>
  <text x="750" y="330" text-anchor="end" fill="#d0d1d2" fill-opacity=".72" font-family="ui-monospace, monospace" font-size="15" letter-spacing=".7">$title</text>
  <g transform="translate(50 301) scale(.064)" fill="#f1ece1" aria-label="Rakan">
    <path d="M0 0H94V352H372V259H186V0H465V94H279V165H465V446H0Z
             M187 468H280V561H187Z
             M0 655H372V561H465V748H0Z
             M533 0H626V561H533Z
             M692 0H786V748H533V655H692Z"/>
  </g>
</svg>
<!-- sheet -->
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="300" viewBox="0 0 800 300">
  <style>
    .live { animation: livePulse 15s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }
    .scribe { stroke-dasharray: 240; stroke-dashoffset: 240; animation: scribeDraw 15s ease-out infinite; }

    @keyframes livePulse {
      0%, 60%, 100% { opacity: 0.85; }
      70% { opacity: 0.25; }
    }
    @keyframes scribeDraw {
      0% { stroke-dashoffset: 240; }
      32%, 88% { stroke-dashoffset: 0; }
      100% { stroke-dashoffset: 240; }
    }
  </style>
  <defs>
    <linearGradient id="bp-paper-2" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#0b2418" stop-opacity="0.94"/>
      <stop offset="100%" stop-color="#0b2418" stop-opacity="1"/>
    </linearGradient>
    <pattern id="bp-grid-2" x="24" y="24" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.22"/>
    </pattern>
    <pattern id="bp-grid-major-2" x="24" y="24" width="100" height="100" patternUnits="userSpaceOnUse">
      <path d="M 100 0 L 0 0 0 100" fill="none" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.32"/>
    </pattern>
  </defs>

  <rect width="800" height="300" fill="url(#bp-paper-2)" rx="4" ry="4"/>

  <!-- Grid -->
  <rect x="24" y="24" width="752" height="252" fill="url(#bp-grid-2)"/>
  <rect x="24" y="24" width="752" height="252" fill="url(#bp-grid-major-2)"/>

  <!-- Sheet border + corner registration marks -->
  <rect x="24" y="24" width="752" height="252" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
  <g>
    <line x1="19" y1="24" x2="29" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="19" x2="24" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="24" x2="781" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="19" x2="776" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="19" y1="276" x2="29" y2="276" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="271" x2="24" y2="281" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="276" x2="781" y2="276" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="271" x2="776" y2="281" stroke="#f1ece1" stroke-width="1"/>
  </g>

  <!-- Top strip -->
  <text x="36" y="40" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">FIG. 02    BIOGRAPHICAL DATA</text>
  <g transform="translate(764 36)">
    <text text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">SHEET 02 / 05</text>
    <circle class="live" cx="6" cy="-3" r="2" fill="#ffffff" opacity="0.85"/>
  </g>
  <line x1="32" y1="48" x2="768" y2="48" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.4"/>

  <!-- NOTES panel (bio) -->
  <g>
    <rect x="36" y="64" width="432" height="164" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <rect x="48" y="57" width="53" height="14" fill="#0b2418" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <text x="74.5" y="67" text-anchor="middle" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">NOTES</text>
    <g>
      <text x="52" y="92" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1">01</text>
      <text x="80" y="92" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="13" letter-spacing="0.5">$note</text>
    </g>
  </g>

  <!-- PROPERTIES panel (role / org / loc) -->
  <g>
    <rect x="492" y="64" width="272" height="164" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <rect x="504" y="57" width="88" height="14" fill="#0b2418" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <text x="548" y="67" text-anchor="middle" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">PROPERTIES</text>
    <g font-family="ui-monospace, monospace">
      <text x="502" y="85" fill="#7d9fc4" font-size="10" letter-spacing="1.4">ROLE</text>
      <text x="502" y="103" fill="#f1ece1" font-size="12" letter-spacing=".7">$role</text>
    </g>
    <path d="M500 115H756" stroke="#7d9fc4" stroke-opacity=".4" stroke-width=".5"/>
    <g font-family="ui-monospace, monospace">
      <text x="502" y="131" fill="#7d9fc4" font-size="10" letter-spacing="1.4">ORG</text>
      <text x="502" y="149" fill="#f1ece1" font-size="12" letter-spacing=".7">KAU</text>
    </g>
    <path d="M500 161H756" stroke="#7d9fc4" stroke-opacity=".4" stroke-width=".5"/>
    <g font-family="ui-monospace, monospace">
      <text x="502" y="177" fill="#7d9fc4" font-size="10" letter-spacing="1.4">LOC</text>
      <text x="502" y="195" fill="#f1ece1" font-size="12" letter-spacing=".7">$location</text>
    </g>

  </g>

  <!-- Title block -->
  <g>
    <rect x="24" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="32" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DRAWN BY</text>
    <text x="32" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">R.A.</text>
  </g>
  <g>
    <rect x="174" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="182" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DATE</text>
    <text x="182" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">26.12</text>
  </g>
  <g>
    <rect x="324" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="332" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SCALE</text>
    <text x="332" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1:1</text>
  </g>
  <g>
    <rect x="474" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="482" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">REV</text>
    <text x="482" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1.0</text>
  </g>
  <g>
    <rect x="624" y="236" width="152" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="632" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SHEET</text>
    <text x="632" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">02 / 05</text>
  </g>
</svg>
<!-- sheet -->
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="210" viewBox="0 0 800 210">
  <defs>
    <pattern id="bp-skills-grid" x="0" y="0" width="40" height="40" patternUnits="userSpaceOnUse">
      <rect width="40" height="40" fill="#0b2418"/>
      <path d="M 40 0 L 0 0 0 40" fill="none" stroke="#7d9fc4" stroke-width="0.4" stroke-opacity="0.18"/>
    </pattern>
  </defs>

  <!-- Cyanotype paper -->
  <rect width="800" height="210" fill="#0b2418" rx="14" ry="14"/>
  <rect width="800" height="210" fill="url(#bp-skills-grid)" rx="14" ry="14"/>

  <!-- Sheet border + corner registration marks -->
  <rect x="24" y="24" width="752" height="162" fill="none" stroke="#ffffff" stroke-width="1" stroke-opacity="0.35"/>
  <g>
    <line x1="18" y1="24" x2="30" y2="24" stroke="#ffffff" stroke-width="1"/>
    <line x1="24" y1="18" x2="24" y2="30" stroke="#ffffff" stroke-width="1"/>
  </g>
  <g>
    <line x1="770" y1="24" x2="782" y2="24" stroke="#ffffff" stroke-width="1"/>
    <line x1="776" y1="18" x2="776" y2="30" stroke="#ffffff" stroke-width="1"/>
  </g>
  <g>
    <line x1="18" y1="186" x2="30" y2="186" stroke="#ffffff" stroke-width="1"/>
    <line x1="24" y1="180" x2="24" y2="192" stroke="#ffffff" stroke-width="1"/>
  </g>
  <g>
    <line x1="770" y1="186" x2="782" y2="186" stroke="#ffffff" stroke-width="1"/>
    <line x1="776" y1="180" x2="776" y2="192" stroke="#ffffff" stroke-width="1"/>
  </g>

  <!-- Title strip -->
  <line x1="32" y1="52" x2="768" y2="52" stroke="#7d9fc4" stroke-width="0.6" stroke-opacity="0.55"/>
  <text x="38" y="46" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="2.2">PARTS LIST — TOOLS &amp; SKILLS</text>
  <text x="762" y="46" text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.4">SHEET 03 / 05 · QTY $qty</text>

  <!-- BOM table -->
  <g>
    <text x="42" y="82" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">REF</text>
    <text x="72" y="82" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">CORE TOOLS</text>
    <line x1="36" y1="88" x2="391" y2="88" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.55"/>
  </g>
  <g>
    <text x="415" y="82" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">REF</text>
    <text x="445" y="82" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">DEVELOPING</text>
    <line x1="409" y1="88" x2="764" y2="88" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.55"/>
  </g>
  $rows
</svg>
<!-- sheet -->
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="320" viewBox="0 0 800 320">
  <style>
    .live { animation: livePulse 15s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }

    @keyframes livePulse {
      0%, 60%, 100% { opacity: 0.85; }
      70% { opacity: 0.25; }
    }
  </style>
  <defs>
    <linearGradient id="bp-paper-stats" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#0b2418" stop-opacity="0.94"/>
      <stop offset="100%" stop-color="#0b2418" stop-opacity="1"/>
    </linearGradient>
    <pattern id="bp-grid-stats" x="24" y="24" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.22"/>
    </pattern>
    <pattern id="bp-grid-major-stats" x="24" y="24" width="100" height="100" patternUnits="userSpaceOnUse">
      <path d="M 100 0 L 0 0 0 100" fill="none" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.32"/>
    </pattern>
  </defs>

  <rect width="800" height="320" fill="url(#bp-paper-stats)" rx="4" ry="4"/>

  <!-- Grid -->
  <rect x="24" y="24" width="752" height="272" fill="url(#bp-grid-stats)"/>
  <rect x="24" y="24" width="752" height="272" fill="url(#bp-grid-major-stats)"/>

  <!-- Sheet border + corner registration marks -->
  <rect x="24" y="24" width="752" height="272" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
  <g>
    <line x1="19" y1="24" x2="29" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="19" x2="24" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="24" x2="781" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="19" x2="776" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="19" y1="296" x2="29" y2="296" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="291" x2="24" y2="301" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="296" x2="781" y2="296" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="291" x2="776" y2="301" stroke="#f1ece1" stroke-width="1"/>
  </g>

  <!-- Top strip -->
  <text x="36" y="40" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">FIG. 04    GITHUB ACTIVITY  ·  @$github</text>
  <g transform="translate(764 36)">
    <text text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">SHEET 04 / 05</text>
    <circle class="live" cx="6" cy="-3" r="2" fill="#ffffff" opacity="0.85"/>
  </g>
  <line x1="32" y1="48" x2="768" y2="48" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.4"/>

  <!-- ACTIVITY panel -->
  <g>
    <rect x="36" y="64" width="432" height="176" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <rect x="48" y="57" width="74" height="14" fill="#0b2418" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <text x="85" y="67" text-anchor="middle" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">ACTIVITY</text>
    <g>
      <text x="52" y="90" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.4">REPOS</text>
      <text x="148" y="90" text-anchor="end" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="13" font-weight="700" letter-spacing="0.5">$owned_repos</text>
      <text x="420" y="90" text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2" opacity="0.8">OWNED</text>
      <line x1="52" y1="96" x2="436" y2="96" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
    </g>
  <g>
      <text x="52" y="112" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.4">COMMITS</text>
      <text x="148" y="112" text-anchor="end" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="13" font-weight="700" letter-spacing="0.5">$month_commits</text>
      <text x="420" y="112" text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2" opacity="0.8">$month</text>
      <line x1="52" y1="118" x2="436" y2="118" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
    </g>
  <g>
      <text x="52" y="134" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.4">SOCIAL</text>
      <text x="148" y="134" text-anchor="end" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="13" font-weight="700" letter-spacing="0.5">$followers</text>
      <text x="420" y="134" text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2" opacity="0.8">FOLLOWERS</text>
      <line x1="52" y1="140" x2="436" y2="140" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
    </g>
  <g>
      <text x="52" y="156" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.4">SOCIAL</text>
      <text x="148" y="156" text-anchor="end" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="13" font-weight="700" letter-spacing="0.5">$following</text>
      <text x="420" y="156" text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2" opacity="0.8">FOLLOWING</text>
      
    </g>
    <text x="52" y="204" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">LAST 12 MONTHS  ·  $total CONTRIBUTIONS   /   $date</text>
    <rect x="52" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="85.66666666666667" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="119.33333333333334" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="153" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="186.66666666666669" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="220.33333333333337" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="254.00000000000003" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="287.6666666666667" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="321.33333333333337" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="355.00000000000006" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="388.66666666666674" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  <rect x="422.33333333333337" y="210" width="29.666666666666668" height="6" rx="1" fill="#7d9fc4" fill-opacity="0.18"/>
  </g>

  <!-- INTERESTS panel -->
  <g>
    <rect x="492" y="64" width="272" height="176" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <rect x="504" y="57" width="81" height="14" fill="#0b2418" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
    <text x="544.5" y="67" text-anchor="middle" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">INTERESTS</text>
    <g>
      $topics
</g>
  </g>

  <!-- Title block -->
  <g>
    <rect x="24" y="252" width="150" height="44" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="32" y="264" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DRAWN BY</text>
    <text x="32" y="288" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">R.A.</text>
  </g>
  <g>
    <rect x="174" y="252" width="150" height="44" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="182" y="264" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DATE</text>
    <text x="182" y="288" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">26.12</text>
  </g>
  <g>
    <rect x="324" y="252" width="150" height="44" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="332" y="264" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SCALE</text>
    <text x="332" y="288" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1:1</text>
  </g>
  <g>
    <rect x="474" y="252" width="150" height="44" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="482" y="264" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">REV</text>
    <text x="482" y="288" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1.0</text>
  </g>
  <g>
    <rect x="624" y="252" width="152" height="44" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="632" y="264" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SHEET</text>
    <text x="632" y="288" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">04 / 05</text>
  </g>
</svg>
<!-- sheet -->
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="300" viewBox="0 0 800 300">
  <style>
    .live { animation: livePulse 15s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }
    .stamp-pulse { animation: stampGlow 15s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }

    @keyframes livePulse {
      0%, 60%, 100% { opacity: 0.85; }
      70% { opacity: 0.25; }
    }
    @keyframes stampGlow {
      0%, 100% { stroke-opacity: 0.55; }
      50% { stroke-opacity: 0.85; }
    }
  </style>
  <defs>
    <linearGradient id="bp-paper-3" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#0b2418" stop-opacity="0.94"/>
      <stop offset="100%" stop-color="#0b2418" stop-opacity="1"/>
    </linearGradient>
    <pattern id="bp-grid-3" x="24" y="24" width="20" height="20" patternUnits="userSpaceOnUse">
      <path d="M 20 0 L 0 0 0 20" fill="none" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.22"/>
    </pattern>
    <pattern id="bp-grid-major-3" x="24" y="24" width="100" height="100" patternUnits="userSpaceOnUse">
      <path d="M 100 0 L 0 0 0 100" fill="none" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.32"/>
    </pattern>
  </defs>

  <rect width="800" height="300" fill="url(#bp-paper-3)" rx="4" ry="4"/>

  <!-- Grid -->
  <rect x="24" y="24" width="752" height="252" fill="url(#bp-grid-3)"/>
  <rect x="24" y="24" width="752" height="252" fill="url(#bp-grid-major-3)"/>

  <!-- Sheet border + corner registration marks -->
  <rect x="24" y="24" width="752" height="252" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
  <g>
    <line x1="19" y1="24" x2="29" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="19" x2="24" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="24" x2="781" y2="24" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="19" x2="776" y2="29" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="19" y1="276" x2="29" y2="276" stroke="#f1ece1" stroke-width="1"/>
    <line x1="24" y1="271" x2="24" y2="281" stroke="#f1ece1" stroke-width="1"/>
  </g>
  <g>
    <line x1="771" y1="276" x2="781" y2="276" stroke="#f1ece1" stroke-width="1"/>
    <line x1="776" y1="271" x2="776" y2="281" stroke="#f1ece1" stroke-width="1"/>
  </g>

  <!-- Top strip -->
  <text x="36" y="40" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">FIG. 05    REFERENCES</text>
  <g transform="translate(764 36)">
    <text text-anchor="end" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="10" letter-spacing="2">SHEET 05 / 05</text>
    <circle class="live" cx="6" cy="-3" r="2" fill="#ffffff" opacity="0.85"/>
  </g>
  <line x1="32" y1="48" x2="768" y2="48" stroke="#7d9fc4" stroke-width="0.75" stroke-opacity="0.4"/>

  <!-- REVISION HISTORY box -->
  <rect x="36" y="60" width="480" height="56" fill="none" stroke="#f1ece1" stroke-width="1" stroke-opacity="0.7"/>
  <line x1="36" y1="78" x2="516" y2="78" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.5"/>
  <line x1="96" y1="60" x2="96" y2="116" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
  <line x1="186" y1="60" x2="186" y2="116" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
  <line x1="456" y1="60" x2="456" y2="116" stroke="#7d9fc4" stroke-width="0.5" stroke-opacity="0.4"/>
  <text x="46" y="72" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">REV</text>
  <text x="106" y="72" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">DATE</text>
  <text x="196" y="72" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">DESCRIPTION</text>
  <text x="466" y="72" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.4">INIT</text>
  <text x="46" y="92" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="0.8">1.0</text>
      <text x="106" y="92" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="0.8">26.12.26</text>
      <text x="196" y="92" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="0.8">CONTROL LOOP</text>
      <text x="466" y="92" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="0.8">R.A.</text>

  <g font-family="ui-monospace, monospace">
    <text x="46" y="149" fill="#7d9fc4" font-size="10" letter-spacing="1.4">REF. 03   /   WEBSITE</text>
    <path d="M36 159H516" stroke="#7d9fc4" stroke-width=".6" opacity=".55"/>
    <text x="46" y="184" fill="#f1ece1" font-size="13" letter-spacing="1">$site</text>
  </g>
  <!-- APPROVED stamp -->
  <g class="stamp-pulse"><g class="stamp" transform="translate(640 144) rotate(-5)">
    <circle cx="0" cy="0" r="56" fill="none" stroke="#ffffff" stroke-width="2.5" stroke-opacity="0.85"/>
    <circle cx="0" cy="0" r="44" fill="none" stroke="#ffffff" stroke-width="1" stroke-opacity="0.55" stroke-dasharray="3 3"/>
    <text x="0" y="-21" text-anchor="middle" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2" fill="#b3d5bf">STUDENT</text>
    <!-- Center stack: APPROVED, line, rev -->
    <text x="0" y="0" text-anchor="middle" fill="#ffffff" font-family="ui-monospace, monospace" font-size="11" font-weight="700" letter-spacing=".4">@$handle</text>
    <line x1="-30" y1="8" x2="30" y2="8" stroke="#ffffff" stroke-width="1" stroke-opacity="0.7"/>
    <text x="0" y="24" text-anchor="middle" fill="#ffffff" font-family="ui-monospace, monospace" font-size="10" letter-spacing="1.5">REV 1.0</text>
  </g></g>

  <!-- Title block -->
  <g>
    <rect x="24" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="32" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DRAWN BY</text>
    <text x="32" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">R.A.</text>
  </g>
  <g>
    <rect x="174" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="182" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">DATE</text>
    <text x="182" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">26.12</text>
  </g>
  <g>
    <rect x="324" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="332" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SCALE</text>
    <text x="332" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1:1</text>
  </g>
  <g>
    <rect x="474" y="236" width="150" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="482" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">REV</text>
    <text x="482" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">1.0</text>
  </g>
  <g>
    <rect x="624" y="236" width="152" height="40" fill="none" stroke="#7d9fc4" stroke-width="1" stroke-opacity="0.55"/>
    <text x="632" y="248" fill="#7d9fc4" font-family="ui-monospace, monospace" font-size="8" letter-spacing="1.2">SHEET</text>
    <text x="632" y="268" fill="#f1ece1" font-family="ui-monospace, monospace" font-size="11" letter-spacing="1">05 / 05</text>
  </g>

  <!-- ryme.md attribution: small uppercase mono credit inside the bottom-right
       margin, low-opacity so it reads as drafted-on metadata rather than a logo. -->
  <text x="770" y="290" text-anchor="end" fill="#7d9fc4" fill-opacity="0.55" font-family="ui-monospace, monospace" font-size="9" letter-spacing="1.2">DRAFTED ON RYME.MD</text>
</svg>