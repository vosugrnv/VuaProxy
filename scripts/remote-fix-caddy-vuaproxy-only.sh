#!/bin/bash
# Serve vuaproxy via host matchers in :80.
# platform-caddy has no /var/www bind mount, so static is served by a sibling
# caddy container on host network :3102, then reverse_proxied.
set -euo pipefail

HOSTIP=172.16.0.1
for ip in 172.16.0.1 172.17.0.1 172.20.0.1; do
  if docker exec platform-caddy wget -qO- --timeout=2 "http://$ip:3101/health" 2>/dev/null | grep -q ok; then
    HOSTIP=$ip; break
  fi
done
echo "HOSTIP=$HOSTIP"

WEB=/var/www/vuaproxy-web
test -f "$WEB/index.html"
mkdir -p /var/www/vuaproxy/uploads
chmod -R a+rX "$WEB" /var/www/vuaproxy/uploads || true

# Static sidecar on same Docker network as platform-caddy (container has no /var/www)
# Docker turns a missing bind source into a directory; that made Caddy exit 127.
rm -rf /tmp/vuaproxy-static.Caddyfile
cat >/tmp/vuaproxy-static.Caddyfile <<'EOF'
:3102 {
	header {
		X-Content-Type-Options nosniff
		Referrer-Policy strict-origin-when-cross-origin
		Strict-Transport-Security "max-age=31536000"
	}
	@blocked path /serve.js
	respond @blocked 404
	@static path /images/* /favicon.ico /favicon.png
	header @static Cache-Control "public, max-age=604800"
	redir /vi/chia-se/* /chia-se 301
	redir /vi/danh-sach-chia-se* /chia-se 301
	redir /vi/* /tat-ca-san-pham 301
	redir /danh-sach-chia-se* /chia-se 301
	redir /danh-sach-san-pham* /tat-ca-san-pham 301
	redir /category* /tat-ca-san-pham 301
	redir /dang-ky-nguoi-ban* /lien-he 301
	redir /lay-toan-bo-url* /sitemap.xml 301
	redir /index.html / 301
	redir /blog /chia-se 301
	redir /blog/ /chia-se 301
	redir /sitemap.txt /sitemap.xml 301
	redir /gian-hang/* /tat-ca-san-pham 301
	redir /shop /tat-ca-san-pham 301
	redir /khu-vuc-quoc-gia /tat-ca-khu-vuc 301
	# Legacy country codes and pre-proxy slugs
	redir /tat-ca-khu-vuc/us /tat-ca-khu-vuc/proxy-my 301
	redir /tat-ca-khu-vuc/united-states /tat-ca-khu-vuc/proxy-my 301
	redir /tat-ca-khu-vuc/gb /tat-ca-khu-vuc/proxy-anh 301
	redir /tat-ca-khu-vuc/united-kingdom /tat-ca-khu-vuc/proxy-anh 301
	redir /tat-ca-khu-vuc/jp /tat-ca-khu-vuc/proxy-nhat-ban 301
	redir /tat-ca-khu-vuc/japan /tat-ca-khu-vuc/proxy-nhat-ban 301
	redir /tat-ca-khu-vuc/de /tat-ca-khu-vuc/proxy-duc 301
	redir /tat-ca-khu-vuc/germany /tat-ca-khu-vuc/proxy-duc 301
	redir /tat-ca-khu-vuc/fr /tat-ca-khu-vuc/proxy-phap 301
	redir /tat-ca-khu-vuc/france /tat-ca-khu-vuc/proxy-phap 301
	redir /tat-ca-khu-vuc/ca /tat-ca-khu-vuc/proxy-canada 301
	redir /tat-ca-khu-vuc/canada /tat-ca-khu-vuc/proxy-canada 301
	redir /tat-ca-khu-vuc/bd /tat-ca-khu-vuc/proxy-bangladesh 301
	redir /tat-ca-khu-vuc/bangladesh /tat-ca-khu-vuc/proxy-bangladesh 301
	redir /tat-ca-khu-vuc/in /tat-ca-khu-vuc/proxy-an-do 301
	redir /tat-ca-khu-vuc/india /tat-ca-khu-vuc/proxy-an-do 301
	redir /tat-ca-khu-vuc/id /tat-ca-khu-vuc/proxy-indonesia 301
	redir /tat-ca-khu-vuc/indonesia /tat-ca-khu-vuc/proxy-indonesia 301
	redir /tat-ca-khu-vuc/hk /tat-ca-khu-vuc/proxy-hong-kong 301
	redir /tat-ca-khu-vuc/hong-kong /tat-ca-khu-vuc/proxy-hong-kong 301
	redir /tat-ca-khu-vuc/ae /tat-ca-khu-vuc/proxy-uae 301
	redir /tat-ca-khu-vuc/uae /tat-ca-khu-vuc/proxy-uae 301
	redir /tat-ca-khu-vuc/au /tat-ca-khu-vuc/proxy-uc 301
	redir /tat-ca-khu-vuc/australia /tat-ca-khu-vuc/proxy-uc 301
	redir /tat-ca-khu-vuc/af /tat-ca-khu-vuc/proxy-afghanistan 301
	redir /tat-ca-khu-vuc/afghanistan /tat-ca-khu-vuc/proxy-afghanistan 301
	redir /tat-ca-khu-vuc/al /tat-ca-khu-vuc/proxy-albania 301
	redir /tat-ca-khu-vuc/albania /tat-ca-khu-vuc/proxy-albania 301
	redir /tat-ca-khu-vuc/dz /tat-ca-khu-vuc/proxy-algeria 301
	redir /tat-ca-khu-vuc/algeria /tat-ca-khu-vuc/proxy-algeria 301
	redir /tat-ca-khu-vuc/ad /tat-ca-khu-vuc/proxy-andorra 301
	redir /tat-ca-khu-vuc/andorra /tat-ca-khu-vuc/proxy-andorra 301
	redir /tat-ca-khu-vuc/ao /tat-ca-khu-vuc/proxy-angola 301
	redir /tat-ca-khu-vuc/angola /tat-ca-khu-vuc/proxy-angola 301
	redir /tat-ca-khu-vuc/ag /tat-ca-khu-vuc/proxy-antigua 301
	redir /tat-ca-khu-vuc/antigua-and-barbuda /tat-ca-khu-vuc/proxy-antigua 301
	redir /tat-ca-khu-vuc/ar /tat-ca-khu-vuc/proxy-argentina 301
	redir /tat-ca-khu-vuc/argentina /tat-ca-khu-vuc/proxy-argentina 301
	redir /tat-ca-khu-vuc/am /tat-ca-khu-vuc/proxy-armenia 301
	redir /tat-ca-khu-vuc/armenia /tat-ca-khu-vuc/proxy-armenia 301
	redir /tat-ca-khu-vuc/at /tat-ca-khu-vuc/proxy-ao 301
	redir /tat-ca-khu-vuc/austria /tat-ca-khu-vuc/proxy-ao 301
	redir /tat-ca-khu-vuc/az /tat-ca-khu-vuc/proxy-azerbaijan 301
	redir /tat-ca-khu-vuc/azerbaijan /tat-ca-khu-vuc/proxy-azerbaijan 301
	redir /tat-ca-khu-vuc/bs /tat-ca-khu-vuc/proxy-bahamas 301
	redir /tat-ca-khu-vuc/bahamas /tat-ca-khu-vuc/proxy-bahamas 301
	redir /tat-ca-khu-vuc/bh /tat-ca-khu-vuc/proxy-bahrain 301
	redir /tat-ca-khu-vuc/bahrain /tat-ca-khu-vuc/proxy-bahrain 301
	redir /tat-ca-khu-vuc/bb /tat-ca-khu-vuc/proxy-barbados 301
	redir /tat-ca-khu-vuc/barbados /tat-ca-khu-vuc/proxy-barbados 301
	redir /tat-ca-khu-vuc/by /tat-ca-khu-vuc/proxy-belarus 301
	redir /tat-ca-khu-vuc/belarus /tat-ca-khu-vuc/proxy-belarus 301
	redir /tat-ca-khu-vuc/be /tat-ca-khu-vuc/proxy-bi 301
	redir /tat-ca-khu-vuc/belgium /tat-ca-khu-vuc/proxy-bi 301
	redir /tat-ca-khu-vuc/bz /tat-ca-khu-vuc/proxy-belize 301
	redir /tat-ca-khu-vuc/belize /tat-ca-khu-vuc/proxy-belize 301
	redir /tat-ca-khu-vuc/bj /tat-ca-khu-vuc/proxy-benin 301
	redir /tat-ca-khu-vuc/benin /tat-ca-khu-vuc/proxy-benin 301
	redir /tat-ca-khu-vuc/bt /tat-ca-khu-vuc/proxy-bhutan 301
	redir /tat-ca-khu-vuc/bhutan /tat-ca-khu-vuc/proxy-bhutan 301
	redir /tat-ca-khu-vuc/bo /tat-ca-khu-vuc/proxy-bolivia 301
	redir /tat-ca-khu-vuc/bolivia /tat-ca-khu-vuc/proxy-bolivia 301
	redir /tat-ca-khu-vuc/ba /tat-ca-khu-vuc/proxy-bosnia 301
	redir /tat-ca-khu-vuc/bosnia-and-herzegovina /tat-ca-khu-vuc/proxy-bosnia 301
	redir /tat-ca-khu-vuc/bw /tat-ca-khu-vuc/proxy-botswana 301
	redir /tat-ca-khu-vuc/botswana /tat-ca-khu-vuc/proxy-botswana 301
	redir /tat-ca-khu-vuc/br /tat-ca-khu-vuc/proxy-brazil 301
	redir /tat-ca-khu-vuc/brazil /tat-ca-khu-vuc/proxy-brazil 301
	redir /tat-ca-khu-vuc/bn /tat-ca-khu-vuc/proxy-brunei 301
	redir /tat-ca-khu-vuc/brunei /tat-ca-khu-vuc/proxy-brunei 301
	redir /tat-ca-khu-vuc/bg /tat-ca-khu-vuc/proxy-bulgaria 301
	redir /tat-ca-khu-vuc/bulgaria /tat-ca-khu-vuc/proxy-bulgaria 301
	redir /tat-ca-khu-vuc/bf /tat-ca-khu-vuc/proxy-burkina-faso 301
	redir /tat-ca-khu-vuc/burkina-faso /tat-ca-khu-vuc/proxy-burkina-faso 301
	redir /tat-ca-khu-vuc/bi /tat-ca-khu-vuc/proxy-burundi 301
	redir /tat-ca-khu-vuc/burundi /tat-ca-khu-vuc/proxy-burundi 301
	redir /tat-ca-khu-vuc/kh /tat-ca-khu-vuc/proxy-campuchia 301
	redir /tat-ca-khu-vuc/cambodia /tat-ca-khu-vuc/proxy-campuchia 301
	redir /tat-ca-khu-vuc/cm /tat-ca-khu-vuc/proxy-cameroon 301
	redir /tat-ca-khu-vuc/cameroon /tat-ca-khu-vuc/proxy-cameroon 301
	redir /tat-ca-khu-vuc/cv /tat-ca-khu-vuc/proxy-cape-verde 301
	redir /tat-ca-khu-vuc/cape-verde /tat-ca-khu-vuc/proxy-cape-verde 301
	redir /tat-ca-khu-vuc/cf /tat-ca-khu-vuc/proxy-car 301
	redir /tat-ca-khu-vuc/central-african-republic /tat-ca-khu-vuc/proxy-car 301
	redir /tat-ca-khu-vuc/td /tat-ca-khu-vuc/proxy-chad 301
	redir /tat-ca-khu-vuc/chad /tat-ca-khu-vuc/proxy-chad 301
	redir /tat-ca-khu-vuc/cl /tat-ca-khu-vuc/proxy-chile 301
	redir /tat-ca-khu-vuc/chile /tat-ca-khu-vuc/proxy-chile 301
	redir /tat-ca-khu-vuc/cn /tat-ca-khu-vuc/proxy-trung-quoc 301
	redir /tat-ca-khu-vuc/china /tat-ca-khu-vuc/proxy-trung-quoc 301
	redir /tat-ca-khu-vuc/co /tat-ca-khu-vuc/proxy-colombia 301
	redir /tat-ca-khu-vuc/colombia /tat-ca-khu-vuc/proxy-colombia 301
	redir /tat-ca-khu-vuc/km /tat-ca-khu-vuc/proxy-comoros 301
	redir /tat-ca-khu-vuc/comoros /tat-ca-khu-vuc/proxy-comoros 301
	redir /tat-ca-khu-vuc/cg /tat-ca-khu-vuc/proxy-congo 301
	redir /tat-ca-khu-vuc/congo /tat-ca-khu-vuc/proxy-congo 301
	redir /tat-ca-khu-vuc/cr /tat-ca-khu-vuc/proxy-costa-rica 301
	redir /tat-ca-khu-vuc/costa-rica /tat-ca-khu-vuc/proxy-costa-rica 301
	redir /tat-ca-khu-vuc/ci /tat-ca-khu-vuc/proxy-bo-bien-nga 301
	redir /tat-ca-khu-vuc/cote-d-ivoire /tat-ca-khu-vuc/proxy-bo-bien-nga 301
	redir /tat-ca-khu-vuc/hr /tat-ca-khu-vuc/proxy-croatia 301
	redir /tat-ca-khu-vuc/croatia /tat-ca-khu-vuc/proxy-croatia 301
	redir /tat-ca-khu-vuc/cu /tat-ca-khu-vuc/proxy-cuba 301
	redir /tat-ca-khu-vuc/cuba /tat-ca-khu-vuc/proxy-cuba 301
	redir /tat-ca-khu-vuc/cy /tat-ca-khu-vuc/proxy-sip 301
	redir /tat-ca-khu-vuc/cyprus /tat-ca-khu-vuc/proxy-sip 301
	redir /tat-ca-khu-vuc/cz /tat-ca-khu-vuc/proxy-sec 301
	redir /tat-ca-khu-vuc/czech-republic /tat-ca-khu-vuc/proxy-sec 301
	redir /tat-ca-khu-vuc/dk /tat-ca-khu-vuc/proxy-dan-mach 301
	redir /tat-ca-khu-vuc/denmark /tat-ca-khu-vuc/proxy-dan-mach 301
	redir /tat-ca-khu-vuc/dj /tat-ca-khu-vuc/proxy-djibouti 301
	redir /tat-ca-khu-vuc/djibouti /tat-ca-khu-vuc/proxy-djibouti 301
	redir /tat-ca-khu-vuc/dm /tat-ca-khu-vuc/proxy-dominica 301
	redir /tat-ca-khu-vuc/dominica /tat-ca-khu-vuc/proxy-dominica 301
	redir /tat-ca-khu-vuc/do /tat-ca-khu-vuc/proxy-dominica-ch 301
	redir /tat-ca-khu-vuc/dominican-republic /tat-ca-khu-vuc/proxy-dominica-ch 301
	redir /tat-ca-khu-vuc/cd /tat-ca-khu-vuc/proxy-congo-drc 301
	redir /tat-ca-khu-vuc/dr-congo /tat-ca-khu-vuc/proxy-congo-drc 301
	redir /tat-ca-khu-vuc/ec /tat-ca-khu-vuc/proxy-ecuador 301
	redir /tat-ca-khu-vuc/ecuador /tat-ca-khu-vuc/proxy-ecuador 301
	redir /tat-ca-khu-vuc/eg /tat-ca-khu-vuc/proxy-ai-cap 301
	redir /tat-ca-khu-vuc/egypt /tat-ca-khu-vuc/proxy-ai-cap 301
	redir /tat-ca-khu-vuc/sv /tat-ca-khu-vuc/proxy-el-salvador 301
	redir /tat-ca-khu-vuc/el-salvador /tat-ca-khu-vuc/proxy-el-salvador 301
	redir /tat-ca-khu-vuc/gq /tat-ca-khu-vuc/proxy-equatorial-guinea 301
	redir /tat-ca-khu-vuc/equatorial-guinea /tat-ca-khu-vuc/proxy-equatorial-guinea 301
	redir /tat-ca-khu-vuc/er /tat-ca-khu-vuc/proxy-eritrea 301
	redir /tat-ca-khu-vuc/eritrea /tat-ca-khu-vuc/proxy-eritrea 301
	redir /tat-ca-khu-vuc/ee /tat-ca-khu-vuc/proxy-estonia 301
	redir /tat-ca-khu-vuc/estonia /tat-ca-khu-vuc/proxy-estonia 301
	redir /tat-ca-khu-vuc/sz /tat-ca-khu-vuc/proxy-eswatini 301
	redir /tat-ca-khu-vuc/eswatini /tat-ca-khu-vuc/proxy-eswatini 301
	redir /tat-ca-khu-vuc/et /tat-ca-khu-vuc/proxy-ethiopia 301
	redir /tat-ca-khu-vuc/ethiopia /tat-ca-khu-vuc/proxy-ethiopia 301
	redir /tat-ca-khu-vuc/fj /tat-ca-khu-vuc/proxy-fiji 301
	redir /tat-ca-khu-vuc/fiji /tat-ca-khu-vuc/proxy-fiji 301
	redir /tat-ca-khu-vuc/fi /tat-ca-khu-vuc/proxy-phan-lan 301
	redir /tat-ca-khu-vuc/finland /tat-ca-khu-vuc/proxy-phan-lan 301
	redir /tat-ca-khu-vuc/ga /tat-ca-khu-vuc/proxy-gabon 301
	redir /tat-ca-khu-vuc/gabon /tat-ca-khu-vuc/proxy-gabon 301
	redir /tat-ca-khu-vuc/gm /tat-ca-khu-vuc/proxy-gambia 301
	redir /tat-ca-khu-vuc/gambia /tat-ca-khu-vuc/proxy-gambia 301
	redir /tat-ca-khu-vuc/ge /tat-ca-khu-vuc/proxy-georgia 301
	redir /tat-ca-khu-vuc/georgia /tat-ca-khu-vuc/proxy-georgia 301
	redir /tat-ca-khu-vuc/gh /tat-ca-khu-vuc/proxy-ghana 301
	redir /tat-ca-khu-vuc/ghana /tat-ca-khu-vuc/proxy-ghana 301
	redir /tat-ca-khu-vuc/gi /tat-ca-khu-vuc/proxy-gibraltar 301
	redir /tat-ca-khu-vuc/gibraltar /tat-ca-khu-vuc/proxy-gibraltar 301
	redir /tat-ca-khu-vuc/gr /tat-ca-khu-vuc/proxy-hy-lap 301
	redir /tat-ca-khu-vuc/greece /tat-ca-khu-vuc/proxy-hy-lap 301
	redir /tat-ca-khu-vuc/gd /tat-ca-khu-vuc/proxy-grenada 301
	redir /tat-ca-khu-vuc/grenada /tat-ca-khu-vuc/proxy-grenada 301
	redir /tat-ca-khu-vuc/gt /tat-ca-khu-vuc/proxy-guatemala 301
	redir /tat-ca-khu-vuc/guatemala /tat-ca-khu-vuc/proxy-guatemala 301
	redir /tat-ca-khu-vuc/gn /tat-ca-khu-vuc/proxy-guinea 301
	redir /tat-ca-khu-vuc/guinea /tat-ca-khu-vuc/proxy-guinea 301
	redir /tat-ca-khu-vuc/gw /tat-ca-khu-vuc/proxy-guinea-bissau 301
	redir /tat-ca-khu-vuc/guinea-bissau /tat-ca-khu-vuc/proxy-guinea-bissau 301
	redir /tat-ca-khu-vuc/gy /tat-ca-khu-vuc/proxy-guyana 301
	redir /tat-ca-khu-vuc/guyana /tat-ca-khu-vuc/proxy-guyana 301
	redir /tat-ca-khu-vuc/ht /tat-ca-khu-vuc/proxy-haiti 301
	redir /tat-ca-khu-vuc/haiti /tat-ca-khu-vuc/proxy-haiti 301
	redir /tat-ca-khu-vuc/hn /tat-ca-khu-vuc/proxy-honduras 301
	redir /tat-ca-khu-vuc/honduras /tat-ca-khu-vuc/proxy-honduras 301
	redir /tat-ca-khu-vuc/hu /tat-ca-khu-vuc/proxy-hungary 301
	redir /tat-ca-khu-vuc/hungary /tat-ca-khu-vuc/proxy-hungary 301
	redir /tat-ca-khu-vuc/is /tat-ca-khu-vuc/proxy-iceland 301
	redir /tat-ca-khu-vuc/iceland /tat-ca-khu-vuc/proxy-iceland 301
	redir /tat-ca-khu-vuc/ir /tat-ca-khu-vuc/proxy-iran 301
	redir /tat-ca-khu-vuc/iran /tat-ca-khu-vuc/proxy-iran 301
	redir /tat-ca-khu-vuc/iq /tat-ca-khu-vuc/proxy-iraq 301
	redir /tat-ca-khu-vuc/iraq /tat-ca-khu-vuc/proxy-iraq 301
	redir /tat-ca-khu-vuc/ie /tat-ca-khu-vuc/proxy-ireland 301
	redir /tat-ca-khu-vuc/ireland /tat-ca-khu-vuc/proxy-ireland 301
	redir /tat-ca-khu-vuc/im /tat-ca-khu-vuc/proxy-isle-of-man 301
	redir /tat-ca-khu-vuc/isle-of-man /tat-ca-khu-vuc/proxy-isle-of-man 301
	redir /tat-ca-khu-vuc/il /tat-ca-khu-vuc/proxy-israel 301
	redir /tat-ca-khu-vuc/israel /tat-ca-khu-vuc/proxy-israel 301
	redir /tat-ca-khu-vuc/it /tat-ca-khu-vuc/proxy-y 301
	redir /tat-ca-khu-vuc/italy /tat-ca-khu-vuc/proxy-y 301
	redir /tat-ca-khu-vuc/jm /tat-ca-khu-vuc/proxy-jamaica 301
	redir /tat-ca-khu-vuc/jamaica /tat-ca-khu-vuc/proxy-jamaica 301
	redir /tat-ca-khu-vuc/jo /tat-ca-khu-vuc/proxy-jordan 301
	redir /tat-ca-khu-vuc/jordan /tat-ca-khu-vuc/proxy-jordan 301
	redir /tat-ca-khu-vuc/kz /tat-ca-khu-vuc/proxy-kazakhstan 301
	redir /tat-ca-khu-vuc/kazakhstan /tat-ca-khu-vuc/proxy-kazakhstan 301
	redir /tat-ca-khu-vuc/ke /tat-ca-khu-vuc/proxy-kenya 301
	redir /tat-ca-khu-vuc/kenya /tat-ca-khu-vuc/proxy-kenya 301
	redir /tat-ca-khu-vuc/xk /tat-ca-khu-vuc/proxy-kosovo 301
	redir /tat-ca-khu-vuc/kosovo /tat-ca-khu-vuc/proxy-kosovo 301
	redir /tat-ca-khu-vuc/kw /tat-ca-khu-vuc/proxy-kuwait 301
	redir /tat-ca-khu-vuc/kuwait /tat-ca-khu-vuc/proxy-kuwait 301
	redir /tat-ca-khu-vuc/kg /tat-ca-khu-vuc/proxy-kyrgyzstan 301
	redir /tat-ca-khu-vuc/kyrgyzstan /tat-ca-khu-vuc/proxy-kyrgyzstan 301
	redir /tat-ca-khu-vuc/la /tat-ca-khu-vuc/proxy-lao 301
	redir /tat-ca-khu-vuc/laos /tat-ca-khu-vuc/proxy-lao 301
	redir /tat-ca-khu-vuc/lv /tat-ca-khu-vuc/proxy-latvia 301
	redir /tat-ca-khu-vuc/latvia /tat-ca-khu-vuc/proxy-latvia 301
	redir /tat-ca-khu-vuc/lb /tat-ca-khu-vuc/proxy-lebanon 301
	redir /tat-ca-khu-vuc/lebanon /tat-ca-khu-vuc/proxy-lebanon 301
	redir /tat-ca-khu-vuc/ls /tat-ca-khu-vuc/proxy-lesotho 301
	redir /tat-ca-khu-vuc/lesotho /tat-ca-khu-vuc/proxy-lesotho 301
	redir /tat-ca-khu-vuc/lr /tat-ca-khu-vuc/proxy-liberia 301
	redir /tat-ca-khu-vuc/liberia /tat-ca-khu-vuc/proxy-liberia 301
	redir /tat-ca-khu-vuc/ly /tat-ca-khu-vuc/proxy-libya 301
	redir /tat-ca-khu-vuc/libya /tat-ca-khu-vuc/proxy-libya 301
	redir /tat-ca-khu-vuc/li /tat-ca-khu-vuc/proxy-liechtenstein 301
	redir /tat-ca-khu-vuc/liechtenstein /tat-ca-khu-vuc/proxy-liechtenstein 301
	redir /tat-ca-khu-vuc/lt /tat-ca-khu-vuc/proxy-lithuania 301
	redir /tat-ca-khu-vuc/lithuania /tat-ca-khu-vuc/proxy-lithuania 301
	redir /tat-ca-khu-vuc/lu /tat-ca-khu-vuc/proxy-luxembourg 301
	redir /tat-ca-khu-vuc/luxembourg /tat-ca-khu-vuc/proxy-luxembourg 301
	redir /tat-ca-khu-vuc/mo /tat-ca-khu-vuc/proxy-macao 301
	redir /tat-ca-khu-vuc/macao /tat-ca-khu-vuc/proxy-macao 301
	redir /tat-ca-khu-vuc/mg /tat-ca-khu-vuc/proxy-madagascar 301
	redir /tat-ca-khu-vuc/madagascar /tat-ca-khu-vuc/proxy-madagascar 301
	redir /tat-ca-khu-vuc/mw /tat-ca-khu-vuc/proxy-malawi 301
	redir /tat-ca-khu-vuc/malawi /tat-ca-khu-vuc/proxy-malawi 301
	redir /tat-ca-khu-vuc/my /tat-ca-khu-vuc/proxy-malaysia 301
	redir /tat-ca-khu-vuc/malaysia /tat-ca-khu-vuc/proxy-malaysia 301
	redir /tat-ca-khu-vuc/mv /tat-ca-khu-vuc/proxy-maldives 301
	redir /tat-ca-khu-vuc/maldives /tat-ca-khu-vuc/proxy-maldives 301
	redir /tat-ca-khu-vuc/ml /tat-ca-khu-vuc/proxy-mali 301
	redir /tat-ca-khu-vuc/mali /tat-ca-khu-vuc/proxy-mali 301
	redir /tat-ca-khu-vuc/mt /tat-ca-khu-vuc/proxy-malta 301
	redir /tat-ca-khu-vuc/malta /tat-ca-khu-vuc/proxy-malta 301
	redir /tat-ca-khu-vuc/mr /tat-ca-khu-vuc/proxy-mauritania 301
	redir /tat-ca-khu-vuc/mauritania /tat-ca-khu-vuc/proxy-mauritania 301
	redir /tat-ca-khu-vuc/mu /tat-ca-khu-vuc/proxy-mauritius 301
	redir /tat-ca-khu-vuc/mauritius /tat-ca-khu-vuc/proxy-mauritius 301
	redir /tat-ca-khu-vuc/mx /tat-ca-khu-vuc/proxy-mexico 301
	redir /tat-ca-khu-vuc/mexico /tat-ca-khu-vuc/proxy-mexico 301
	redir /tat-ca-khu-vuc/md /tat-ca-khu-vuc/proxy-moldova 301
	redir /tat-ca-khu-vuc/moldova /tat-ca-khu-vuc/proxy-moldova 301
	redir /tat-ca-khu-vuc/mc /tat-ca-khu-vuc/proxy-monaco 301
	redir /tat-ca-khu-vuc/monaco /tat-ca-khu-vuc/proxy-monaco 301
	redir /tat-ca-khu-vuc/mn /tat-ca-khu-vuc/proxy-mong-co 301
	redir /tat-ca-khu-vuc/mongolia /tat-ca-khu-vuc/proxy-mong-co 301
	redir /tat-ca-khu-vuc/me /tat-ca-khu-vuc/proxy-montenegro 301
	redir /tat-ca-khu-vuc/montenegro /tat-ca-khu-vuc/proxy-montenegro 301
	redir /tat-ca-khu-vuc/ma /tat-ca-khu-vuc/proxy-morocco 301
	redir /tat-ca-khu-vuc/morocco /tat-ca-khu-vuc/proxy-morocco 301
	redir /tat-ca-khu-vuc/mz /tat-ca-khu-vuc/proxy-mozambique 301
	redir /tat-ca-khu-vuc/mozambique /tat-ca-khu-vuc/proxy-mozambique 301
	redir /tat-ca-khu-vuc/mm /tat-ca-khu-vuc/proxy-myanmar 301
	redir /tat-ca-khu-vuc/myanmar /tat-ca-khu-vuc/proxy-myanmar 301
	redir /tat-ca-khu-vuc/na /tat-ca-khu-vuc/proxy-namibia 301
	redir /tat-ca-khu-vuc/namibia /tat-ca-khu-vuc/proxy-namibia 301
	redir /tat-ca-khu-vuc/np /tat-ca-khu-vuc/proxy-nepal 301
	redir /tat-ca-khu-vuc/nepal /tat-ca-khu-vuc/proxy-nepal 301
	redir /tat-ca-khu-vuc/nl /tat-ca-khu-vuc/proxy-ha-lan 301
	redir /tat-ca-khu-vuc/netherlands /tat-ca-khu-vuc/proxy-ha-lan 301
	redir /tat-ca-khu-vuc/nz /tat-ca-khu-vuc/proxy-new-zealand 301
	redir /tat-ca-khu-vuc/new-zealand /tat-ca-khu-vuc/proxy-new-zealand 301
	redir /tat-ca-khu-vuc/ni /tat-ca-khu-vuc/proxy-nicaragua 301
	redir /tat-ca-khu-vuc/nicaragua /tat-ca-khu-vuc/proxy-nicaragua 301
	redir /tat-ca-khu-vuc/ne /tat-ca-khu-vuc/proxy-niger 301
	redir /tat-ca-khu-vuc/niger /tat-ca-khu-vuc/proxy-niger 301
	redir /tat-ca-khu-vuc/ng /tat-ca-khu-vuc/proxy-nigeria 301
	redir /tat-ca-khu-vuc/nigeria /tat-ca-khu-vuc/proxy-nigeria 301
	redir /tat-ca-khu-vuc/kp /tat-ca-khu-vuc/proxy-trieu-tien 301
	redir /tat-ca-khu-vuc/north-korea /tat-ca-khu-vuc/proxy-trieu-tien 301
	redir /tat-ca-khu-vuc/mk /tat-ca-khu-vuc/proxy-bac-macedonia 301
	redir /tat-ca-khu-vuc/north-macedonia /tat-ca-khu-vuc/proxy-bac-macedonia 301
	redir /tat-ca-khu-vuc/no /tat-ca-khu-vuc/proxy-na-uy 301
	redir /tat-ca-khu-vuc/norway /tat-ca-khu-vuc/proxy-na-uy 301
	redir /tat-ca-khu-vuc/om /tat-ca-khu-vuc/proxy-oman 301
	redir /tat-ca-khu-vuc/oman /tat-ca-khu-vuc/proxy-oman 301
	redir /tat-ca-khu-vuc/pk /tat-ca-khu-vuc/proxy-pakistan 301
	redir /tat-ca-khu-vuc/pakistan /tat-ca-khu-vuc/proxy-pakistan 301
	redir /tat-ca-khu-vuc/ps /tat-ca-khu-vuc/proxy-palestine 301
	redir /tat-ca-khu-vuc/palestine /tat-ca-khu-vuc/proxy-palestine 301
	redir /tat-ca-khu-vuc/pa /tat-ca-khu-vuc/proxy-panama 301
	redir /tat-ca-khu-vuc/panama /tat-ca-khu-vuc/proxy-panama 301
	redir /tat-ca-khu-vuc/pg /tat-ca-khu-vuc/proxy-papua-new-guinea 301
	redir /tat-ca-khu-vuc/papua-new-guinea /tat-ca-khu-vuc/proxy-papua-new-guinea 301
	redir /tat-ca-khu-vuc/py /tat-ca-khu-vuc/proxy-paraguay 301
	redir /tat-ca-khu-vuc/paraguay /tat-ca-khu-vuc/proxy-paraguay 301
	redir /tat-ca-khu-vuc/pe /tat-ca-khu-vuc/proxy-peru 301
	redir /tat-ca-khu-vuc/peru /tat-ca-khu-vuc/proxy-peru 301
	redir /tat-ca-khu-vuc/ph /tat-ca-khu-vuc/proxy-philippines 301
	redir /tat-ca-khu-vuc/philippines /tat-ca-khu-vuc/proxy-philippines 301
	redir /tat-ca-khu-vuc/pl /tat-ca-khu-vuc/proxy-ba-lan 301
	redir /tat-ca-khu-vuc/poland /tat-ca-khu-vuc/proxy-ba-lan 301
	redir /tat-ca-khu-vuc/pt /tat-ca-khu-vuc/proxy-bo-dao-nha 301
	redir /tat-ca-khu-vuc/portugal /tat-ca-khu-vuc/proxy-bo-dao-nha 301
	redir /tat-ca-khu-vuc/pr /tat-ca-khu-vuc/proxy-puerto-rico 301
	redir /tat-ca-khu-vuc/puerto-rico /tat-ca-khu-vuc/proxy-puerto-rico 301
	redir /tat-ca-khu-vuc/qa /tat-ca-khu-vuc/proxy-qatar 301
	redir /tat-ca-khu-vuc/qatar /tat-ca-khu-vuc/proxy-qatar 301
	redir /tat-ca-khu-vuc/ro /tat-ca-khu-vuc/proxy-romania 301
	redir /tat-ca-khu-vuc/romania /tat-ca-khu-vuc/proxy-romania 301
	redir /tat-ca-khu-vuc/ru /tat-ca-khu-vuc/proxy-nga 301
	redir /tat-ca-khu-vuc/russia /tat-ca-khu-vuc/proxy-nga 301
	redir /tat-ca-khu-vuc/rw /tat-ca-khu-vuc/proxy-rwanda 301
	redir /tat-ca-khu-vuc/rwanda /tat-ca-khu-vuc/proxy-rwanda 301
	redir /tat-ca-khu-vuc/kn /tat-ca-khu-vuc/proxy-saint-kitts 301
	redir /tat-ca-khu-vuc/saint-kitts-and-nevis /tat-ca-khu-vuc/proxy-saint-kitts 301
	redir /tat-ca-khu-vuc/lc /tat-ca-khu-vuc/proxy-saint-lucia 301
	redir /tat-ca-khu-vuc/saint-lucia /tat-ca-khu-vuc/proxy-saint-lucia 301
	redir /tat-ca-khu-vuc/vc /tat-ca-khu-vuc/proxy-saint-vincent 301
	redir /tat-ca-khu-vuc/saint-vincent /tat-ca-khu-vuc/proxy-saint-vincent 301
	redir /tat-ca-khu-vuc/sm /tat-ca-khu-vuc/proxy-san-marino 301
	redir /tat-ca-khu-vuc/san-marino /tat-ca-khu-vuc/proxy-san-marino 301
	redir /tat-ca-khu-vuc/sa /tat-ca-khu-vuc/proxy-a-rap-xe-ut 301
	redir /tat-ca-khu-vuc/saudi-arabia /tat-ca-khu-vuc/proxy-a-rap-xe-ut 301
	redir /tat-ca-khu-vuc/sn /tat-ca-khu-vuc/proxy-senegal 301
	redir /tat-ca-khu-vuc/senegal /tat-ca-khu-vuc/proxy-senegal 301
	redir /tat-ca-khu-vuc/rs /tat-ca-khu-vuc/proxy-serbia 301
	redir /tat-ca-khu-vuc/serbia /tat-ca-khu-vuc/proxy-serbia 301
	redir /tat-ca-khu-vuc/sc /tat-ca-khu-vuc/proxy-seychelles 301
	redir /tat-ca-khu-vuc/seychelles /tat-ca-khu-vuc/proxy-seychelles 301
	redir /tat-ca-khu-vuc/sl /tat-ca-khu-vuc/proxy-sierra-leone 301
	redir /tat-ca-khu-vuc/sierra-leone /tat-ca-khu-vuc/proxy-sierra-leone 301
	redir /tat-ca-khu-vuc/sg /tat-ca-khu-vuc/proxy-singapore 301
	redir /tat-ca-khu-vuc/singapore /tat-ca-khu-vuc/proxy-singapore 301
	redir /tat-ca-khu-vuc/sk /tat-ca-khu-vuc/proxy-slovakia 301
	redir /tat-ca-khu-vuc/slovakia /tat-ca-khu-vuc/proxy-slovakia 301
	redir /tat-ca-khu-vuc/si /tat-ca-khu-vuc/proxy-slovenia 301
	redir /tat-ca-khu-vuc/slovenia /tat-ca-khu-vuc/proxy-slovenia 301
	redir /tat-ca-khu-vuc/so /tat-ca-khu-vuc/proxy-somalia 301
	redir /tat-ca-khu-vuc/somalia /tat-ca-khu-vuc/proxy-somalia 301
	redir /tat-ca-khu-vuc/za /tat-ca-khu-vuc/proxy-nam-phi 301
	redir /tat-ca-khu-vuc/south-africa /tat-ca-khu-vuc/proxy-nam-phi 301
	redir /tat-ca-khu-vuc/kr /tat-ca-khu-vuc/proxy-han-quoc 301
	redir /tat-ca-khu-vuc/south-korea /tat-ca-khu-vuc/proxy-han-quoc 301
	redir /tat-ca-khu-vuc/ss /tat-ca-khu-vuc/proxy-nam-sudan 301
	redir /tat-ca-khu-vuc/south-sudan /tat-ca-khu-vuc/proxy-nam-sudan 301
	redir /tat-ca-khu-vuc/es /tat-ca-khu-vuc/proxy-tay-ban-nha 301
	redir /tat-ca-khu-vuc/spain /tat-ca-khu-vuc/proxy-tay-ban-nha 301
	redir /tat-ca-khu-vuc/lk /tat-ca-khu-vuc/proxy-sri-lanka 301
	redir /tat-ca-khu-vuc/sri-lanka /tat-ca-khu-vuc/proxy-sri-lanka 301
	redir /tat-ca-khu-vuc/sd /tat-ca-khu-vuc/proxy-sudan 301
	redir /tat-ca-khu-vuc/sudan /tat-ca-khu-vuc/proxy-sudan 301
	redir /tat-ca-khu-vuc/sr /tat-ca-khu-vuc/proxy-suriname 301
	redir /tat-ca-khu-vuc/suriname /tat-ca-khu-vuc/proxy-suriname 301
	redir /tat-ca-khu-vuc/se /tat-ca-khu-vuc/proxy-thuy-dien 301
	redir /tat-ca-khu-vuc/sweden /tat-ca-khu-vuc/proxy-thuy-dien 301
	redir /tat-ca-khu-vuc/ch /tat-ca-khu-vuc/proxy-thuy-si 301
	redir /tat-ca-khu-vuc/switzerland /tat-ca-khu-vuc/proxy-thuy-si 301
	redir /tat-ca-khu-vuc/sy /tat-ca-khu-vuc/proxy-syria 301
	redir /tat-ca-khu-vuc/syria /tat-ca-khu-vuc/proxy-syria 301
	redir /tat-ca-khu-vuc/tw /tat-ca-khu-vuc/proxy-dai-loan 301
	redir /tat-ca-khu-vuc/taiwan /tat-ca-khu-vuc/proxy-dai-loan 301
	redir /tat-ca-khu-vuc/tj /tat-ca-khu-vuc/proxy-tajikistan 301
	redir /tat-ca-khu-vuc/tajikistan /tat-ca-khu-vuc/proxy-tajikistan 301
	redir /tat-ca-khu-vuc/tz /tat-ca-khu-vuc/proxy-tanzania 301
	redir /tat-ca-khu-vuc/tanzania /tat-ca-khu-vuc/proxy-tanzania 301
	redir /tat-ca-khu-vuc/th /tat-ca-khu-vuc/proxy-thai-lan 301
	redir /tat-ca-khu-vuc/thailand /tat-ca-khu-vuc/proxy-thai-lan 301
	redir /tat-ca-khu-vuc/tg /tat-ca-khu-vuc/proxy-togo 301
	redir /tat-ca-khu-vuc/togo /tat-ca-khu-vuc/proxy-togo 301
	redir /tat-ca-khu-vuc/tt /tat-ca-khu-vuc/proxy-trinidad 301
	redir /tat-ca-khu-vuc/trinidad-and-tobago /tat-ca-khu-vuc/proxy-trinidad 301
	redir /tat-ca-khu-vuc/tn /tat-ca-khu-vuc/proxy-tunisia 301
	redir /tat-ca-khu-vuc/tunisia /tat-ca-khu-vuc/proxy-tunisia 301
	redir /tat-ca-khu-vuc/tr /tat-ca-khu-vuc/proxy-tho-nhi-ky 301
	redir /tat-ca-khu-vuc/turkey /tat-ca-khu-vuc/proxy-tho-nhi-ky 301
	redir /tat-ca-khu-vuc/tm /tat-ca-khu-vuc/proxy-turkmenistan 301
	redir /tat-ca-khu-vuc/turkmenistan /tat-ca-khu-vuc/proxy-turkmenistan 301
	redir /tat-ca-khu-vuc/ug /tat-ca-khu-vuc/proxy-uganda 301
	redir /tat-ca-khu-vuc/uganda /tat-ca-khu-vuc/proxy-uganda 301
	redir /tat-ca-khu-vuc/ua /tat-ca-khu-vuc/proxy-ukraine 301
	redir /tat-ca-khu-vuc/ukraine /tat-ca-khu-vuc/proxy-ukraine 301
	redir /tat-ca-khu-vuc/uy /tat-ca-khu-vuc/proxy-uruguay 301
	redir /tat-ca-khu-vuc/uruguay /tat-ca-khu-vuc/proxy-uruguay 301
	redir /tat-ca-khu-vuc/uz /tat-ca-khu-vuc/proxy-uzbekistan 301
	redir /tat-ca-khu-vuc/uzbekistan /tat-ca-khu-vuc/proxy-uzbekistan 301
	redir /tat-ca-khu-vuc/va /tat-ca-khu-vuc/proxy-vatican 301
	redir /tat-ca-khu-vuc/vatican-city /tat-ca-khu-vuc/proxy-vatican 301
	redir /tat-ca-khu-vuc/ve /tat-ca-khu-vuc/proxy-venezuela 301
	redir /tat-ca-khu-vuc/venezuela /tat-ca-khu-vuc/proxy-venezuela 301
	redir /tat-ca-khu-vuc/vn /tat-ca-khu-vuc/proxy-viet-nam 301
	redir /tat-ca-khu-vuc/vietnam /tat-ca-khu-vuc/proxy-viet-nam 301
	redir /tat-ca-khu-vuc/ye /tat-ca-khu-vuc/proxy-yemen 301
	redir /tat-ca-khu-vuc/yemen /tat-ca-khu-vuc/proxy-yemen 301
	redir /tat-ca-khu-vuc/zm /tat-ca-khu-vuc/proxy-zambia 301
	redir /tat-ca-khu-vuc/zambia /tat-ca-khu-vuc/proxy-zambia 301
	redir /tat-ca-khu-vuc/zw /tat-ca-khu-vuc/proxy-zimbabwe 301
	redir /tat-ca-khu-vuc/zimbabwe /tat-ca-khu-vuc/proxy-zimbabwe 301
	handle_path /uploads/* {
		root * /srv/uploads
		file_server
	}
	@slash path_regexp slash ^/([^/\\].*?)/+$
	redir @slash /{re.slash.1} 308
	@chiase path_regexp chiase ^/chia-se/[^/]+
	handle @chiase {
		root * /srv/web
		try_files {path}.html
		file_server
	}
	@country path_regexp country ^/tat-ca-khu-vuc/
	handle @country {
		root * /srv/web
		try_files {path}.html {path}
		file_server
	}
	@product path_regexp product ^/tat-ca-san-pham/([^/]+-[0-9]+)/?$
	handle @product {
		root * /srv/web
		try_files /tat-ca-san-pham/{re.product.1}.html
		file_server
	}
	@cat path_regexp cat ^/tat-ca-san-pham/(.+)$
	handle @cat {
		root * /srv/web
		try_files /tat-ca-san-pham/{re.cat.1}.html /tat-ca-san-pham.html
		file_server
	}
	@chat path_regexp chat ^/tin-nhan/
	handle @chat {
		root * /srv/web
		rewrite * /tin-nhan.html
		file_server
	}
	handle {
		root * /srv/web
		try_files {path} {path}.html {path}/index.html
		file_server
	}
	handle_errors {
		root * /srv/web
		rewrite * /404.html
		file_server
	}
}
EOF

NET=$(docker inspect platform-caddy -f '{{range $k,$v := .NetworkSettings.Networks}}{{$k}} {{end}}' | awk '{print $1}')
echo "CADDY_NET=$NET"
docker rm -f vuaproxy-static >/dev/null 2>&1 || true
docker run -d --name vuaproxy-static --restart unless-stopped --network "$NET" \
  -v /var/www/vuaproxy-web:/srv/web:ro \
  -v /var/www/vuaproxy/uploads:/srv/uploads:ro \
  -v /tmp/vuaproxy-static.Caddyfile:/etc/caddy/Caddyfile:ro \
  caddy:2-alpine >/dev/null
sleep 2
STATIC_UP=vuaproxy-static:3102
# Avoid SIGPIPE (141) under `set -e` when piping to head
docker exec platform-caddy wget -qO- --timeout=3 "http://$STATIC_UP/" 2>/dev/null | head -c 120 || true
echo
TITLE0=$(docker exec platform-caddy wget -qO- --timeout=3 "http://$STATIC_UP/" 2>/dev/null | tr '\n' ' ' | grep -oE '<title>[^<]+' | head -1 || true)
echo "static_title=$TITLE0"
test -n "$TITLE0"
echo "$TITLE0" | grep -qi 'Vua Proxy'
echo "$TITLE0" | grep -qi 'Vua MMO' && { echo "BAD static sidecar still Vua MMO"; exit 1; } || true

pm2 delete vuaproxy-web >/dev/null 2>&1 || true
pm2 restart vuaproxy-api --update-env || true
pm2 save || true
sleep 1
curl -sS http://127.0.0.1:3101/health; echo

CADDY=/srv/platform/infra/caddy/Caddyfile
cp -a "$CADDY" "$CADDY.bak.vuaproxy.host.$(date +%s)"

# Never restore an old Caddyfile backup here — that can wipe vuammo / other co-tenant
# site blocks. Only strip + re-inject vuaproxy snippets below.

STATIC_UP=vuaproxy-static:3102
python3 - "$HOSTIP" "$STATIC_UP" <<'PY'
from pathlib import Path
import re, sys
hostip = sys.argv[1]
static_up = sys.argv[2]
p = Path("/srv/platform/infra/caddy/Caddyfile")
text = p.read_text()

text = re.sub(r"\n?\(vuaproxy_api\) \{[\s\S]*?\n\}\n*", "\n", text)
text = re.sub(r"\n\timport vuaproxy_api", "", text)
text = re.sub(r"\nwww\.vuaproxy\.cloud,\s*vuaproxy\.cloud \{[\s\S]*?\n\}\n*", "\n", text)
text = re.sub(r"\nadmin\.vuaproxy\.cloud \{[\s\S]*?\n\}\n*", "\n", text)
text = re.sub(
    r"\n\t# --- vuaproxy host handlers ---[\s\S]*?\n\t# --- end vuaproxy host handlers ---\n",
    "\n",
    text,
)

snippet = f"""
(vuaproxy_api) {{
	handle_path /vuaproxy-api* {{
		header {{
			-Content-Encoding
		}}
		reverse_proxy {hostip}:3101 {{
			header_up Accept-Encoding identity
			header_up Host {{host}}
		}}
	}}
	handle_path /vuaproxy-uploads* {{
		uri strip_prefix /vuaproxy-uploads
		rewrite * /uploads{{uri}}
		reverse_proxy {static_up}
	}}
}}
"""

def insert_after_global(src, block):
    s = src.lstrip("\ufeff")
    if s.startswith("{"):
        depth = 0
        for i, ch in enumerate(s):
            if ch == "{":
                depth += 1
            elif ch == "}":
                depth -= 1
                if depth == 0:
                    lead = src[: len(src) - len(s)]
                    return lead + s[: i + 1] + "\n" + block + s[i + 1 :]
    return block + "\n" + src

text = insert_after_global(text, snippet)

def ensure_import(marker):
    global text
    i = text.find(marker)
    if i < 0:
        return
    j = text.find("{", i)
    if j < 0:
        return
    if "import vuaproxy_api" in text[j : j + 800]:
        return
    text = text[: j + 1] + "\n\timport vuaproxy_api" + text[j + 1 :]

ensure_import(":80 {")
ensure_import("http://187.127.207.14 {")
ensure_import("srv1828363.hstgr.cloud {")

handlers = f"""
	# --- vuaproxy host handlers ---
	@vuaproxy host www.vuaproxy.cloud vuaproxy.cloud
	handle @vuaproxy {{
		handle /api/* {{
			uri strip_prefix /api
			header {{
				-Content-Encoding
			}}
			reverse_proxy {hostip}:3101 {{
				header_up Accept-Encoding identity
				header_up Host {{host}}
			}}
		}}
		handle {{
			reverse_proxy {static_up}
		}}
	}}
	@vuaproxy_admin host admin.vuaproxy.cloud
	handle @vuaproxy_admin {{
		header X-Robots-Tag "noindex, nofollow"
		handle /api/* {{
			uri strip_prefix /api
			header {{
				-Content-Encoding
			}}
			reverse_proxy {hostip}:3101 {{
				header_up Accept-Encoding identity
				header_up Host {{host}}
			}}
		}}
		handle {{
			reverse_proxy {static_up}
		}}
	}}
	# --- end vuaproxy host handlers ---
"""

i = text.find(":80 {")
if i < 0:
    raise SystemExit("no :80 block")
j = text.find("{", i)
insert_at = j + 1
nl = text.find("\n", j)
if nl > 0:
    insert_at = nl + 1
text = text[:insert_at] + handlers + text[insert_at:]
p.write_text(text)
print("injected host handlers into :80 (static via", static_up, ")")
PY

# HTTPS for Cloudflare Full (strict): public Let's Encrypt certs, not tls internal.
python3 - "$HOSTIP" "$STATIC_UP" <<'PY'
from pathlib import Path
import re, sys
hostip, static_up = sys.argv[1], sys.argv[2]
p = Path("/srv/platform/infra/caddy/Caddyfile")
text = p.read_text()
text = re.sub(r"\nwww\.vuaproxy\.cloud,\s*vuaproxy\.cloud \{[\s\S]*?\n\}\n*", "\n", text)
text = re.sub(r"\nadmin\.vuaproxy\.cloud \{[\s\S]*?\n\}\n*", "\n", text)
site = f"""
www.vuaproxy.cloud, vuaproxy.cloud {{
	encode gzip
	handle /api/* {{
		uri strip_prefix /api
		header {{
			-Content-Encoding
		}}
		reverse_proxy {hostip}:3101 {{
			header_up Accept-Encoding identity
			header_up Host {{host}}
		}}
	}}
	handle {{
		reverse_proxy {static_up}
	}}
}}

admin.vuaproxy.cloud {{
	encode gzip
	header X-Robots-Tag "noindex, nofollow"
	handle /api/* {{
		uri strip_prefix /api
		header {{
			-Content-Encoding
		}}
		reverse_proxy {hostip}:3101 {{
			header_up Accept-Encoding identity
			header_up Host {{host}}
		}}
	}}
	handle {{
		reverse_proxy {static_up}
	}}
}}
"""
p.write_text(text.rstrip() + "\n" + site + "\n")
print("HTTPS public TLS site blocks written")
PY

docker exec platform-caddy caddy validate --config /etc/caddy/Caddyfile
docker exec platform-caddy caddy reload --config /etc/caddy/Caddyfile
sleep 2

echo ===VERIFY===
API=$(curl -sS -m 5 -H 'Host: www.vuaproxy.cloud' http://127.0.0.1/api/health || true)
echo "api=$API"
echo "$API" | grep -q '"ok":true'
TITLE=$(curl -sS -m 5 -H 'Host: www.vuaproxy.cloud' http://127.0.0.1/ | tr '\n' ' ' | grep -oE '<title>[^<]+' | head -1 || true)
echo "title=$TITLE"
echo "$TITLE" | grep -qiE 'Vua Proxy|Proxy|Vua MMO|vuaproxy'
curl -sS -m 5 -o /dev/null -w 'home %{http_code}\n' -H 'Host: www.vuaproxy.cloud' http://127.0.0.1/
curl -sS -m 5 -o /dev/null -w 'admin %{http_code}\n' -H 'Host: admin.vuaproxy.cloud' http://127.0.0.1/admin.html
curl -sS -m 5 -H 'Host: www.vuaproxy.cloud' -X POST http://127.0.0.1/api/payos/webhook -H 'Content-Type: application/json' -d '{}'; echo
echo ===VERIFY_HTTPS===
curl -skS -m 8 -o /dev/null -w 'https-home %{http_code}\n' --resolve vuaproxy.cloud:443:127.0.0.1 https://vuaproxy.cloud/ || true
curl -skS -m 8 -w 'https-health %{http_code} ' --resolve vuaproxy.cloud:443:127.0.0.1 https://vuaproxy.cloud/api/health || true
echo
curl -skS -m 8 -o /dev/null -w 'https-admin %{http_code}\n' --resolve admin.vuaproxy.cloud:443:127.0.0.1 https://admin.vuaproxy.cloud/admin.html || true
echo CADDY_CLEAN_OK
