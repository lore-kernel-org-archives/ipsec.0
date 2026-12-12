Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093004;
	b=nb7lBOPL8S/nwi6nuIodjWi4CeBszWDCzedkWdoqlPOx1bhaUz1QtX5rXT4cWpZQ7Ck6
	 deaeh/Awh3mJbrfQ0v5fpiJ9VdIf7bE8nIdNtP+N6X0+fn9nHuPiYLuQxv+k5gAqNPuUr
	 tricahoyhUuN6GViinhDciPhEtA5SInkSJIQQ0ArCsD+QkWyVWcnyDeecfUNyCbIUAs8c
	 u0/r9/LVh8urfkLnJHkX2NSAO6yWUvY4+PHC4pbqSIUOZLgjsDRyjY2XjCpgESuMZrMVb
	 NCg00tY2143zehNtj/ifTT2ftVO7AyxKb8TcazBLDBi0p7a3LblKIyNVXdepdnr87GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
	b=nTQ3G8UwzHgO5SySGf4NWcNiScVvR534mm/05WkZWjF6hftFuYRm8FC/jJTxc8xtOwsG
	 Nd0p2OpWrfQ5S6kytPhezyOqihADsNoFw9BVJWo79pg86Z8XGEB2z8jl/P/vzfkZqiGaG
	 FHQJ6CfSTAu+1J9GGrxyt0Ed+YyMU2uBOf3dATXmbn8XJYgz/djNlDOQmTh0KPbKUGZzt
	 kfA6nIta5+Z0u+p7tORon5WdtqCt3bxNKjxl9W0DKHbVhP4+c6kf7moAIdE8lDf6FJeGO
	 7i3P8Jcs5YbVw29Mq9RqfSNjkhXvlzTEFHAEq6YcKUsdnea4ddl0uckeWO1sTpvSNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s0PgFE3f;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4964D606A335
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4964D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=s0PgFE3f
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e81a4f7aso158024366b.2
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093002; x=1797697802; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=s0PgFE3fBX2LCQlcQuYLzSQBPZtAtNFHNyfKTdaCPfyUk/2ykQfvE0eO+YXhXdJGQk
         OQw7lXWTTRhH9gRLSXnGI4ItjBY6w837iBVR5CIgfm3p4kNLm0WKpWq6LiX3Hnn7yqTY
         Sko00eaaUpD1JfFtRepNAKXyN/2zQIqCuVeg1dvK8uFvfVvrJXz6GGGqR4WctJUNyIvZ
         eS4e4j3zMeKqNxZlQ+J3if4TY4nANDsFQz+gNl2uDNLtT7ZM4olYr9zNvi/0Sh9dfiwj
         gzYVoZdbuaSSGT+t5+jGmjJTH62wI8Eua84C/UCEC0iDrcBdsG4r61JzNPhuzJEzS1dF
         QHjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093002; x=1797697802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wl7QpwobEqTF4AgM2u1/HdvH40NoYLDVGvkz8GaUmE=;
        b=Jmun+vyNfdrOQa7Aen8MUuR44jNeEIrnT/e6A70RDQ9x/BIxrb715ND7xiPJ40CLKx
         2RnSPw/E1bi9tfC61AwwzGDaCsMbWsjUD5rWyC0XY/8FIW+LPUAIxDp04XrVvy+GrhCw
         bv+Oyq4X7uTi0McPeDCzK2xG9mCwibOoCs3bXKW2fidDTgqieBe+QOPipyWdUJ/ilrvB
         CsOn05mfe5yr15L+ZxfpUrGod4dmVpIgGscCAIem1Y616Mb/8EImF4A/FACG1da70xoY
         6LNFHj5tbjUFaab/5V1Q6l5bptEfFsYKfVwmA4/k8QyZRpDJ/BCnQAiyGo4AGNnhemY1
         ksUQ==
X-Forwarded-Encrypted: i=1; AL+hErF3iJNDKMMK0gENEirphYaeZBRIMTngRzFQozPEoaptkgxR/VjhJocmmdw+HjtcZZNriJg4jQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1Qve6oDXmGm9DgJf+zSsnS3Z5Hdr0DZz1UWJMwkQBeoI5PzPj
	NJMA3x5xddIz70vWoxIjUEPdxQZC1qGRKH3l9chlJJOI+zQDnVyhs3h08qA9Ts9jxw==
X-Gm-Gg: AZFdTZcluonHsEgPDnEWvn37FWCjsg9Br0o5Xp4tU9scZxRu6WUe6jhW52GZxuoQ/M0
	vrf8Pogqi07MNYV0YgpTSPC7IYSFvOL1aI1ryeQkT+ilkJjiDKyH+6YHAcpTOHrF4QmdYqgsQ5R
	9cigRkofwE0etRkgOAgJ5UepkUEYcClTf8lo2bqweGnOlzNzp8BL282lQYTM+pgDOWb4nNDNfKg
	wsqC+r67epqa67FLwckJAVPVyitQAGa2B93Q71jsSWpJ+6JAumIAVyK9dGBf0rZPv69Cy58xLRB
	W6uBd1RlRSbwpdm5EUVQV0uFSNW/l/sNa7oIkq6bcKhpu0Ijz3y7TBK6KuYfrUKVtJyd5FBJXWG
	oyVhx4GMg0SzW2tvoGgVhwe2z1CzxoRrJWKEODa0nDxG6FCFKmdV6EzT7PZwhlvbyZrgPGdUFCi
	41pYB+0IPszfKNODS/LPF/dh2dk83g3hGeKXO3E2qgMets3wPvYvF0eX5bWKKYIzqkKYVSpIM4+
	kflYO/f+YkIokv/wqTn9Ali8hrsR9GJEZE7zUl4BPljhUp2+bGdzD3vKBE3+pAChNM44qvSti/r
	CiYvSV6lwE8ss11iGJr95kAxudBlaDv8vLxxYjyVRNoGj7WobA/2KQyI0i3AE2L5r4WXd0c6nTz
	X6dZFjUPgXcTu72ojjEAb75+gWtd5T5AhKBfBJ47ubiia/DANHzVufj8t0euetVjOG3f3pTdp94
	eJKRH+f+wO6VLXTz+YNSXEj9ULrN1Vhb0OkENVJ+QWYlrf9IorK0NopnIEEJKiMuHR0+1RlEG0W
	WS78wRorV/2lwFhT8rgiKsK5seHsXu9Nv0bd32yg4KJpcOwV1fz2K0u/OsY7i8KjheqTZ6YhFZR
	E+IJSvwa9fY=
X-Received: by 2002:a17:907:2d22:b0:c55:7123:77e3 with SMTP id a640c23a62f3a-c55f39a4107mr96309266b.22.1797093001727;
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:30:01 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 2/2] selftests: net: xfrm_state: test TCP GSO forwarded into a BEET SA
Date: Sat, 12 Dec 2026 17:29:53 +0100
Message-ID: <604817b15aa767c433938b75f058de99426bf006.1797092914.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797092914.git.julius@bairaktaris.de>
References: <cover.1797092914.git.julius@bairaktaris.de>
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
they take the ESP GSO path in software. A case passes when b receives
all data, the SA on s1 carried it and s1 dropped nothing on its egress
device. Without the fix TCP still completes through retransmissions,
so the drop counter is what catches it.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 case.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Antony Antony).

 tools/testing/selftests/net/config        |  2 +
 tools/testing/selftests/net/xfrm_state.sh | 70 ++++++++++++++++++++++-
 2 files changed, 71 insertions(+), 1 deletion(-)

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
index f6c54a6496d71..2238221bd577f 100755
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
@@ -548,6 +566,56 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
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
+	local tmp
+	local pid
+
+	command -v socat > /dev/null || return "$ksft_skip"
+	modprobe -q esp4_offload 2> /dev/null
+	modprobe -q esp6_offload 2> /dev/null
+
+	tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	wait "${pid}"
+	recv=$(stat -c %s "${tmp}")
+	rm -f "${tmp}"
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
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	beet_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 ################################################################################
 #
 usage() {
-- 
2.53.0

