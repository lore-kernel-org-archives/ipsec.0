Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589378;
	b=e4ImdQ1ExR6eevxfav8M2puPxOYWivnyfigKQlpEKyZgl+UZRxEEHEpBl12w0NfkUE01
	 65sfLVsg2uC5Pa/Gw4+W1peHJwPvDzg/EODjM6UpPPi9AYedetHwyi4UqUG5gKvncQGrX
	 jhXCtocG8etM7ayKFEZBXSOZEFrEm0CCiKonTSZLZwJHJrfGyR/8klrlLQyX8N61s4gcc
	 wqBEJm7fDfpBr/6s5sj6IdI1g2Mjl8beXED4yC7kUB+rEezV/F3RKiSTGFmqUaGTX+RBY
	 QjaOxh4XVg57sdXOgz56uD/MnWNPMhyFqCi/JcHuGCLZZGF7tuVGie1ROaU3t7kTUkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
	b=EA9uB7+l4kf1tdxsdqq4Ecv0qJ2RnnTrwjAZ0QYl7aCK8u09zr7t+I0ypG+of0DuIguc
	 /jsMQoOrkR5gf3/eAz5rv4jhbB/3xOi2m+rsjOd1D81/SBBmdjz6O0wtQl/khF272JP7g
	 9CSwj2H/BJi7Za74PedHng71yCF2JNVXSNSjf2xOoeFX2lpDBV3tlkJ+nf8EA3IqLxh0h
	 ZcdJzqq0FzlOAEGrrTfZPwptyQ0tF6CuF3mCsiqxZV5f9m1qIQTti1UO28yjlWDlxaZIP
	 0BrD6UtpUF/FkBtW+VlRA6YYa4igqzXCIpC3MuaOgm/rAEdj9B7KRYJAPJTivHGmH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i8VtQkuG;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2AE60A2627
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 10:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2AE60A2627
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=i8VtQkuG
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2544500a12.0
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 02:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589376; x=1798194176; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
        b=i8VtQkuG/yHSmPhI6woRhr5S6Hgl69XKbR9gBYsl5eD5HPJa7t5W9aVr2+TY1vs8dj
         ier1KTxfMwc0r7OrvEp1z8QaprILi1pimL2WyIH41ykQrtMNOC+1F5IILYMj/RAwgYxn
         Dw4nQUr7WEV+xVtJiWHiz8uzl4IYed4uFRryk8p296hRtz+Vx5EdU7rGba7Rc42fJWbH
         sqDaDWSEzerFhG9hTiawut4NiPxM52FlvheRc2+F+UgdYyEMDNk98i9qLBxu20/LNWoe
         m8R16unN95dXFd1IbLjfpIzFR0GKVjY41H4cOAdvUSZxyzyaaTECqn2iLKseHCC7SPAx
         iEJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589376; x=1798194176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Kcb4OPjjjmH/2p0o40m2wqC5hlGlv+TxCLl7Ik1k4Y=;
        b=FTgBtswv1XYD0Y0qc2t0r35omry8yQ4KYV8P57k9tHIEwLH/3WX0DlUocLfHZ035AE
         y+zaH+BMjljp8rkUWXND6B1QPFq0/0VhwsWfr9X+1zIxHG0Lkij4NB7/fg9IuDIxSv1O
         JiDzx91Nn20WLK1s47JBL1ymT6UnSN212/JIpW758hjLEqftFfv095uDl3yBLjepRSei
         TZ+DgUR6sYH4xHdwYHejbGm3/XkVUEBiLnL8j6fsYisNv1edp139FNjt3atXO2Gg+hPa
         6NfreCRinmBevzz9I53Id4eXotpAVITtViv0/vmm4UxoWq2qhS3fiqchhMmR5eo7v0Cm
         hcsQ==
X-Forwarded-Encrypted: i=1; AL+hErEuV2Mh4H5N+RhVXLbMPBG5IhuVUVvM3YbhOVSLjYdlrYSv7vhWYG6cK2RIoI4em9Hds2792Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcJOFO64taGx7jBw1B9EVpna4c1pSp2g99U47BGPYUEOCiE70I
	7XhYythAz1qsQkHK9bRXfpya7yL7r7wzfNocLhCIXjGSNYJNQPNHT/3ZyXDUgvb4JA==
X-Gm-Gg: AZFdTZdV8Ps12ytFIPF1qyLV6hQTovkdJvRAHpK1FmJSWVKzgemI+IE38JWQVAgWmqI
	iGjB+SCiM9BOjrDgPCkHFcikNs/C5TgNUmLuRz4oZsi8An1RylAWHQJM99M5SbB6gG+Yp3gssXE
	tk+R3sz5/BXbVE/q7Ec60C7v+EhpenGiesZYfr4bIKifI4e005GggX27phbjY07/yg00Ec6P2Yt
	ETEgJkga5rsVFO1HiWlNh97m00kTf0j63amtMEgvg62JqQrTegir9TCA/Rt05whgfagwde4pwBH
	Exn/YMZCT8XRLzlMhtnybrrBwnWXzvSuw9C80L77GK4zz/E80afzJ7ALHFxzOiPKV5ojgRcMiR3
	LW6IVzN5hNvp0i431XGczmk1h1v9WGpEM+pKAoQExMsIevCy9aaH1hDTiYOz+lt6iRmaytbhPsG
	LlbZbvECMKKZaJ+TzMjRvrgntddKjDBa1bEBWhVaLEbZ/SIpWKNJqejN5mLI7gCJuiBLGAb1IE6
	06QcYKyZh+DONQMWBgElKWX+LlomwhKY56dYfsYn5hhrNUkj/wGNw8Brdj8Meef1S+Pka+X6U7m
	zzP2PGKvn9uMAuCPWKj0sSFl4FkGHadHbGHfo51zd6VOIRU8jPoJ5PFijmS4akaVoWGGGbPgVmU
	REFuInvnTS4TnI5VRp0Oe/i8NDMfJTQAMXw31VRKkwfJV0sDZoXMmFZda7LaHU41IFJYxJKVQzV
	m8aIz75EuMS18Hd0wCL2LlMaGIJexS5HTcsozoVW4y9/uooeylVoYTTlTN3tSOyrUuxl+vOlaAY
	8jQLfUUS91FFrsbju+sGdaVPW7b0KaKk5GwqGdorkbyvbFpYp2AuBCa4damjgd3+D/ghT5M0CM7
	0GZbJBAz03Q1D6u43SXbvR1IgoHlhyCbjk1TFwmtAXDBopXylX6XJPD4
X-Received: by 2002:a05:6402:1e90:b0:6c3:ad9d:f3d5 with SMTP id 4fb4d7f45d1cf-6cb34d8fcc5mr2939001a12.9.1797589376276;
        Fri, 18 Dec 2026 02:22:56 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:55 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 2/2] selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA
Date: Fri, 18 Dec 2026 11:22:52 +0100
Message-ID: <b7350686c6608c8bea8b2fa9afec7f67c4b7c98d.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add beet_gso_ipv4 and beet_gso_ipv6: gateway s1 forwards a TCP stream
from host a into a BEET SA with no offload device. veth passes the
sender's GSO packets on whole, so with the ESP offload type registered
they take the ESP GSO path in software. An SA takes the offload type
when it is added, so each case loads the module of its family before the
SAs are set up and skips when it is not available. A case passes when b
receives all data, the SA on s1 carried it and s1 dropped nothing on its
egress device. Without the fix TCP still completes through
retransmissions, so the drop counter is what catches it.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: load the offload module before the SAs are added and skip with a
reason when it is not available; reason for a missing socat; stop the
listener when the sender failed; remove the temporary file in
cleanup() (Sashiko).
v2: new (Antony Antony).
v2: https://lore.kernel.org/all/604817b15aa767c433938b75f058de99426bf006.1797092914.git.julius@bairaktaris.de/

 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 85 ++++++++++++++++++++++-
 2 files changed, 86 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/config b/tools/testing/selftests/net/config
index dab62cdfa27ba..88fe78da843ad 100644
--- a/tools/testing/selftests/net/config
+++ b/tools/testing/selftests/net/config
@@ -19,6 +19,8 @@ CONFIG_DUMMY=y
 CONFIG_GENEVE=m
 CONFIG_GTP=m
 CONFIG_IFB=y
+CONFIG_INET6_ESP=y
+CONFIG_INET6_ESP_OFFLOAD=y
 CONFIG_INET_DIAG=y
 CONFIG_INET_ESP=y
 CONFIG_INET_ESP_OFFLOAD=y
diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
index f6c54a6496d71..b76e5e31d6447 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -5,6 +5,7 @@
 # Currently implemented:
 # - ICMP error source address verification (IETF RFC 4301 section 6)
 # - ICMP MTU exceeded handling over IPsec tunnels.
+# - TCP GSO packets forwarded into a BEET SA (software ESP GSO).
 #
 # Addresses and topology:
 # IPv4 prefix 10.1.c.d IPv6 prefix fc00:c::d/64 where c is the segment number
@@ -42,7 +43,9 @@ tests="
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
 	mtu_ipv6_r2			IPv6 MTU exceeded from ESP router r2
 	mtu_ipv4_r3			IPv4 MTU exceeded from router r3
-	mtu_ipv6_r3			IPv6 MTU exceeded from router r3"
+	mtu_ipv6_r3			IPv6 MTU exceeded from router r3
+	beet_gso_ipv4			IPv4 TCP GSO forwarded into a BEET SA on s1
+	beet_gso_ipv6			IPv6 TCP GSO forwarded into a BEET SA on s1"
 
 prefix4="10.1"
 prefix6="fc00"
@@ -101,6 +104,8 @@ run_test() {
 		mtu_ipv6_r2)         test_mtu_ipv6_r2 ;;
 		mtu_ipv4_r3)         test_mtu_ipv4_r3 ;;
 		mtu_ipv6_r3)         test_mtu_ipv6_r3 ;;
+		beet_gso_ipv4)       test_beet_gso_ipv4 ;;
+		beet_gso_ipv6)       test_beet_gso_ipv6 ;;
 		esac
 		ret=$?
 
@@ -394,6 +399,18 @@ setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
 
+setup_xfrm_beet() {
+	local hlen=32
+
+	# BEET carries no inner addresses: the receiving gateway takes them
+	# from the selector, so the selector names hosts a and b.
+	[ "${s}" = ":" ] && hlen=128
+	s1_src_net="${prefix}${s}1${S}1/${hlen}"
+	s1_dst_net="${prefix}${s}$((imax - 1))${S}2/${hlen}"
+
+	setup_xfrm_mode beet
+}
+
 setup() {
 	[ "$(id -u)" -ne 0 ] && echo "  need to run as root" && return "$ksft_skip"
 
@@ -406,6 +423,7 @@ setup() {
 		namespaces)    setup_namespaces ;;
 		network)       setup_network ;;
 		xfrm)          setup_xfrm ;;
+		xfrm_beet)     setup_xfrm_beet ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
@@ -438,6 +456,7 @@ cleanup() {
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[[ "$PAUSE" = "always" || ( "$PAUSE" = "fail" && "$fail" = "yes" ) ]] && pause
 	cleanup_all_ns
+	[ -n "${beet_tmp}" ] && rm -f "${beet_tmp}"
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[ "${EXIT_ON_TEST_FAIL}" = "yes" ] && [ "${fail}" = "yes" ] && exit 1
 }
@@ -548,6 +567,69 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
+# An SA takes the ESP offload type of its family when it is added, without
+# loading the module, so the type must be registered before the SAs are.
+beet_gso_check() {
+	local mod=$1
+
+	if ! command -v socat > /dev/null; then
+		echo "  socat not found"
+		return "$ksft_skip"
+	fi
+	if ! modprobe -q "${mod}"; then
+		echo "  ${mod} not available"
+		return "$ksft_skip"
+	fi
+}
+
+# a sends TCP as GSO packets and veth passes them on whole, so s1 forwards
+# GSO packets into the BEET SA. With the ESP offload type registered, they
+# take the ESP GSO path in software, without an offload device. All data must
+# reach b through the SA, and s1 must not drop packets on its egress.
+beet_gso() {
+	local listen=$1
+	local connect=$2
+	local len=4000000
+	local dropped
+	local recv
+	local sa
+	local pid
+
+	beet_tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${beet_tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	[ "${rc}" -ne 0 ] && kill "${pid}" 2> /dev/null
+	wait "${pid}"
+	recv=$(stat -c %s "${beet_tmp}")
+	rm -f "${beet_tmp}"
+	sa=$(ip netns exec "${NS_S1}" ip -s xfrm state list spi 1 | \
+		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes).*/\1/p')
+	dropped=$(ip netns exec "${NS_S1}" \
+		cat /sys/class/net/eth0/statistics/tx_dropped)
+
+	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
+	out="${out} SA on s1 ${sa:-0} bytes, s1 eth0 tx_dropped ${dropped}"
+	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
+		[ "${sa:-0}" -gt 0 ] && [ "${dropped}" -eq 0 ]
+}
+
+test_beet_gso_ipv4() {
+	beet_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	beet_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 ################################################################################
 #
 usage() {
@@ -568,6 +650,7 @@ exitcode=0
 all_skipped=true
 out=
 cmd=
+beet_tmp=
 
 while getopts :epPv o; do
 	case $o in
-- 
2.53.0

