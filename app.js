import * as THREE from "three";
import { OrbitControls } from "three/addons/OrbitControls.js";
import { STLLoader } from "three/addons/STLLoader.js";

// ============================================================================
// Állapot / Application State
// ============================================================================
const state = {
  catalog: null,
  project: null,
  part: null,
  category: "all",
  query: "",
  activeTab: "viewer",
  filamentColor: "#3b4252",
  wireframe: false,
  showPlate: true,
  autoSpin: false,
  geometryCache: new Map(),
  readmeCache: new Map(),
};

const els = {
  repoSlug: document.getElementById("repo-slug"),
  repoLink: document.getElementById("github-repo-link"),
  footerRepoLink: document.getElementById("footer-repo-link"),
  searchInput: document.getElementById("search-input"),
  projectsStrip: document.getElementById("projects-strip"),
  projectTitle: document.getElementById("project-title"),
  projectSubtitle: document.getElementById("project-subtitle"),
  projectMeta: document.getElementById("project-meta"),
  activePartLabel: document.getElementById("active-part-label"),
  partsList: document.getElementById("parts-list"),
  partsCount: document.getElementById("parts-count"),
  filterPills: document.getElementById("filter-pills"),
  viewerStage: document.getElementById("viewer-stage"),
  viewerCanvas: document.getElementById("viewer-canvas"),
  viewerOverlay: document.getElementById("viewer-overlay"),
  viewerStatus: document.getElementById("viewer-status"),
  viewerHint: document.getElementById("viewer-hint"),
  metricDims: document.getElementById("metric-dims"),
  metricMass: document.getElementById("metric-mass"),
  metricTris: document.getElementById("metric-tris"),
  btnDownload3mf: document.getElementById("btn-download-3mf"),
  btnDownloadStl: document.getElementById("btn-download-stl"),
  btnScadLink: document.getElementById("btn-scad-link"),
  btnPlate: document.getElementById("btn-plate"),
  btnWireframe: document.getElementById("btn-wireframe"),
  btnSpin: document.getElementById("btn-spin"),
  btnReset: document.getElementById("btn-reset"),
  galleryGrid: document.getElementById("gallery-grid"),
  guideBody: document.getElementById("guide-body"),
  lightbox: document.getElementById("lightbox"),
  lightboxImg: document.getElementById("lightbox-img"),
  lightboxCaption: document.getElementById("lightbox-caption"),
  lightboxClose: document.getElementById("lightbox-close"),
};

// ============================================================================
// Three.js Studio STL Viewer
// ============================================================================
let renderer = null;
let scene = null;
let camera = null;
let controls = null;
let currentMesh = null;
let buildPlateGroup = null;
let stlLoader = null;
let webglReady = false;
let loadToken = 0;

function initThree() {
  try {
    renderer = new THREE.WebGLRenderer({
      canvas: els.viewerCanvas,
      antialias: true,
      alpha: true,
    });
    renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));
    renderer.outputColorSpace = THREE.SRGBColorSpace;
    renderer.toneMapping = THREE.ACESFilmicToneMapping;
    renderer.toneMappingExposure = 1.08;
    renderer.shadowMap.enabled = true;
    renderer.shadowMap.type = THREE.PCFSoftShadowMap;

    scene = new THREE.Scene();

    camera = new THREE.PerspectiveCamera(36, 1.5, 0.5, 4000);
    camera.position.set(170, 130, 190);

    controls = new OrbitControls(camera, renderer.domElement);
    controls.enableDamping = true;
    controls.dampingFactor = 0.07;
    controls.minDistance = 25;
    controls.maxDistance = 1100;
    controls.maxPolarAngle = Math.PI * 0.92;
    controls.addEventListener("start", () => {
      els.viewerHint.classList.add("is-hidden");
    });

    // Studio three-point + hemisphere lighting
    const hemi = new THREE.HemisphereLight(0xfffdf8, 0xc9c2b6, 0.95);
    scene.add(hemi);

    const keyLight = new THREE.DirectionalLight(0xfff8ee, 1.45);
    keyLight.position.set(190, 290, 160);
    keyLight.castShadow = true;
    keyLight.shadow.mapSize.set(1024, 1024);
    keyLight.shadow.camera.near = 20;
    keyLight.shadow.camera.far = 900;
    const d = 180;
    keyLight.shadow.camera.left = -d;
    keyLight.shadow.camera.right = d;
    keyLight.shadow.camera.top = d;
    keyLight.shadow.camera.bottom = -d;
    keyLight.shadow.bias = -0.0005;
    scene.add(keyLight);

    const rimLight = new THREE.DirectionalLight(0xdce8f8, 0.65);
    rimLight.position.set(-200, 120, -180);
    scene.add(rimLight);

    // Calibrated 250 x 250 mm build plate
    buildPlateGroup = createBuildPlate(250);
    scene.add(buildPlateGroup);

    stlLoader = new STLLoader();
    webglReady = true;

    const resize = () => {
      const rect = els.viewerStage.getBoundingClientRect();
      if (rect.width < 10 || rect.height < 10) return;
      camera.aspect = rect.width / rect.height;
      camera.updateProjectionMatrix();
      renderer.setSize(rect.width, rect.height, false);
    };
    new ResizeObserver(resize).observe(els.viewerStage);
    resize();

    const animate = () => {
      requestAnimationFrame(animate);
      controls.autoRotate = state.autoSpin;
      controls.autoRotateSpeed = 1.6;
      controls.update();
      renderer.render(scene, camera);
    };
    animate();
  } catch (err) {
    console.warn("WebGL nem elérhető:", err);
    webglReady = false;
    setOverlay(true, "WebGL nem támogatott — nézd meg az Előnézeti képek fület.");
  }
}

function createBuildPlate(sizeMm) {
  const group = new THREE.Group();

  // Subtle matte bed sheet
  const bedGeo = new THREE.PlaneGeometry(sizeMm, sizeMm);
  bedGeo.rotateX(-Math.PI / 2);
  const bedMat = new THREE.MeshStandardMaterial({
    color: 0xe2dcd2,
    roughness: 0.92,
    metalness: 0.02,
    polygonOffset: true,
    polygonOffsetFactor: 2,
    polygonOffsetUnits: 2,
  });
  const bed = new THREE.Mesh(bedGeo, bedMat);
  bed.receiveShadow = true;
  bed.position.y = -0.08;
  group.add(bed);

  // Subtle 10mm minor grid & 50mm major grid
  const minorGrid = new THREE.GridHelper(sizeMm, sizeMm / 10, 0xc3bbb0, 0xd4cdc2);
  minorGrid.position.y = -0.02;
  group.add(minorGrid);

  const majorGrid = new THREE.GridHelper(sizeMm, sizeMm / 50, 0xa89f92, 0xb8b0a3);
  majorGrid.position.y = 0.0;
  group.add(majorGrid);

  // Clean outer border frame
  const half = sizeMm / 2;
  const borderPts = [
    new THREE.Vector3(-half, 0.05, -half),
    new THREE.Vector3(half, 0.05, -half),
    new THREE.Vector3(half, 0.05, half),
    new THREE.Vector3(-half, 0.05, half),
    new THREE.Vector3(-half, 0.05, -half),
  ];
  const borderGeo = new THREE.BufferGeometry().setFromPoints(borderPts);
  const borderLine = new THREE.Line(
    borderGeo,
    new THREE.LineBasicMaterial({ color: 0x8f8679 })
  );
  group.add(borderLine);

  return group;
}

function setOverlay(visible, text = "") {
  if (text) els.viewerStatus.textContent = text;
  els.viewerOverlay.classList.toggle("is-visible", visible);
}

function frameObject(object3D) {
  const box = new THREE.Box3().setFromObject(object3D);
  const size = new THREE.Vector3();
  const center = new THREE.Vector3();
  box.getSize(size);
  box.getCenter(center);

  const maxDim = Math.max(size.x, size.y, size.z, 25);
  const fovRad = (camera.fov * Math.PI) / 180;
  const dist = (maxDim / (2 * Math.tan(fovRad / 2))) * 1.48;

  controls.target.copy(center);
  camera.position.set(
    center.x + dist * 0.62,
    center.y + dist * 0.52,
    center.z + dist * 0.72
  );
  camera.near = Math.max(0.2, dist / 200);
  camera.far = Math.max(2000, dist * 12);
  camera.updateProjectionMatrix();
  controls.update();
}

async function loadPartIntoViewer(part) {
  if (!webglReady || !part) return;
  const token = ++loadToken;
  setOverlay(true, `Betöltés: ${part.label}…`);

  try {
    let geometry = state.geometryCache.get(part.stl);
    if (!geometry) {
      geometry = await new Promise((resolve, reject) => {
        stlLoader.load(`./${part.stl}`, resolve, undefined, reject);
      });
      // Convert Z-up STL to Y-up Three.js studio coordinates and sit flat on Y = 0
      geometry.rotateX(-Math.PI / 2);
      geometry.computeBoundingBox();
      const bb = geometry.boundingBox;
      const cx = (bb.min.x + bb.max.x) / 2;
      const cz = (bb.min.z + bb.max.z) / 2;
      geometry.translate(-cx, -bb.min.y, -cz);
      geometry.computeVertexNormals();
      state.geometryCache.set(part.stl, geometry);
    }

    if (token !== loadToken) return;

    if (currentMesh) {
      scene.remove(currentMesh);
      currentMesh.material.dispose();
      currentMesh = null;
    }

    const material = new THREE.MeshStandardMaterial({
      color: new THREE.Color(state.filamentColor),
      roughness: 0.48,
      metalness: 0.06,
      wireframe: state.wireframe,
    });

    currentMesh = new THREE.Mesh(geometry, material);
    currentMesh.castShadow = true;
    currentMesh.receiveShadow = true;
    scene.add(currentMesh);

    frameObject(currentMesh);
    setOverlay(false);
  } catch (err) {
    console.error("STL betöltési hiba:", err);
    if (token === loadToken) {
      if (currentMesh) {
        scene.remove(currentMesh);
        currentMesh.material.dispose();
        currentMesh = null;
      }
      setOverlay(true, "Nem sikerült betölteni az STL fájlt.");
    }
  }
}

// ============================================================================
// Formatting & Markdown Helper
// ============================================================================
function formatBytes(bytes) {
  if (!bytes) return "";
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(0)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(2)} MB`;
}

function escapeHtml(str) {
  return str
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function renderMarkdown(md, baseDir) {
  const lines = md.replace(/\r\n/g, "\n").split("\n");
  let html = "";
  let inCode = false;
  let inList = null; // "ul" | "ol"
  let tableRows = [];

  const flushList = () => {
    if (inList) {
      html += `</${inList}>`;
      inList = null;
    }
  };

  const inline = (text) => {
    let s = escapeHtml(text);
    // Images ![alt](path)
    s = s.replace(/!\[([^\]]*)\]\(([^)]+)\)/g, (_, alt, src) => {
      const url = /^https?:\/\//.test(src) ? src : `./${baseDir}/${src}`;
      return `<img src="${url}" alt="${alt}" loading="lazy" />`;
    });
    // Links [label](url)
    s = s.replace(/\[([^\]]+)\]\(([^)]+)\)/g, (_, label, href) => {
      const url = /^https?:\/\//.test(href) ? href : `./${baseDir}/${href}`;
      return `<a href="${url}" target="_blank" rel="noopener noreferrer">${label}</a>`;
    });
    // Inline code
    s = s.replace(/`([^`]+)`/g, "<code>$1</code>");
    // Bold
    s = s.replace(/\*\*([^*]+)\*\*/g, "<strong>$1</strong>");
    return s;
  };

  const flushTable = () => {
    if (!tableRows.length) return;
    const [header, ...body] = tableRows;
    const cols = (row) =>
      row
        .trim()
        .replace(/^\||\|$/g, "")
        .split("|")
        .map((c) => c.trim());
    const ths = cols(header)
      .map((c) => `<th>${inline(c)}</th>`)
      .join("");
    const trs = body
      .filter((r) => !/^\|?[\s:-]+(\|[\s:-]+)+\|?$/.test(r.trim()))
      .map(
        (r) =>
          `<tr>${cols(r)
            .map((c) => `<td>${inline(c)}</td>`)
            .join("")}</tr>`
      )
      .join("");
    html += `<table><thead><tr>${ths}</tr></thead><tbody>${trs}</tbody></table>`;
    tableRows = [];
  };

  for (const raw of lines) {
    const line = raw;
    if (line.trim().startsWith("```")) {
      flushList();
      flushTable();
      if (!inCode) {
        inCode = true;
        html += "<pre><code>";
      } else {
        inCode = false;
        html += "</code></pre>";
      }
      continue;
    }
    if (inCode) {
      html += `${escapeHtml(line)}\n`;
      continue;
    }

    if (line.trim().startsWith("|") && line.trim().endsWith("|")) {
      flushList();
      tableRows.push(line);
      continue;
    } else {
      flushTable();
    }

    if (!line.trim()) {
      flushList();
      continue;
    }

    if (/^---+$/.test(line.trim())) {
      flushList();
      continue;
    }

    const heading = line.match(/^(#{1,3})\s+(.*)$/);
    if (heading) {
      flushList();
      const lvl = heading[1].length;
      html += `<h${lvl}>${inline(heading[2])}</h${lvl}>`;
      continue;
    }

    const ul = line.match(/^\s*[-*]\s+(.*)$/);
    if (ul) {
      if (inList !== "ul") {
        flushList();
        inList = "ul";
        html += "<ul>";
      }
      html += `<li>${inline(ul[1])}</li>`;
      continue;
    }

    const ol = line.match(/^\s*\d+\.\s+(.*)$/);
    if (ol) {
      if (inList !== "ol") {
        flushList();
        inList = "ol";
        html += "<ol>";
      }
      html += `<li>${inline(ol[1])}</li>`;
      continue;
    }

    flushList();
    html += `<p>${inline(line)}</p>`;
  }

  flushList();
  flushTable();
  if (inCode) html += "</code></pre>";
  return html;
}

// ============================================================================
// UI Rendering
// ============================================================================
function renderProjectsStrip() {
  const projects = state.catalog.projects;
  els.projectsStrip.innerHTML = "";

  // Hide strip if there's only 1 project? Keep visible as a clean compact summary strip
  // so adding future projects automatically populates the selector.
  for (const proj of projects) {
    const btn = document.createElement("button");
    btn.type = "button";
    btn.className = `project-pill${proj.id === state.project.id ? " is-active" : ""}`;
    btn.dataset.projectId = proj.id;
    btn.innerHTML = `
      ${proj.thumbnail ? `<img class="project-thumb" src="./${proj.thumbnail}" alt="" />` : ""}
      <span class="project-pill-body">
        <span class="project-pill-title">${escapeHtml(proj.title)}</span>
        <span class="project-pill-meta">${proj.parts.length} nyomtatható fájl · ${escapeHtml(proj.material)}</span>
      </span>
    `;
    btn.addEventListener("click", () => selectProject(proj.id));
    els.projectsStrip.appendChild(btn);
  }
}

function renderProjectHeader() {
  const p = state.project;
  els.projectTitle.textContent = p.title;
  els.projectSubtitle.textContent = p.subtitle;

  const chips = [
    `Anyag: ${p.material}`,
    `Fúvóka: ${p.nozzle}`,
    `Réteg: ${p.layerHeight}`,
    `Támasz: ${p.supports}`,
  ];
  els.projectMeta.innerHTML = chips
    .map((c) => `<span class="meta-chip">${escapeHtml(c)}</span>`)
    .join("");

  if (p.scad) {
    els.btnScadLink.href = `${state.catalog.repoUrl}/blob/main/${p.scad}`;
    els.btnScadLink.style.display = "inline-flex";
  } else {
    els.btnScadLink.style.display = "none";
  }
}

function getFilteredParts() {
  const q = state.query.trim().toLowerCase();
  return state.project.parts.filter((part) => {
    if (state.category !== "all" && part.category !== state.category) return false;
    if (!q) return true;
    const hay = `${part.id} ${part.label} ${part.note} ${part.qty}`.toLowerCase();
    return hay.includes(q);
  });
}

function renderPartsList() {
  const parts = getFilteredParts();
  els.partsCount.textContent = `${parts.length} / ${state.project.parts.length} db`;
  els.partsList.innerHTML = "";

  if (!parts.length) {
    els.partsList.innerHTML = `<li class="empty-state">Nincs a szűrésnek megfelelő alkatrész.</li>`;
    return;
  }

  for (const part of parts) {
    const li = document.createElement("li");
    li.className = `part-row${state.part && state.part.id === part.id ? " is-active" : ""}`;
    li.dataset.partId = part.id;
    li.setAttribute("role", "button");
    li.tabIndex = 0;

    const dims = `${part.size[0].toFixed(1)} × ${part.size[1].toFixed(1)} × ${part.size[2].toFixed(1)} mm`;
    li.innerHTML = `
      <div class="part-info">
        <div class="part-title-line">
          <span class="part-name">${escapeHtml(part.label)}</span>
          <span class="part-qty">${escapeHtml(part.qty)}</span>
        </div>
        ${part.note ? `<div class="part-note">${escapeHtml(part.note)}</div>` : ""}
        <div class="part-dims">${dims} · ~${part.estGramsPla} g PLA</div>
      </div>
      <div class="part-dl">
        ${
          part.threemf
            ? `<a class="dl-chip" href="./${part.threemf}" download title="3MF letöltése (${formatBytes(part.threemfBytes)})">3MF</a>`
            : ""
        }
        <a class="dl-chip" href="./${part.stl}" download title="STL letöltése (${formatBytes(part.stlBytes)})">STL</a>
      </div>
    `;

    li.addEventListener("click", (e) => {
      if (e.target.closest("a.dl-chip")) return;
      selectPart(part.id);
      if (state.activeTab !== "viewer") switchTab("viewer");
    });
    li.addEventListener("keydown", (e) => {
      if (e.key === "Enter" || e.key === " ") {
        e.preventDefault();
        selectPart(part.id);
        if (state.activeTab !== "viewer") switchTab("viewer");
      }
    });

    els.partsList.appendChild(li);
  }
}

function renderActivePartSpecs() {
  const part = state.part;
  if (!part) return;
  els.activePartLabel.textContent = `${part.id}.stl`;
  els.metricDims.textContent = `${part.size[0].toFixed(1)} × ${part.size[1].toFixed(1)} × ${part.size[2].toFixed(1)} mm`;
  els.metricMass.textContent = `~${part.estGramsPla} g (${part.volumeCm3} cm³)`;
  els.metricTris.textContent = part.triangles.toLocaleString("hu-HU");

  els.btnDownloadStl.href = `./${part.stl}`;
  els.btnDownloadStl.setAttribute("download", `${part.id}.stl`);
  els.btnDownloadStl.querySelector("span").textContent = `STL (${formatBytes(part.stlBytes)})`;

  if (part.threemf) {
    els.btnDownload3mf.href = `./${part.threemf}`;
    els.btnDownload3mf.setAttribute("download", `${part.id}.3mf`);
    els.btnDownload3mf.querySelector("span").textContent = `3MF (${formatBytes(part.threemfBytes)})`;
    els.btnDownload3mf.style.display = "inline-flex";
  } else {
    els.btnDownload3mf.style.display = "none";
  }
}

function renderGallery() {
  const previews = state.project.previews || [];
  els.galleryGrid.innerHTML = "";
  if (!previews.length) {
    els.galleryGrid.innerHTML = `<div class="empty-state">Ehhez a projekthez még nincs renderelt előnézeti kép.</div>`;
    return;
  }

  for (const item of previews) {
    const fig = document.createElement("figure");
    fig.className = "gallery-item";
    fig.innerHTML = `
      <img src="./${item.path}" alt="${escapeHtml(item.caption)}" loading="lazy" />
      <figcaption>${escapeHtml(item.caption)}</figcaption>
    `;
    fig.addEventListener("click", () => openLightbox(`./${item.path}`, item.caption));
    els.galleryGrid.appendChild(fig);
  }
}

async function renderGuide() {
  const proj = state.project;
  if (!proj.readme) {
    els.guideBody.innerHTML = `<p>Nincs csatolt README dokumentáció ehhez a projekthez.</p>`;
    return;
  }
  if (state.readmeCache.has(proj.readme)) {
    els.guideBody.innerHTML = state.readmeCache.get(proj.readme);
    return;
  }
  els.guideBody.innerHTML = `<p>Útmutató betöltése…</p>`;
  try {
    const res = await fetch(`./${proj.readme}`);
    if (!res.ok) throw new Error(res.statusText);
    const md = await res.text();
    const html = renderMarkdown(md, proj.id);
    state.readmeCache.set(proj.readme, html);
    els.guideBody.innerHTML = html;
  } catch (err) {
    els.guideBody.innerHTML = `<p>Nem sikerült betölteni a README.md fájlt.</p>`;
  }
}

// ============================================================================
// Selection & Navigation
// ============================================================================
function selectProject(projectId, requestedPartId = null) {
  const proj = state.catalog.projects.find((p) => p.id === projectId) || state.catalog.projects[0];
  if (!proj) return;
  state.project = proj;
  state.category = "all";
  updateFilterButtons();
  renderProjectsStrip();
  renderProjectHeader();
  renderGallery();
  renderGuide();

  const partId =
    (requestedPartId && proj.parts.some((p) => p.id === requestedPartId) && requestedPartId) ||
    proj.defaultPart ||
    proj.parts[0]?.id;
  selectPart(partId);
}

function selectPart(partId) {
  const part = state.project.parts.find((p) => p.id === partId) || state.project.parts[0];
  if (!part) return;
  state.part = part;

  // Update URL hash quietly for shareable deep links
  const targetHash = `#${state.project.id}/${part.id}`;
  if (window.location.hash !== targetHash) {
    history.replaceState(null, "", targetHash);
  }

  renderPartsList();
  renderActivePartSpecs();
  loadPartIntoViewer(part);
}

function switchTab(tabName) {
  state.activeTab = tabName;
  document.querySelectorAll(".tab-btn").forEach((btn) => {
    const active = btn.dataset.tab === tabName;
    btn.classList.toggle("is-active", active);
    btn.setAttribute("aria-selected", active ? "true" : "false");
  });
  document.getElementById("pane-viewer").classList.toggle("is-active", tabName === "viewer");
  document.getElementById("pane-gallery").classList.toggle("is-active", tabName === "gallery");
  document.getElementById("pane-guide").classList.toggle("is-active", tabName === "guide");
}

function updateFilterButtons() {
  els.filterPills.querySelectorAll(".filter-btn").forEach((btn) => {
    btn.classList.toggle("is-active", btn.dataset.cat === state.category);
  });
}

function openLightbox(src, caption) {
  els.lightboxImg.src = src;
  els.lightboxImg.alt = caption;
  els.lightboxCaption.textContent = caption;
  els.lightbox.classList.add("is-open");
}

function closeLightbox() {
  els.lightbox.classList.remove("is-open");
}

// ============================================================================
// Event Wiring & Bootstrap
// ============================================================================
function wireEvents() {
  document.querySelectorAll(".tab-btn").forEach((btn) => {
    btn.addEventListener("click", () => switchTab(btn.dataset.tab));
  });

  els.filterPills.addEventListener("click", (e) => {
    const btn = e.target.closest(".filter-btn");
    if (!btn) return;
    state.category = btn.dataset.cat;
    updateFilterButtons();
    renderPartsList();
  });

  els.searchInput.addEventListener("input", (e) => {
    state.query = e.target.value;
    renderPartsList();
  });

  // Filament swatches
  document.querySelectorAll(".swatch-btn").forEach((btn) => {
    btn.addEventListener("click", () => {
      state.filamentColor = btn.dataset.color;
      document.querySelectorAll(".swatch-btn").forEach((b) => b.classList.toggle("is-active", b === btn));
      if (currentMesh) {
        currentMesh.material.color.set(state.filamentColor);
      }
    });
  });

  els.btnPlate.addEventListener("click", () => {
    state.showPlate = !state.showPlate;
    els.btnPlate.classList.toggle("is-active", state.showPlate);
    if (buildPlateGroup) buildPlateGroup.visible = state.showPlate;
  });

  els.btnWireframe.addEventListener("click", () => {
    state.wireframe = !state.wireframe;
    els.btnWireframe.classList.toggle("is-active", state.wireframe);
    if (currentMesh) currentMesh.material.wireframe = state.wireframe;
  });

  els.btnSpin.addEventListener("click", () => {
    state.autoSpin = !state.autoSpin;
    els.btnSpin.classList.toggle("is-active", state.autoSpin);
  });

  els.btnReset.addEventListener("click", () => {
    if (currentMesh) frameObject(currentMesh);
  });

  els.lightboxClose.addEventListener("click", closeLightbox);
  els.lightbox.addEventListener("click", (e) => {
    if (e.target === els.lightbox) closeLightbox();
  });
  window.addEventListener("keydown", (e) => {
    if (e.key === "Escape") closeLightbox();
  });
}

async function bootstrap() {
  wireEvents();
  initThree();

  try {
    const res = await fetch("./catalog.json");
    if (!res.ok) throw new Error(`HTTP ${res.status}`);
    state.catalog = await res.json();

    els.repoSlug.textContent = state.catalog.repo;
    els.repoLink.href = state.catalog.repoUrl;
    els.footerRepoLink.href = state.catalog.repoUrl;
    els.footerRepoLink.textContent = state.catalog.repo;

    // Parse optional deep-link hash: #projectId/partId
    const hash = window.location.hash.replace(/^#/, "");
    const [hashProj, hashPart] = hash ? hash.split("/") : [];

    selectProject(hashProj || state.catalog.projects[0]?.id, hashPart || null);
  } catch (err) {
    console.error("catalog.json betöltési hiba:", err);
    els.projectTitle.textContent = "Nem sikerült betölteni a katalógust";
    setOverlay(true, "Hiba a catalog.json betöltésekor.");
  }
}

bootstrap();
