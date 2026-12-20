# Main website
resource "namedotcom_record" "record__983532" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "A"
  answer      = "104.198.14.52"
}

# Main website
resource "namedotcom_record" "record_www_983538" {
  domain_name = "nycmesh.net"
  host        = "www"
  record_type = "CNAME"
  answer      = "clever-shannon-d43dce.netlify.com"
}

# Future subdomain for the wiki
resource "namedotcom_record" "record_wiki_1031824" {
  domain_name = "nycmesh.net"
  host        = "wiki"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

# SPF (email)
resource "namedotcom_record" "record__983545" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "TXT"
  answer      = "v=spf1 include:mailgun.org include:servers.mcsv.net ~all"
}

# DMARC (email)
resource "namedotcom_record" "record__dmarc_3745600" {
  domain_name = "nycmesh.net"
  host        = "_dmarc"
  record_type = "TXT"
  answer      = "v=DMARC1; p=none"
}

# DKIM (email)
resource "namedotcom_record" "record_k1_domainkey_3735562" {
  domain_name = "nycmesh.net"
  host        = "k1._domainkey"
  record_type = "CNAME"
  answer      = "dkim.mcsv.net"
}

# MX record for email
resource "namedotcom_record" "record__983546" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "MX"
  answer      = "mxa.mailgun.org"
}

# MX record for email
resource "namedotcom_record" "record__983547" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "MX"
  answer      = "mxb.mailgun.org"
}

# Site verification for mailgun. Only modify if you know what you're doing.
resource "namedotcom_record" "record_pic_domainkey_1171425" {
  domain_name = "nycmesh.net"
  host        = "pic._domainkey"
  record_type = "TXT"
  answer      = "k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDSJLcgGjVDfFSpXdVnaz0DdvJeRj7yhcuJjXRUV85TeEOCbNgDcVQXrVJeC/J0z8iiwJAl9gDEf8L729r54VJ/y8ml+xxjIp3hDBIm0Pg9TiTVGO9kif9RlW2unIrGKw2CrE7xM7vZcpw2FQt3fJwZtZ8zBOn68sIU9stR9MUG+QIDAQAB"
}

# Email subdomain
resource "namedotcom_record" "record_email_1171426" {
  domain_name = "nycmesh.net"
  host        = "email"
  record_type = "CNAME"
  answer      = "mailgun.org"
}

resource "namedotcom_record" "record__now_3070265" {
  domain_name = "nycmesh.net"
  host        = "_now"
  record_type = "TXT"
  answer      = "f12798020e735de0ae0fac869c386d7e676ac3b828953712b0f28bd718848c14"
}

# Docs site
resource "namedotcom_record" "record_docs_3526857" {
  domain_name = "nycmesh.net"
  host        = "docs"
  record_type = "CNAME"
  answer      = "quirky-edison-0960a5.netlify.com"
}

# OS Ticket (IPv4)
resource "namedotcom_record" "record_support_3588805" {
  domain_name = "nycmesh.net"
  host        = "support"
  record_type = "A"
  answer      = "165.227.70.230"
}

# OS Ticket (IPv6)
resource "namedotcom_record" "record_support_3588806" {
  domain_name = "nycmesh.net"
  host        = "support"
  record_type = "AAAA"
  answer      = "2604:a880:800:10::9f0:3001"
}

# Dev OS Ticket
resource "namedotcom_record" "record_devsupport_4727325" {
  domain_name = "nycmesh.net"
  host        = "devsupport"
  record_type = "A"
  answer      = "157.245.9.130"
}

# rDNS
resource "namedotcom_record" "record_ipv4_3588972" {
  domain_name = "nycmesh.net"
  host        = "ipv4"
  record_type = "NS"
  answer      = "ns-518.awsdns-00.net"
}

# rDNS
resource "namedotcom_record" "record_ipv4_3588978" {
  domain_name = "nycmesh.net"
  host        = "ipv4"
  record_type = "NS"
  answer      = "ns-1709.awsdns-21.co.uk"
}

# rDNS
resource "namedotcom_record" "record_ipv4_3588980" {
  domain_name = "nycmesh.net"
  host        = "ipv4"
  record_type = "NS"
  answer      = "ns-432.awsdns-54.com"
}

# rDNS
resource "namedotcom_record" "record_ipv4_3588982" {
  domain_name = "nycmesh.net"
  host        = "ipv4"
  record_type = "NS"
  answer      = "ns-1346.awsdns-40.org"
}

resource "namedotcom_record" "record_donate2_3618629" {
  domain_name = "nycmesh.net"
  host        = "donate2"
  record_type = "A"
  answer      = "165.227.181.4"
}

resource "namedotcom_record" "record_unifi_3862748" {
  domain_name = "nycmesh.net"
  host        = "unifi"
  record_type = "A"
  answer      = "10.70.90.158"
}

# NS record for the authoritative servers for mesh.nycmesh.net at SN3 + SN10
# nycmesh-713-dns-auth-3
# nycmesh-10-dns-auth-6
resource "namedotcom_record" "mesh_ns_nycmesh-713-dns-auth-3" {
  domain_name = "nycmesh.net"
  host        = "mesh"
  record_type = "NS"
  answer      = "nycmesh-713-dns-auth-3.nycmesh.net"
}

# Authoritative DNS server for the mesh.nycmesh.net zone at SN3
resource "namedotcom_record" "nycmesh-713-dns-auth-3" {
  domain_name = "nycmesh.net"
  host        = "nycmesh-713-dns-auth-3"
  record_type = "A"
  answer      = "199.170.132.47"
}

# Authoritative DNS server for the mesh.nycmesh.net zone at SN10
resource "namedotcom_record" "nycmesh-10-dns-auth-6" {
  domain_name = "nycmesh.net"
  host        = "nycmesh-10-dns-auth-6"
  record_type = "A"
  answer      = "199.170.132.47"
}

# NS record for the authoritative servers for mesh.nycmesh.net at SN10 + SN3
# nycmesh-713-dns-auth-4
# nycmesh-10-dns-auth-5
resource "namedotcom_record" "mesh_ns_nycmesh-10-dns-auth-5" {
  domain_name = "nycmesh.net"
  host        = "mesh"
  record_type = "NS"
  answer      = "nycmesh-10-dns-auth-5.nycmesh.net"
}

# Authoritative DNS server for the mesh.nycmesh.net zone at SN3
resource "namedotcom_record" "nycmesh-713-dns-auth-4" {
  domain_name = "nycmesh.net"
  host        = "nycmesh-713-dns-auth-4"
  record_type = "A"
  answer      = "23.158.16.23"
}

# Authoritative DNS server for the mesh.nycmesh.net zone at SN10
resource "namedotcom_record" "nycmesh-10-dns-auth-5" {
  domain_name = "nycmesh.net"
  host        = "nycmesh-10-dns-auth-5"
  record_type = "A"
  answer      = "23.158.16.23"
}

# Slack redirect
# https://github.com/nycmeshnet/slack-redirect
# https://slack.nycmesh.net to github pages 1/4
resource "namedotcom_record" "slack_108" {
  domain_name = "nycmesh.net"
  host        = "slack"
  record_type = "A"
  answer      = "185.199.108.153"
}

# https://slack.nycmesh.net to github pages 2/4
resource "namedotcom_record" "slack_109" {
  domain_name = "nycmesh.net"
  host        = "slack"
  record_type = "A"
  answer      = "185.199.109.153"
}

# https://slack.nycmesh.net to github pages 3/4
resource "namedotcom_record" "slack_110" {
  domain_name = "nycmesh.net"
  host        = "slack"
  record_type = "A"
  answer      = "185.199.110.153"
}

# https://slack.nycmesh.net to github pages 4/4
resource "namedotcom_record" "slack_111" {
  domain_name = "nycmesh.net"
  host        = "slack"
  record_type = "A"
  answer      = "185.199.111.153"
}

# https://configgen.nycmesh.net to github pages 1/4
resource "namedotcom_record" "record__configgen108" {
  domain_name = "nycmesh.net"
  host        = "configgen"
  record_type = "A"
  answer      = "185.199.108.153"
}

# https://configgen.nycmesh.net to github pages 2/4
resource "namedotcom_record" "record__configgen109" {
  domain_name = "nycmesh.net"
  host        = "configgen"
  record_type = "A"
  answer      = "185.199.109.153"
}

# https://configgen.nycmesh.net to github pages 3/4
resource "namedotcom_record" "record__configgen110" {
  domain_name = "nycmesh.net"
  host        = "configgen"
  record_type = "A"
  answer      = "185.199.110.153"
}

# https://configgen.nycmesh.net to github pages 4/4
resource "namedotcom_record" "record__configgen111" {
  domain_name = "nycmesh.net"
  host        = "configgen"
  record_type = "A"
  answer      = "185.199.111.153"
}

# Redirects to https://github.com/meshcenter/mesh-api
resource "namedotcom_record" "record_api_7081451" {
  domain_name = "nycmesh.net"
  host        = "api"
  record_type = "CNAME"
  answer      = "nycmesh-api.netlify.com"
}

# Dashboard service (DigitalOcean)
resource "namedotcom_record" "record_dashboard_7092840" {
  domain_name = "nycmesh.net"
  host        = "dashboard"
  record_type = "CNAME"
  answer      = "nycmesh-dashboard.netlify.com"
}

# Site verification for github. Only modify if you know what you're doing.
resource "namedotcom_record" "record__github-challenge-nycmeshnet_194338752" {
  domain_name = "nycmesh.net"
  host        = "_github-challenge-nycmeshnet"
  record_type = "TXT"
  answer      = "91a37d19f2"
}

# Site verification for google. Only modify if you know what you're doing.
resource "namedotcom_record" "record__2193735" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "TXT"
  answer      = "google-site-verification=ZqOjueV-PhiukY-NDTf8CbGOPFwzGqeeIwmDQC-ZdRc"
}

# Site verification for google. Only modify if you know what you're doing.
resource "namedotcom_record" "record__3686691" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "TXT"
  answer      = "google-site-verification=bpTWn9VyMNrKSypwCvf-lWaiuO3IuTay6cqvKVud1po"
}

# Site verification for google. Only modify if you know what you're doing.
resource "namedotcom_record" "record__206768814" {
  domain_name = "nycmesh.net"
  host        = ""
  record_type = "TXT"
  answer      = "google-site-verification=-6nHnrb5t1xNkD9zHiJm9hYTlAP7seIk-WLVaB1OveU"
}

# Mastodon
resource "namedotcom_record" "record_mastodon_219371939" {
  domain_name = "nycmesh.net"
  host        = "mastodon"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

# Alternate domain for for Mastodon
resource "namedotcom_record" "record_social_219371944" {
  domain_name = "nycmesh.net"
  host        = "social"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

resource "namedotcom_record" "gsg_displays" {
  domain_name = "nycmesh.net"
  host        = "gsg-displays"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

# Typo helper for Mastodon
resource "namedotcom_record" "record_mastadon_219988024" {
  domain_name = "nycmesh.net"
  host        = "mastadon"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

# Stripe redirect to github pages 1/4
resource "namedotcom_record" "stripeportal_108" {
  domain_name = "nycmesh.net"
  host        = "stripeportal"
  record_type = "A"
  answer      = "185.199.108.153"
}

# Stripe redirect to github pages 2/4
resource "namedotcom_record" "stripeportal_109" {
  domain_name = "nycmesh.net"
  host        = "stripeportal"
  record_type = "A"
  answer      = "185.199.109.153"
}

# Stripe redirect to github pages 3/4
resource "namedotcom_record" "stripeportal_110" {
  domain_name = "nycmesh.net"
  host        = "stripeportal"
  record_type = "A"
  answer      = "185.199.110.153"
}

# Stripe redirect to github pages 4/4
resource "namedotcom_record" "stripeportal_111" {
  domain_name = "nycmesh.net"
  host        = "stripeportal"
  record_type = "A"
  answer      = "185.199.111.153"
}

# Invoice Ninja
resource "namedotcom_record" "record_ninja_226273090" {
  domain_name = "nycmesh.net"
  host        = "ninja"
  record_type = "A"
  answer      = "165.227.70.230"
}

# Status page
resource "namedotcom_record" "record_status_238885567" {
  domain_name = "nycmesh.net"
  host        = "status"
  record_type = "A"
  answer      = "164.92.117.225"
}

resource "namedotcom_record" "record_status_www" {
  domain_name = "nycmesh.net"
  host        = "www.status"
  record_type = "CNAME"
  answer      = "status.nycmesh.net"
}

# Test record, feel free to remove
resource "namedotcom_record" "record__123" {
  answer      = "127.0.0.1"
  domain_name = "nycmesh.net"
  host        = "jamestest"
  record_type = "A"
}

###### k8s stateless services ######
resource "namedotcom_record" "k8s_stateless_services_prod" {
  domain_name = "nycmesh.net"
  host        = "k8s-stateless-prod"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

resource "namedotcom_record" "k8s_stateless_services_dev" {
  domain_name = "nycmesh.net"
  host        = "k8s-stateless-dev"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

###### Meshdb Prod ######
resource "namedotcom_record" "meshdb_prod_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-prod-sn3"
  record_type = "A"
  answer      = "199.170.132.45"
}

resource "namedotcom_record" "meshdb_prod_sn10_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-prod-sn10"
  record_type = "A"
  answer      = "23.158.16.22"
}

resource "namedotcom_record" "meshdb_prod3_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-prod3"
  record_type = "A"
  answer      = "23.158.16.20"
}

resource "namedotcom_record" "meshdb_prod4_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-prod4"
  record_type = "A"
  answer      = "23.158.16.16"
}

resource "namedotcom_record" "meshdb_prod_sn10_meshdb" {
  domain_name = "nycmesh.net"
  host        = "sn10temp"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn10.nycmesh.net"
}

resource "namedotcom_record" "meshdb_prod_meshdb" {
  domain_name = "nycmesh.net"
  host        = "db"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

resource "namedotcom_record" "meshdb_prod_adminmap" {
  domain_name = "nycmesh.net"
  host        = "adminmap.db"
  record_type = "CNAME"
  answer      = "k8s-stateless-prod.nycmesh.net"
}

resource "namedotcom_record" "meshdb_prod_los-backend" {
  domain_name = "nycmesh.net"
  host        = "los-backend.db"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod-sn3.nycmesh.net"
}

resource "namedotcom_record" "record_los_6530453" {
  domain_name = "nycmesh.net"
  host        = "los"
  record_type = "CNAME"
  answer      = "k8s-stateless-prod.nycmesh.net"
}

resource "namedotcom_record" "meshdb_prod_forms" {
  domain_name = "nycmesh.net"
  host        = "forms"
  record_type = "CNAME"
  answer      = "k8s-stateless-prod.nycmesh.net"
}

# Public grafana
resource "namedotcom_record" "record_stats_cname" {
  domain_name = "nycmesh.net"
  host        = "stats"
  record_type = "CNAME"
  answer      = "k8s-stateless-prod.nycmesh.net"
}

###### Meshdb Dev ######
resource "namedotcom_record" "meshdb_dev_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-jon-sn3"
  record_type = "A"
  answer      = "199.170.132.46"
}

resource "namedotcom_record" "devdb" {
  domain_name = "nycmesh.net"
  host        = "devdb"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "map-v2" {
  domain_name = "nycmesh.net"
  host        = "map-v2"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "pano" {
  domain_name = "nycmesh.net"
  host        = "pano"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "pano_api" {
  domain_name = "nycmesh.net"
  host        = "api.pano"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "img" {
  domain_name = "nycmesh.net"
  host        = "img"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "woodpecker" {
  domain_name = "nycmesh.net"
  host        = "woodpecker"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "woodpecker-prod4" {
  domain_name = "nycmesh.net"
  host        = "woodpecker-prod4"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod4.nycmesh.net"
}

resource "namedotcom_record" "keycloak" {
  domain_name = "nycmesh.net"
  host        = "keycloak"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "devpano" {
  domain_name = "nycmesh.net"
  host        = "devpano"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "devpano_api" {
  domain_name = "nycmesh.net"
  host        = "api.devpano"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "devimg" {
  domain_name = "nycmesh.net"
  host        = "devimg"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "devdb_all" {
  domain_name = "nycmesh.net"
  host        = "*.devdb"
  record_type = "CNAME"
  answer      = "kubernetes-lb-jon-sn3.nycmesh.net"
}

###### Meshdb Gamma ######
resource "namedotcom_record" "meshdb_gamma_k8s_lb" {
  domain_name = "nycmesh.net"
  host        = "kubernetes-lb-gamma-jon-sn3"
  record_type = "A"
  answer      = "199.170.132.42"
}

resource "namedotcom_record" "gammadb" {
  domain_name = "nycmesh.net"
  host        = "gammadb"
  record_type = "CNAME"
  answer      = "kubernetes-lb-gamma-jon-sn3.nycmesh.net"
}

resource "namedotcom_record" "gammadb_all" {
  domain_name = "nycmesh.net"
  host        = "*.gammadb"
  record_type = "CNAME"
  answer      = "kubernetes-lb-gamma-jon-sn3.nycmesh.net"
}

###### Website Map ######
resource "namedotcom_record" "website_map" {
  domain_name = "nycmesh.net"
  host        = "map"
  record_type = "CNAME"
  answer      = "kubernetes-lb-prod3.nycmesh.net"
}

resource "namedotcom_record" "website_map_dev" {
  domain_name = "nycmesh.net"
  host        = "devmap"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

###### Element Matrix resourcece Map #####

resource "namedotcom_record" "ess_matrix" {
  domain_name = "nycmesh.net"
  host        = "matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

resource "namedotcom_record" "ess_admin" {
  domain_name = "nycmesh.net"
  host        = "admin.matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

resource "namedotcom_record" "ess_account" {
  domain_name = "nycmesh.net"
  host        = "account.matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

resource "namedotcom_record" "ess_chat" {
  domain_name = "nycmesh.net"
  host        = "chat.matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

resource "namedotcom_record" "ess_mrtc" {
  domain_name = "nycmesh.net"
  host        = "mrtc.matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

resource "namedotcom_record" "ess_synapse" {
  domain_name = "nycmesh.net"
  host        = "synapse.matrix"
  record_type = "CNAME"
  answer      = "k8s-stateless-dev.nycmesh.net"
}

# nyit sensor vm in SN3. #nyit-sensor-modeling in slack
resource "namedotcom_record" "nyit-ucm" {
  domain_name = "nycmesh.net"
  host        = "nyit-ucm"
  record_type = "A"
  answer      = "199.170.132.124"
}
