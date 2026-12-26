(function (root) {
  var ASIA = "bn,kh,cn,hk,in,id,jp,kp,kr,la,mo,my,mn,mm,np,pk,ph,sg,lk,tw,th,vn,tl,bt,mv".split(",");
  var EUROPE = "al,ad,at,by,be,ba,bg,hr,cy,cz,dk,ee,fi,fr,de,gr,hu,is,ie,it,xk,lv,li,lt,lu,mt,md,mc,me,nl,mk,no,pl,pt,ro,ru,sm,rs,sk,si,es,se,ch,ua,gb,va,im,gi".split(",");
  var AMERICAS = "ag,ar,bs,bb,bz,bo,br,ca,cl,co,cr,cu,dm,do,ec,sv,gd,gt,gy,ht,hn,jm,mx,ni,pa,py,pe,kn,lc,vc,sr,tt,us,uy,ve,pr".split(",");
  var AFRICA = "dz,ao,bj,bw,bf,bi,cv,cm,cf,td,km,cg,cd,ci,dj,eg,gq,er,sz,et,ga,gm,gh,gn,gw,ke,ls,lr,ly,mg,mw,ml,mr,mu,ma,mz,na,ne,ng,rw,st,sn,sc,sl,so,za,ss,sd,tz,tg,tn,ug,zm,zw".split(",");
  var OCEANIA = "au,fj,ki,mh,fm,nr,nz,pw,pg,ws,sb,to,tv,vu".split(",");

  function regionOf(code) {
    var c = String(code || "").toLowerCase();
    if (ASIA.indexOf(c) >= 0) return "asia";
    if (EUROPE.indexOf(c) >= 0) return "europe";
    if (AMERICAS.indexOf(c) >= 0) return "americas";
    if (AFRICA.indexOf(c) >= 0) return "africa";
    if (OCEANIA.indexOf(c) >= 0) return "oceania";
    return "global";
  }

  function regionUse(region, country) {
    if (region === "asia") {
      return "Người mua thường dùng IP " + country + " để xem giá sàn châu Á, chạy ads theo thị trường địa phương và kiểm tra nội dung chỉ hiện với người dùng tại " + country + ".";
    }
    if (region === "europe") {
      return "IP " + country + " phù hợp khi cần xem cửa hàng, quảng cáo và kết quả tìm kiếm đúng thị trường châu Âu, đồng thời tách phiên làm việc khỏi IP Việt Nam.";
    }
    if (region === "americas") {
      return "Nhiều chiến dịch ads, affiliate và nghiên cứu thị trường cần IP " + country + " để hồ sơ trình duyệt khớp quốc gia tài khoản và giảm lệch vị trí.";
    }
    if (region === "africa") {
      return "Proxy " + country + " dùng khi cần truy cập dịch vụ, giá và nội dung theo đúng quốc gia châu Phi, thay vì đi qua IP trung chuyển ở khu vực khác.";
    }
    if (region === "oceania") {
      return "IP " + country + " giúp kiểm tra website, ads và cửa hàng theo thị trường châu Đại Dương, nơi độ trễ và vị trí địa lý ảnh hưởng rõ tới kết quả.";
    }
    return "IP " + country + " dùng để tách phiên, kiểm thử truy cập theo quốc gia và giữ vị trí hiển thị khớp với thị trường bạn đang làm việc.";
  }

  function esc(value) {
    return String(value == null ? "" : value).replace(/[&<>"']/g, function (ch) {
      return ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[ch];
    });
  }

  function money(n) {
    return Math.round(Number(n) || 0).toLocaleString("vi-VN") + "₫";
  }

  function packageInfo(product) {
    var key = String(product.packageKey || "");
    var country = product.countryName || "quốc gia đã chọn";
    if (key === "share") {
      return {
        kind: "dân cư tĩnh Private",
        lead: "Gói này cấp IP dân cư tĩnh dùng riêng tại " + country + ", phù hợp khi một tài khoản cần giữ cùng một vị trí trong suốt thời hạn thuê.",
        detail: "Khác với proxy xoay, IP tĩnh Private không đổi liên tục giữa các phiên. Bạn chọn số ngày, số lượng và Type HTTP hoặc SOCKS5 ngay trên trang sản phẩm.",
        fit: "Nên chọn gói dân cư tĩnh " + country + " khi chạy profile antidetect, quản lý shop hoặc giữ phiên đăng nhập cần IP ổn định."
      };
    }
    if (key === "dc-single") {
      return {
        kind: "datacenter",
        lead: "Gói datacenter " + country + " lấy IP từ máy chủ gắn vị trí " + country + ", ưu tiên tốc độ và chi phí thấp hơn proxy dân cư.",
        detail: "Trên cùng trang bạn có thể chọn dùng chung để tiết kiệm hoặc dùng riêng khi không muốn chia sẻ IP. Thời hạn tính theo ngày, giao host/port/user/pass sau thanh toán.",
        fit: "Datacenter " + country + " hợp với tool tự động, kiểm thử API, game hoặc tác vụ tải lớn không bắt buộc IP nhà mạng dân cư."
      };
    }
    if (key === "pack100") {
      return {
        kind: "gói 100 proxy dân cư",
        lead: "Mỗi đơn vị của gói này gồm 100 proxy dân cư tại " + country + ", dùng khi một IP lẻ không đủ cho nhiều profile hoặc nhiều luồng.",
        detail: "Bạn đặt số đơn vị, số ngày và Type HTTP/SOCKS5. Hệ thống giao danh sách proxy vào đơn hàng sau khi thanh toán thành công.",
        fit: "Gói 100 proxy dân cư " + country + " phù hợp đội ads, nuôi nhiều tài khoản hoặc kiểm thử hàng loạt trên cùng một quốc gia."
      };
    }
    if (key === "pack100-dc") {
      return {
        kind: "gói 100 proxy datacenter",
        lead: "Mỗi đơn vị gồm 100 proxy datacenter tại " + country + ", tối ưu cho số lượng lớn với chi phí thấp hơn gói dân cư.",
        detail: "Gói này dành cho tác vụ cần nhiều IP máy chủ cùng lúc. Chọn số đơn vị và số ngày trước khi thanh toán; proxy được giao tự động vào đơn hàng.",
        fit: "Gói 100 datacenter " + country + " hợp với crawl nội bộ, kiểm thử tải hoặc tool cần nhiều IP " + country + " cùng lúc."
      };
    }
    return {
      kind: "proxy",
      lead: "Gói " + (product.name || "proxy") + " gắn vị trí " + country + ", hỗ trợ HTTP/SOCKS5 và giao tự động sau thanh toán.",
      detail: "Chọn đúng biến thể trên trang sản phẩm trước khi mua. Thông tin kết nối nằm trong đơn hàng.",
      fit: "Dùng khi công việc cần IP đúng quốc gia " + country + "."
    };
  }

  function productCopy(product) {
    var p = product || {};
    var country = p.countryName || "đa quốc gia";
    var code = String(p.countryCode || "").toUpperCase();
    var info = packageInfo(p);
    var region = regionOf(p.countryCode);
    var price = money(p.price);
    var countryPath = p.href || "/tat-ca-khu-vuc";
    var codeBit = code ? " (" + code + ")" : "";
    var meta =
      "Mua " + (p.name || "proxy") + " — " + info.kind + " tại " + country + codeBit +
      ". Giá từ " + price + ", giao tự động, HTTP/SOCKS5, hỗ trợ 08:00–22:00.";
    var html =
      "<h2>" + esc(p.name || "Proxy") + " dùng để làm gì?</h2>" +
      "<p>" + esc(info.lead) + " " + esc(regionUse(region, country)) + "</p>" +
      "<p>" + esc(info.detail) + "</p>" +
      "<h2>Khi nào nên chọn gói này tại " + esc(country) + "?</h2>" +
      "<p>" + esc(info.fit) + " Giá niêm yết trên trang bắt đầu từ " + esc(price) +
      ". Xem thêm các gói cùng quốc gia tại <a href=\"" + esc(countryPath) + "\">trang Proxy " + esc(country) + "</a>.</p>" +
      "<ul>" +
      "<li>Quốc gia: " + esc(country) + codeBit + ".</li>" +
      "<li>Loại gói: " + esc(info.kind) + ".</li>" +
      "<li>Chọn Type HTTP hoặc SOCKS5 khi đặt mua.</li>" +
      "<li>Bảo hành 1 đổi 1 nếu lỗi thuộc phạm vi nhà cung cấp.</li>" +
      "<li>Hỗ trợ kỹ thuật qua chat từ 08:00 đến 22:00 hàng ngày.</li>" +
      "</ul>" +
      "<h2>Nhận proxy " + esc(country) + " sau khi thanh toán</h2>" +
      "<p>Sau khi đơn thành công, " + esc(p.name || "proxy") + " được giao vào tài khoản kèm host, port, user và password. Cần hỗ trợ thêm, nhắn chat trên website trong giờ 08:00–22:00.</p>";
    return { meta: meta, html: html, schemaDesc: meta };
  }

  root.VUAPROXY_productCopy = productCopy;
  if (typeof module !== "undefined" && module.exports) {
    module.exports = { productCopy: productCopy, regionOf: regionOf };
  }
})(typeof window !== "undefined" ? window : globalThis);
