/* Tất cả Proxy — 3 danh mục cha + toàn bộ danh mục con (leaf CSV) */
/* productTypeLabels / GENERIC_CAT: js/category-labels.js */

const SHARED_INTRO_HTML = `
  <h2>Proxy là gì?</h2>
  <p>Proxy là máy chủ trung gian để kết nối của bạn đi ra bằng một địa chỉ IP khác. Vua Proxy bán proxy dân cư, proxy datacenter và gói nhiều IP theo quốc gia, hỗ trợ HTTP và SOCKS5.</p>
  <h2>Cách chọn gói</h2>
  <p>Chọn quốc gia trước, rồi chọn loại IP: dân cư khi cần IP nhà mạng, datacenter khi cần tốc độ và chi phí thấp hơn. Mỗi gói ghi rõ số ngày, số IP và điều kiện bảo hành. Đọc mô tả trước khi đặt đơn.</p>
  <p>Sau khi thanh toán, hệ thống giao host, port, username và password vào đơn hàng. Hỗ trợ qua chat trên website và email <a href="mailto:support@vuaproxy.cloud">support@vuaproxy.cloud</a>, trong giờ 08:00–22:00.</p>
`;

const CATEGORY_INTROS = {
  "proxy-datacenter": `
    <h2>Proxy Datacenter dùng khi nào?</h2>
    <p>Proxy Datacenter lấy IP từ máy chủ tại trung tâm dữ liệu. Loại này phù hợp khi bạn cần nhiều IP, tốc độ ổn định và chi phí thấp hơn proxy dân cư: kiểm tra website theo quốc gia, chạy tool tự động, thu thập dữ liệu công khai hoặc kiểm thử giá và nội dung.</p>
    <p>Một số nền tảng nhận ra IP máy chủ dễ hơn IP nhà mạng. Nếu bạn đăng nhập tài khoản quan trọng, chạy ads hoặc nuôi nick dài ngày, hãy xem thêm <a href="/tat-ca-san-pham/proxy/proxy-dan-cu">proxy dân cư</a> và bài <a href="/chia-se/proxy-dan-cu-va-datacenter-khac-nhau-the-nao">so sánh dân cư với datacenter</a>.</p>
    <h2>Cách mua trên trang này</h2>
    <p>Lọc gói theo quốc gia, chọn dùng chung hoặc dùng riêng nếu gói có hai lựa chọn, rồi chọn số ngày và giao thức HTTP hoặc SOCKS5. Giá niêm yết nằm trên từng thẻ sản phẩm. Sau thanh toán, thông tin proxy được giao vào đơn hàng.</p>
    <p>Trước khi gắn IP vào việc chính, kiểm tra đúng quốc gia và kết nối theo <a href="/chia-se/meo-kiem-tra-ip-proxy-sach-truoc-khi-dung">checklist kiểm tra IP</a>. Cần hỗ trợ thì chat trên website hoặc gửi email, trong giờ 08:00–22:00.</p>
  `,
  "proxy-dan-cu": `
    <h2>Proxy dân cư dùng khi nào?</h2>
    <p>Proxy dân cư dùng IP gắn với nhà mạng. Loại này phù hợp khi hồ sơ trình duyệt cần trông giống người dùng thật tại đúng quốc gia: đăng nhập tài khoản, chạy ads, hoặc giữ phiên làm việc dài ngày.</p>
    <p>Giá thường cao hơn datacenter, và tốc độ phụ thuộc tuyến mạng. Nếu việc của bạn là tool kỹ thuật, kiểm thử hàng loạt hoặc tải lớn mà không bắt buộc IP nhà mạng, <a href="/tat-ca-san-pham/proxy/proxy-datacenter">proxy datacenter</a> thường tiết kiệm hơn. Xem thêm <a href="/chia-se/proxy-dan-cu-va-datacenter-khac-nhau-the-nao">bài so sánh hai loại</a>.</p>
    <h2>Cách mua trên trang này</h2>
    <p>Chọn quốc gia trên từng gói, đối chiếu số IP và thời hạn, rồi thanh toán trên website. Nên mua ít IP để kiểm tra trước khi tăng số lượng. Hướng dẫn nhận hàng nằm ở <a href="/chia-se/huong-dan-mua-proxy-tren-vuaproxy">bài mua proxy trong 3 bước</a>.</p>
  `,
  "proxy-dan-cu-viet-nam": `
    <h2>Proxy dân cư Việt Nam</h2>
    <p>Nhóm này gom các gói proxy dân cư có IP Việt Nam. Dùng khi bạn cần xem giá, nội dung hoặc chạy tài khoản theo thị trường trong nước, với múi giờ và ngôn ngữ khớp người dùng tại Việt Nam.</p>
    <p>Nếu chỉ cần IP máy chủ tại Việt Nam cho tool hoặc kiểm thử, xem gói datacenter trên <a href="/tat-ca-khu-vuc/proxy-viet-nam">trang Proxy Việt Nam</a>. Với tài khoản quan trọng, ưu tiên IP tĩnh và không đổi proxy giữa phiên đăng nhập.</p>
    <h2>Cách mua trên trang này</h2>
    <p>Chọn gói theo số IP và số ngày, thanh toán trên website, rồi nhận host, port, username và password trong đơn hàng. Kiểm tra IP ra đúng Việt Nam trước khi đăng nhập. Hỗ trợ trong giờ 08:00–22:00.</p>
  `,
  "luna-proxy": `
    <h2>Gói Luna proxy</h2>
    <p>Danh mục Luna proxy gom các gói đang gắn nhãn này trên Vua Proxy. Đọc mô tả từng gói để biết quốc gia, số IP, thời hạn và giao thức trước khi đặt.</p>
    <p>Sau thanh toán, thông tin kết nối nằm trong đơn hàng. Chọn đúng HTTP hoặc SOCKS5 theo tool bạn dùng — xem <a href="/chia-se/huong-dan-dung-proxy-http-socks5">HTTP và SOCKS5</a>. Nếu gói lỗi thuộc phạm vi bảo hành, mở đơn và chat hỗ trợ trong giờ 08:00–22:00.</p>
  `,
  "9proxy": `
    <h2>Gói 9Proxy</h2>
    <p>Danh mục 9Proxy gom các gói đang gắn nhãn này trên Vua Proxy. Mỗi thẻ sản phẩm ghi quốc gia, giá và thời hạn. Đọc mô tả trước khi thanh toán vì điều kiện bảo hành theo từng gói.</p>
    <p>Nhận proxy trong đơn hàng sau khi thanh toán thành công, rồi kiểm tra kết nối trước khi dùng cho tài khoản chính. Hướng dẫn cấu hình nằm ở <a href="/chia-se/huong-dan-gan-proxy-vao-trinh-duyet-antidetect">bài gắn proxy vào antidetect</a>.</p>
  `
};

const SHARED_FAQS = [
  { q: "Cách đặt proxy trên Vua Proxy như thế nào?", a: "Chọn quốc gia, chọn gói, số ngày, số lượng và giao thức, rồi thanh toán trên trang. Sau khi thanh toán thành công, theo dõi đơn hàng để nhận thông tin proxy." },
  { q: "Sau khi thanh toán bao lâu thì nhận được proxy?", a: "Hệ thống giao tự động trong khoảng 1 phút sau khi thanh toán thành công." },
  { q: "Proxy có lỗi thì phải làm sao?", a: "Mở đơn hàng và liên hệ hỗ trợ Vua Proxy kèm ảnh chụp lỗi để được xử lý theo chính sách bảo hành." },
  { q: "Bảo hành được tính thế nào?", a: "Bảo hành trong thời hạn gói đã mua, theo điều kiện của từng loại gói." },
  { q: "Có thể hủy đơn hoặc hoàn tiền không?", a: "Tùy trạng thái đơn. Xem chính sách Bảo hành và hoàn tiền, hoặc liên hệ hỗ trợ." }
];

function leafIntro(title, slug){
  if(slug && CATEGORY_INTROS[slug]) return CATEGORY_INTROS[slug];
  return `
      <h2>${title}</h2>
      <p>Các gói thuộc nhóm <strong>${title}</strong> tại Vua Proxy, giao tự động, hỗ trợ HTTP và SOCKS5.</p>
      <p>Mỗi gói có giá và điều kiện bảo hành riêng. Đọc mô tả trước khi đặt đơn.</p>
    `;
}

function parentIntro(title, note, slug){
  if(slug && CATEGORY_INTROS[slug]) return CATEGORY_INTROS[slug];
  return `
      <h2>${title}</h2>
      <p>${note || `Danh mục ${title} tại Vua Proxy gom các gói proxy liên quan để bạn lọc nhanh theo nhu cầu.`}</p>
      <p>Chọn danh mục con bên trái hoặc xem toàn bộ gói trong nhóm này.</p>
    `;
}

function buildLeafCounts(){
  const counts = new Map();
  for(const p of RAW_PRODUCTS){
    const seen = new Set();
    for(const label of productTypeLabels(p)){
      const key = label.toLowerCase();
      if(seen.has(key)) continue;
      seen.add(key);
      const cur = counts.get(key) || { title: label, count: 0 };
      cur.count += 1;
      if(label.length < cur.title.length) cur.title = label;
      counts.set(key, cur);
    }
  }
  return counts;
}

/* cats của sản phẩm là mã (dc-single, us…) nên lọc 3 nhóm proxy theo tên */
const PROXY_LEAF_MATCH = {
  "proxy-datacenter": p => /datacenter/i.test(p.name),
  "proxy-dan-cu": p => /dân cư/i.test(p.name),
  "proxy-dan-cu-viet-nam": p => /dân cư/i.test(p.name) && p.countryCode === "vn"
};

function buildCatalog(){
  const counts = buildLeafCounts();
  const tax = (typeof CATEGORY_TAXONOMY !== "undefined" && CATEGORY_TAXONOMY.parents) || [];
  const catalogBySlug = new Map();
  const navTree = [];
  const claimedKeys = new Set();

  const all = {
    slug: "all",
    kind: "all",
    title: "Tất cả Proxy",
    match: () => true,
    count: RAW_PRODUCTS.length,
    introHtml: SHARED_INTRO_HTML,
    faqs: SHARED_FAQS
  };
  catalogBySlug.set("all", all);

  // Tránh trùng slug cha/con (game, khoa-hoc…)
  const CHILD_SLUG_ALIASES = {
    "game::game": "tai-khoan-game",
    "khoa-hoc::khoa-hoc": "khoa-hoc-tong-hop"
  };

  const parentDrafts = tax.map(parent => {
    const childEntries = [];
    const childKeys = new Set();

    for(const child of parent.children){
      const key = child.title.toLowerCase();
      const info = counts.get(key);
      const title = info ? info.title : child.title;
      let slug = child.slug || slugify(title) || key.replace(/\s+/g, "-");
      const alias = CHILD_SLUG_ALIASES[`${parent.slug}::${slug}`];
      if(alias) slug = alias;
      if(slug === parent.slug) slug = `${slug}-con`;

      claimedKeys.add(key);
      childKeys.add(key);

      const byName = PROXY_LEAF_MATCH[slug];
      const count = byName ? RAW_PRODUCTS.filter(byName).length : (info ? info.count : 0);
      const entry = {
        slug,
        kind: "child",
        parentSlug: parent.slug,
        parentTitle: parent.title,
        title,
        count,
        match: byName || (p => productTypeLabels(p).some(l => l.toLowerCase() === key)),
        introHtml: leafIntro(title, slug),
        faqs: SHARED_FAQS
      };
      childEntries.push(entry);
    }

    return { parent, childEntries, childKeys };
  });

  // Leaf CSV chưa nằm trong taxonomy → bổ sung vào cha Tài khoản & Công cụ AI
  const aiDraft = parentDrafts.find(d => d.parent.slug === "tai-khoan-cong-cu-ai");
  if(aiDraft){
    for(const [key, info] of counts.entries()){
      if(claimedKeys.has(key)) continue;
      claimedKeys.add(key);
      aiDraft.childKeys.add(key);
      let slug = slugify(info.title) || key.replace(/\s+/g, "-");
      if(slug === aiDraft.parent.slug) slug = `${slug}-con`;
      aiDraft.childEntries.push({
        slug,
        kind: "child",
        parentSlug: aiDraft.parent.slug,
        parentTitle: aiDraft.parent.title,
        title: info.title,
        count: info.count,
        match: p => productTypeLabels(p).some(l => l.toLowerCase() === key),
        introHtml: leafIntro(info.title, slug),
        faqs: SHARED_FAQS
      });
    }
  }

  for(const draft of parentDrafts){
    const { parent, childEntries, childKeys } = draft;
    childEntries.sort((a, b) => b.count - a.count || a.title.localeCompare(b.title, "vi"));

    for(const entry of childEntries){
      if(!catalogBySlug.has(entry.slug)) catalogBySlug.set(entry.slug, entry);
    }

    const inParent = p => parent.slug === "proxy" ||
      productTypeLabels(p).some(l => childKeys.has(l.toLowerCase()));

    const parentEntry = {
      slug: parent.slug,
      kind: "parent",
      title: parent.title,
      seoTitle: parent.seoTitle,
      count: RAW_PRODUCTS.filter(inParent).length,
      match: inParent,
      introHtml: parentIntro(parent.title, parent.note, parent.slug),
      faqs: SHARED_FAQS
    };
    catalogBySlug.set(parent.slug, parentEntry);

    navTree.push({
      parent: parentEntry,
      children: childEntries.filter(c => c.count > 0)
    });
  }

  return {
    all,
    bySlug: catalogBySlug,
    navTree,
    find(slug){ return catalogBySlug.get(slug) || all; }
  };
}

const CATALOG = buildCatalog();

const ALL_LISTING_REVIEWS = []; /* chỉ hiện đánh giá thật từ người mua */
const REVIEW_PAGE_SIZE = 5;
let reviewStarFilter = 0;
let reviewPage = 1;

const PAGE_SIZE = 15;
const params = new URLSearchParams(location.search);
const searchQuery = (params.get("q") || "").trim();

function listingSlugFromPath(){
  const parts = location.pathname.replace(/\/+$/, "").split("/").filter(Boolean);
  // /tat-ca-san-pham[/parent[/child]]  (ignore legacy /vi/)
  const i = parts[0] === "vi" ? 1 : 0;
  if(parts[i] !== "tat-ca-san-pham") return null;
  const a = parts[i + 1];
  const b = parts[i + 2];
  if(!a) return "all";
  if(/-\d+$/.test(a)) return null; // product page, not listing
  if(b) return b;
  return a;
}

let activeSlug = listingSlugFromPath() || params.get("cat") || "all";
if(activeSlug === "khac") activeSlug = "tai-khoan-khac";
if(!searchQuery && !CATALOG.bySlug.has(activeSlug)) activeSlug = "all";
if(searchQuery) activeSlug = "all";
let page = 1;
let sortMode = "popular";

function catalog(){ return CATALOG.find(activeSlug); }

function catHref(slug){
  if(slug === "all") return "/tat-ca-san-pham";
  const entry = CATALOG.bySlug.get(slug);
  if(!entry){
    if(typeof categoryPathFromFilterSlug === "function") return categoryPathFromFilterSlug(slug);
    return "/tat-ca-san-pham/" + slug;
  }
  if(entry.kind === "parent") return "/tat-ca-san-pham/" + entry.slug;
  if(entry.kind === "child" && entry.parentSlug){
    return "/tat-ca-san-pham/" + entry.parentSlug + "/" + entry.slug;
  }
  return "/tat-ca-san-pham/" + entry.slug;
}

function syncPrettyListingUrl(){
  if(searchQuery) return;
  // Never hijack product detail URLs (/tat-ca-san-pham/slug-123)
  if(/\/(?:vi\/)?tat-ca-san-pham\/[^/]+-\d+\/?$/i.test(location.pathname || "")) return;
  const pretty = catHref(activeSlug);
  const cur = location.pathname.replace(/\/+$/, "") || "/";
  const target = pretty.replace(/\/+$/, "") || "/";
  if(cur === target) return;
  // migrate ?cat= and /vi/… to pretty path
  if(params.get("cat") || /^\/vi\//i.test(location.pathname) || cur !== target){
    try{
      history.replaceState(null, "", pretty);
    }catch(_){}
  }
}

function matchesSearch(p, q){
  if(!q) return true;
  const needle = q.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g,"");
  const hay = (p.name + " " + (p.cats || []).join(" ") + " " + (p.seller || ""))
    .toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g,"");
  return hay.includes(needle) || (typeof slugify === "function" && slugify(p.name).includes(slugify(q)));
}

function filteredProducts(){
  let list = RAW_PRODUCTS.filter(catalog().match);
  if(searchQuery) list = list.filter(p => matchesSearch(p, searchQuery));
  if(sortMode==="price-asc") list = [...list].sort((a,b)=>a.price-b.price);
  else if(sortMode==="price-desc") list = [...list].sort((a,b)=>b.price-a.price);
  else if(sortMode==="rating") list = [...list].sort((a,b)=>(b.rating||0)-(a.rating||0));
  else list = [...list].sort((a,b)=>(b.rating||0)-(a.rating||0) || a.price-b.price);
  return list;
}

function starsHtml(n){
  const full = Math.round(n);
  return "★".repeat(Math.min(5, Math.max(0, full))) + "☆".repeat(Math.max(0, 5 - full));
}

function filteredListingReviews(){
  if(!reviewStarFilter) return ALL_LISTING_REVIEWS.slice();
  return ALL_LISTING_REVIEWS.filter(r => r.stars === reviewStarFilter);
}

function renderFilters(){
  const el = document.getElementById("filterList");
  const active = catalog();
  const openParents = new Set();
  if(active.kind === "parent") openParents.add(active.slug);
  if(active.kind === "child" && active.parentSlug) openParents.add(active.parentSlug);
  if(active.kind === "all" || searchQuery){
    CATALOG.navTree.forEach(g => openParents.add(g.parent.slug));
  }

  let html = `
    <a href="${catHref("all")}"
       class="listing-filter-item listing-filter-all${activeSlug==="all" && !searchQuery?" is-active":""}">
      <span>Tất cả Proxy</span>
      <span class="listing-filter-arrow">›</span>
    </a>`;

  for(const group of CATALOG.navTree){
    const p = group.parent;
    const isOpen = openParents.has(p.slug);
    const parentActive = activeSlug === p.slug;
    html += `
      <div class="listing-filter-group${isOpen?" is-open":""}${parentActive?" is-parent-active":""}">
        <div class="listing-filter-parent-row">
          <a href="${catHref(p.slug)}"
             class="listing-filter-item listing-filter-parent${parentActive?" is-active":""}">
            <span>${p.title} <small>(${p.count})</small></span>
          </a>
          <button type="button" class="listing-filter-toggle" data-parent="${p.slug}"
                  aria-expanded="${isOpen?"true":"false"}" aria-label="Mở ${p.title}">
            <span class="listing-filter-chevron" aria-hidden="true"></span>
          </button>
        </div>
        <div class="listing-filter-children"${isOpen?"":' hidden'}>
          ${group.children.map(c => `
            <a href="${catHref(c.slug)}"
               class="listing-filter-item listing-filter-child${c.slug===activeSlug?" is-active":""}">
              <span>${c.title} <small>(${c.count})</small></span>
              <span class="listing-filter-arrow">›</span>
            </a>`).join("")}
        </div>
      </div>`;
  }

  el.innerHTML = html;
  el.querySelectorAll(".listing-filter-toggle").forEach(btn=>{
    btn.addEventListener("click", ()=>{
      const group = btn.closest(".listing-filter-group");
      if(!group) return;
      const open = group.classList.toggle("is-open");
      const kids = group.querySelector(".listing-filter-children");
      if(kids) kids.hidden = !open;
      btn.setAttribute("aria-expanded", open ? "true" : "false");
    });
  });
}

function renderProducts(){
  const items = filteredProducts();
  const totalPages = Math.max(1, Math.ceil(items.length/PAGE_SIZE));
  if(page > totalPages) page = totalPages;
  const slice = items.slice((page-1)*PAGE_SIZE, page*PAGE_SIZE);
  const grid = document.getElementById("productGrid");
  grid.className = "card-grid listing-card-grid";
  grid.innerHTML = slice.length
    ? slice.map(productCard).join("")
    : `<div class="category-empty">Không có sản phẩm trong bộ lọc này.</div>`;
  document.getElementById("resultCount").textContent = `${items.length} sản phẩm`;

  const pag = document.getElementById("pagination");
  let html = "";
  if(totalPages > 1){
    html += `<button type="button" ${page<=1?"disabled":""} data-page="${page-1}">‹</button>`;
    const maxShown = 7;
    let start = Math.max(1, page - Math.floor(maxShown/2));
    let end = Math.min(totalPages, start + maxShown - 1);
    start = Math.max(1, end - maxShown + 1);
    for(let i=start;i<=end;i++){
      html += `<button type="button" class="${i===page?"active":""}" data-page="${i}">${i}</button>`;
    }
    if(end < totalPages) html += `<span>…</span><button type="button" data-page="${totalPages}">${totalPages}</button>`;
    html += `<button type="button" ${page>=totalPages?"disabled":""} data-page="${page+1}">›</button>`;
  }
  pag.innerHTML = html;
  pag.querySelectorAll("button[data-page]").forEach(btn=>{
    btn.addEventListener("click", ()=>{
      const p = parseInt(btn.dataset.page,10);
      if(!p || p===page) return;
      page = p;
      renderProducts();
      document.querySelector(".listing-main")?.scrollIntoView({behavior:"smooth", block:"start"});
    });
  });
}

function renderReviewPagination(totalPages){
  const pag = document.getElementById("reviewPagination");
  if(!pag) return;
  if(totalPages <= 1){ pag.innerHTML = ""; return; }
  let html = "";
  html += `<button type="button" ${reviewPage<=1?"disabled":""} data-rpage="${reviewPage-1}">‹</button>`;
  const maxShown = 7;
  let start = Math.max(1, reviewPage - Math.floor(maxShown/2));
  let end = Math.min(totalPages, start + maxShown - 1);
  start = Math.max(1, end - maxShown + 1);
  if(start > 1){
    html += `<button type="button" data-rpage="1">1</button>`;
    if(start > 2) html += `<span>…</span>`;
  }
  for(let i=start;i<=end;i++){
    html += `<button type="button" class="${i===reviewPage?"active":""}" data-rpage="${i}">${i}</button>`;
  }
  if(end < totalPages){
    if(end < totalPages - 1) html += `<span>…</span>`;
    html += `<button type="button" data-rpage="${totalPages}">${totalPages}</button>`;
  }
  html += `<button type="button" ${reviewPage>=totalPages?"disabled":""} data-rpage="${reviewPage+1}">›</button>`;
  pag.innerHTML = html;
  pag.querySelectorAll("button[data-rpage]").forEach(btn=>{
    btn.addEventListener("click", ()=>{
      const p = parseInt(btn.dataset.rpage,10);
      if(!p || p===reviewPage) return;
      reviewPage = p;
      renderReviews();
      document.getElementById("reviewsSection")?.scrollIntoView({behavior:"smooth", block:"start"});
    });
  });
}

function renderReviews(){
  const items = filteredListingReviews();
  const totalPages = Math.max(1, Math.ceil(items.length / REVIEW_PAGE_SIZE));
  if(reviewPage > totalPages) reviewPage = totalPages;
  const slice = items.slice((reviewPage - 1) * REVIEW_PAGE_SIZE, reviewPage * REVIEW_PAGE_SIZE);

  const avg = (
    ALL_LISTING_REVIEWS.reduce((s, r) => s + r.stars, 0) / ALL_LISTING_REVIEWS.length
  ).toFixed(1).replace(".", ",");

  document.getElementById("reviewsHeading").textContent = "Đánh giá từ khách hàng";
  document.getElementById("reviewsSummary").innerHTML =
    `<span class="stars">★★★★★</span> <strong>${avg}/5</strong> · ${ALL_LISTING_REVIEWS.length.toLocaleString("vi-VN")} đánh giá`;

  const filtersEl = document.getElementById("reviewFilters");
  filtersEl.innerHTML = [0, 5, 4, 3, 2, 1].map(star => {
    const count = star === 0
      ? ALL_LISTING_REVIEWS.length
      : ALL_LISTING_REVIEWS.filter(r => r.stars === star).length;
    if(star !== 0 && count === 0) return "";
    const label = star === 0 ? "Tất cả" : `${star} sao`;
    const active = reviewStarFilter === star ? " is-active" : "";
    return `<button type="button" class="review-filter-btn${active}" data-star="${star}">${label} <span>(${count})</span></button>`;
  }).join("");

  filtersEl.querySelectorAll(".review-filter-btn").forEach(btn=>{
    btn.addEventListener("click", ()=>{
      reviewStarFilter = parseInt(btn.dataset.star, 10) || 0;
      reviewPage = 1;
      renderReviews();
    });
  });

  document.getElementById("reviewsList").innerHTML = slice.length
    ? slice.map(r => `
      <article class="listing-review-card">
        <div class="listing-review-head">
          <span class="listing-review-stars">${starsHtml(r.stars)} <strong>${r.name}</strong></span>
          <span class="listing-review-date">${r.date}</span>
        </div>
        <p>${r.text}</p>
      </article>`).join("")
    : `<p class="listing-reviews-empty">Không có đánh giá phù hợp bộ lọc.</p>`;

  renderReviewPagination(totalPages);
}

function listingCanonicalUrl(){
  const origin = "https://www.vuaproxy.cloud";
  if(searchQuery) return origin + "/tat-ca-san-pham";
  return origin + catHref(activeSlug);
}

function applyListingSeo(){
  const c = catalog();
  const title = searchQuery
    ? `Kết quả cho “${searchQuery}” | Vua Proxy`
    : (c.kind === "parent" && c.seoTitle)
      ? ( /Vua Proxy/.test(c.seoTitle) ? c.seoTitle : c.seoTitle + " | Vua Proxy")
      : (c.kind === "child")
        ? `Mua ${c.title} giá rẻ | Vua Proxy`
        : `${c.title} | Vua Proxy`;
  document.title = title;
  const canonical = listingCanonicalUrl();
  let link = document.querySelector('link[rel="canonical"]');
  if(!link){
    link = document.createElement("link");
    link.rel = "canonical";
    document.head.appendChild(link);
  }
  link.href = canonical;
  const setMeta = (attr, key, value) => {
    let el = document.querySelector(`meta[${attr}="${key}"]`);
    if(!el){
      el = document.createElement("meta");
      el.setAttribute(attr, key);
      document.head.appendChild(el);
    }
    el.setAttribute("content", value);
  };
  setMeta("property", "og:url", canonical);
  setMeta("property", "og:title", title);
  setMeta("name", "twitter:title", title);

  const crumbs = [{ name: "Trang chủ", url: "https://www.vuaproxy.cloud/" }];
  if(searchQuery){
    crumbs.push({ name: "Tất cả Proxy", url: "https://www.vuaproxy.cloud/tat-ca-san-pham" });
    crumbs.push({ name: title.replace(/ \| Vua Proxy$/, ""), url: canonical });
  } else if(c.slug === "all"){
    crumbs.push({ name: "Tất cả Proxy", url: canonical });
  } else if(c.kind === "parent"){
    crumbs.push({ name: "Tất cả Proxy", url: "https://www.vuaproxy.cloud/tat-ca-san-pham" });
    crumbs.push({ name: c.title, url: canonical });
  } else {
    crumbs.push({ name: "Tất cả Proxy", url: "https://www.vuaproxy.cloud/tat-ca-san-pham" });
    if(c.parentSlug && c.parentSlug !== "proxy"){
      crumbs.push({
        name: c.parentTitle || "Danh mục",
        url: "https://www.vuaproxy.cloud" + catHref(c.parentSlug)
      });
    }
    crumbs.push({ name: c.title, url: canonical });
  }
  let ld = document.getElementById("listingBreadcrumbJsonLd");
  if(!ld){
    ld = document.createElement("script");
    ld.type = "application/ld+json";
    ld.id = "listingBreadcrumbJsonLd";
    document.head.appendChild(ld);
  }
  ld.textContent = JSON.stringify({
    "@context": "https://schema.org",
    "@type": "BreadcrumbList",
    itemListElement: crumbs.map((item, i) => ({
      "@type": "ListItem",
      position: i + 1,
      name: item.name,
      item: item.url
    }))
  });
}

function renderIntroFaqReviews(){
  const c = catalog();
  const title = searchQuery
    ? `Kết quả cho “${searchQuery}”`
    : c.title;
  document.getElementById("pageTitle").textContent = title;
  applyListingSeo();

  let crumb = `<a href="/">Trang chủ</a><span class="sep">›</span>`;
  if(searchQuery){
    crumb += `<a href="/tat-ca-san-pham">Tất cả Proxy</a><span class="sep">›</span><span class="current">${title}</span>`;
  } else if(c.slug === "all"){
    crumb += `<span class="current">Tất cả Proxy</span>`;
  } else if(c.kind === "parent"){
    crumb += `<a href="/tat-ca-san-pham">Tất cả Proxy</a><span class="sep">›</span><span class="current">${c.title}</span>`;
  } else {
    crumb += `<a href="/tat-ca-san-pham">Tất cả Proxy</a><span class="sep">›</span>`;
    if(c.parentSlug && c.parentSlug !== "proxy"){
      crumb += `<a href="${catHref(c.parentSlug)}">${c.parentTitle || "Danh mục"}</a><span class="sep">›</span>`;
    }
    crumb += `<span class="current">${c.title}</span>`;
  }
  document.getElementById("breadcrumb").innerHTML = crumb;

  document.getElementById("introBody").innerHTML = c.introHtml;

  document.getElementById("faqList").innerHTML = c.faqs.map(f=>`
    <div class="listing-faq-item">
      <h3>${f.q}</h3>
      <p>${f.a}</p>
    </div>`).join("");

  reviewStarFilter = 0;
  reviewPage = 1;
  renderReviews();
}

function init(){
  document.documentElement.classList.add("js-ready");
  syncPrettyListingUrl();
  renderFilters();
  renderIntroFaqReviews();
  renderProducts();
  document.getElementById("sortSelect")?.addEventListener("change", e=>{
    sortMode = e.target.value;
    page = 1;
    renderProducts();
  });
}

init();

;document.querySelectorAll("[id*=review i], .listing-reviews").forEach(function (el) { if (el.tagName === "SECTION") el.hidden = true; });
