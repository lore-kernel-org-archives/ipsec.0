Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467891;
	b=f6phMtNeNNlx9NHXBHj/Jcai1GRkBxERlb9l2Y4z+ThdOrhD1dm+V/dhZDFTTRhevUWK
	 kQHqNEpHH1t2VrqV5MzmIX5OT41FUy21gTqCS7VhEzXefar3U9+uMsF+AWuvw+Szx+/rr
	 xLj/zLjkFvG7BVFhxVc3IA2ec/MsGbdofCDrYHxVlw5nb2Xgln6shV9dMAXKDwg4dk413
	 Ou8EXn3ELQvLp5QaOhwKHoSBEOO4KegFrEdBz88zfoZdGIok/NLUJvrpSB0R6vr/9xbwK
	 EpXQ+SGIw7g3vkMYS5E/JbPFeykNObZwIM/tIATxse9lfnNnOO0tv/SRBRISsIfiraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
	b=xqdfjKf6SOm5xdB7r16H+24ekOKfoxzxrvs/tvpE0bBiMEBuCDu3YsFCpoO9bDlxQbAE
	 Pa1t/DfZ+MF+BXs0C2mgnOVwb3GX2jJHBdwPjeeN9nJhtjheE+DER0tYgintug4vBXFtj
	 QGJRINqMhgbzKR2MHu6mtrZ8rL5y0gXRlmEnOip3awBLlQLYPT6Z8LKqtN8g1+rOyJGHk
	 wEZIxRA1XdXOhJ7FtAPUnDmgW9iTuzGhBP6NWkQWNec4A1boK104x9LBA01Ax6Gfq3p3i
	 Vqevvmjz3XX5sjWAqNBzjFoZ8FG2wPT5+RCadEQN9xz9Ss8ATuyn7r8PpKULOXX0kSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VPJLd3iI;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FCC606A697
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FCC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=VPJLd3iI
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso4665321a12.1
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
        b=VPJLd3iIZV9RXha9hrdPSfAm8KluffFX3Jit8+/RaEm1TNtB5dlpTBJqeUBLukw3m+
         1OHpQ5njw3/1gZG2t0WtWlvHFMh3lLljeXZO++HfKCvRPm239NldvOO2luofOKEiAj/g
         tF2IjZd9QBBf+pdfx4XlcpT3laAs2UqJeyBXFcJe0v6lyDRG2UjtUmCdCO7kezC99E5k
         RDYAAG5fiBZogvElf1vK7JrKmUm5Eyw88om5PuKzsUOewldHsvSZ0sIb3gNipVVrarrl
         tK6dYdj14E6ksdHGRtL9VbQQE293qSb0fLg1+atN2s6xdnhea7pyDV7IacHTZtjrOAJ8
         5S6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z05zLOAnAqp12yoUeZwr7k5kz1+N9lxOEsc0q24ZeVg=;
        b=x3z70+w7vkg185OguKQke7ZLYBfBX95z9cguasJsIh7HzpVy8WAGbPH5sutp8W7Tcp
         mHPXWDciM51ihqQDkgt4TEjsdfLJaeRKOeictDl+ml8to5X23VI9YE/FWiygYtp8siIe
         3zQeuErPBEPkFcvo+5zwtYBN+iMf/AGRKFb/zgMr6Pua3FZ/6n/z/GAISsem0/ubfn3J
         RxMTGiG8cEEKrqXS+asqvZ5DzWjYL+qjYU50sGDXPupgJBUYiNyQ4lDWDO/ocqTCY/fz
         +Ld5gUTrD0L9J9MRcRZCXdMj9CGqoiSBBoiedm6IAD/rSZuaSlO1eQ8JUVQobCp2+5Uo
         DueQ==
X-Forwarded-Encrypted: i=1; AL+hErFYerWsrsZAWstzhsR4MwT95kEAvWDbh3CCIX5sHlyxbkDa2KZGYTLugbfGps0mWwSzQDNLJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFitQnWo8apw1u7bJEA5nu7KVLPA3FfTZpg8jl5HmGUJCYboMcf
	7OiRU63dmxjANehkVXMYY2XqtP+rKsmHfUTFFsr08AN0CH2950HwK8KPtJ0tISkHBg==
X-Gm-Gg: AZFdTZdkT6aDLDnNJRGqF6FxBqrlP6vdVnKTpibSvgNPuCEirZchDSEEDGGhERCbTMa
	wgfmMPrzDNb8yO6ZkRseTiA0pM7pZdczD5gUm/VwFrr7nQt2jcicTuKQdLc9JnLIwg/Qg8Mwung
	GYJrqf0fzU4gATted7+CqIcB3wYj4HqJR43vFQbQRSdG9/rAY3GSmqjIsa9VEr0ktAY+1OhiI5A
	d/ukeBEY4haJS8ylFew4ZZRsVVJno2438fVKOaQx/0ay1/Lor2qBmVpJzvn0KZgLTe5qUo+pb5o
	2IqlHUt0d5X6eBPqMSIfCUWcLPy/ycJM0irrfwQ6kRxC2uOZEL31SvdCnIq5kMW8Pa72LIpT3jL
	iBMSBsIEIoEL2+i9WqIj2iKvLtGaY4u9hxUH1uLAMyitHeCRxrcejFQASgfzDg/Dy3MPzcIXuPr
	iKEgpuVyjpT/BVA7lmSZVb06paTs/rnjlny/LmPfwo32HCKYnLBrUiiL2Nr4F5LFNZYH46dLHFV
	Kas/jbcUZIwKdZkiA2S04KMva3ZuBtuI7cDoULD1ovIbmHlBTdlUaanIdodZ5L+hxW4kQ7QNU0A
	bov4P1dUEzRJdtByswa8NXD9x/R0h2+YbTfBy93/sky8bLwrKRrGny84D4YLRkRO8K0iuJYkhVm
	jCyLK9WKBgCS6z9g4cSvGY1Kczp1rMuIRWT1t3nVoAJqEKxcRdZ7S6aWOQc3Q2dpNMtJDKJnGqx
	Q3KesJW1cFOvCeszIon3BjojSCJAQvvVVv8oHFJGS3H800+hh5fs/GT7V8NdMttsnXyil75qhA4
	muYU77HiP8b7QEUoYLKuSPgFmJANeVaKP26wdW6Wf7Iq9OtkNCT50y5cge/zELrDO/U/23Ty+Rt
	o588cZrZOHJRxfMK8Eq0wJq9NmEN+LjMISb8OxVl5WKVN0PXY5g0vSb68egyC3s=
X-Received: by 2002:a05:6402:548d:b0:6da:7d63:98c5 with SMTP id 4fb4d7f45d1cf-6da7d63a2eamr3312680a12.24.1798467889545;
        Mon, 28 Dec 2026 06:24:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:49 -0800 (PST)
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
	Sanghyun Park <z2ad0nam@gmail.com>,
	Antony Antony <antony@phenome.org>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v4 3/3] selftests: net: xfrm_state: test TCP GSO forwarded into an SA
Date: Mon, 28 Dec 2026 15:24:41 +0100
Message-ID: <348d1a6354f018c95a31aacdacc6fdf89dcc3e6f.1798466595.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798466594.git.julius@bairaktaris.de>
References: <cover.1798466594.git.julius@bairaktaris.de>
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

Gateway s1 forwards a TCP stream from host a into a BEET SA (beet_gso_*)
or, after it removed a VXLAN header, into a tunnel mode SA (vxlan_gso_*).
veth passes the sender's GSO packets on whole, so with the ESP offload
type registered they take the ESP GSO path in software, without an
offload device. An SA takes the offload type when it is added, so each
case loads the module of its family before the SAs are set up and skips
when it is not available.

A case passes when b receives all data, s1 dropped nothing on its egress
device and the packets that the SA on s1 counted are larger than the MTU
on average, as GSO packets are. The drop counter catches the BEET bug,
where TCP completes through retransmissions, and the packet size the
VXLAN bug.

BEET carries no inner addresses: the receiving gateway takes them from
the selector, so these cases use host selectors for a and b.

Add CONFIG_INET6_ESP and CONFIG_INET6_ESP_OFFLOAD to the config for
the IPv6 cases.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: add the VXLAN cases; every case checks that the SA counted GSO
packets; new cases placed clear of the one that ipsec adds.
v3: load the offload module before the SAs are added and skip with a
reason when it is not available; reason for a missing socat; stop the
listener when the sender failed; remove the temporary file in
cleanup() (Sashiko).
v2: new (Antony Antony).
v3: https://lore.kernel.org/all/b7350686c6608c8bea8b2fa9afec7f67c4b7c98d.1797588978.git.julius@bairaktaris.de/

 tools/testing/selftests/net/config        |   2 +
 tools/testing/selftests/net/xfrm_state.sh | 127 ++++++++++++++++++++++
 2 files changed, 129 insertions(+)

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
index f6c54a6496d71..3b1b51669ec6d 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -5,6 +5,7 @@
 # Currently implemented:
 # - ICMP error source address verification (IETF RFC 4301 section 6)
 # - ICMP MTU exceeded handling over IPsec tunnels.
+# - TCP GSO packets forwarded into an SA (software ESP GSO).
 #
 # Addresses and topology:
 # IPv4 prefix 10.1.c.d IPv6 prefix fc00:c::d/64 where c is the segment number
@@ -37,6 +38,10 @@ tests="
 	unreachable_ipv6		IPv6 unreachable from router r3
 	unreachable_gw_ipv4		IPv4 unreachable from IPsec gateway s2
 	unreachable_gw_ipv6		IPv6 unreachable from IPsec gateway s2
+	beet_gso_ipv4			IPv4 TCP GSO forwarded into a BEET SA on s1
+	beet_gso_ipv6			IPv6 TCP GSO forwarded into a BEET SA on s1
+	vxlan_gso_ipv4			IPv4 TCP GSO from a VXLAN tunnel into a tunnel SA
+	vxlan_gso_ipv6			IPv6 TCP GSO from a VXLAN tunnel into a tunnel SA
 	mtu_ipv4_s2			IPv4 MTU exceeded from IPsec gateway s2
 	mtu_ipv6_s2			IPv6 MTU exceeded from IPsec gateway s2
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
@@ -95,6 +100,10 @@ run_test() {
 		unreachable_ipv6)    test_unreachable_ipv6 ;;
 		unreachable_gw_ipv4) test_unreachable_gw_ipv4 ;;
 		unreachable_gw_ipv6) test_unreachable_gw_ipv6 ;;
+		beet_gso_ipv4)       test_beet_gso_ipv4 ;;
+		beet_gso_ipv6)       test_beet_gso_ipv6 ;;
+		vxlan_gso_ipv4)      test_vxlan_gso_ipv4 ;;
+		vxlan_gso_ipv6)      test_vxlan_gso_ipv6 ;;
 		mtu_ipv4_s2)         test_mtu_ipv4_s2 ;;
 		mtu_ipv6_s2)         test_mtu_ipv6_s2 ;;
 		mtu_ipv4_r2)         test_mtu_ipv4_r2 ;;
@@ -390,6 +399,40 @@ setup_xfrm_mode() {
 		sel src "${s1_src_net}" dst "${s1_dst_net}" dir in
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
+vxlan_add() {
+	local ns=$1
+	local laddr=$2
+	local raddr=$3
+	local addr=$4
+
+	run_cmd ip -n "${ns}" link add vxlan0 type vxlan id 1 dstport 4789 \
+		local "${laddr}" remote "${raddr}"
+	addr_add "${ns}" "${addr}/${prefix_len}" vxlan0
+}
+
+# a reaches b through a VXLAN tunnel to s1, b answers past it.
+setup_vxlan() {
+	local a="${prefix}${s}1${S}1"
+	local s1="${prefix}${s}2${S}2"
+	local net="${prefix}${s}10${S}"
+
+	vxlan_add "${NS_A}" "${a}" "${s1}" "${net}1"
+	vxlan_add "${NS_S1}" "${s1}" "${a}" "${net}2"
+	run_cmd "${ns_a[@]}" ip route replace "${dst_net}" via "${net}2" src "${a}"
+}
+
 setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
@@ -406,6 +449,8 @@ setup() {
 		namespaces)    setup_namespaces ;;
 		network)       setup_network ;;
 		xfrm)          setup_xfrm ;;
+		xfrm_beet)     setup_xfrm_beet ;;
+		vxlan)         setup_vxlan ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
@@ -438,6 +483,7 @@ cleanup() {
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[[ "$PAUSE" = "always" || ( "$PAUSE" = "fail" && "$fail" = "yes" ) ]] && pause
 	cleanup_all_ns
+	[ -n "${gso_tmp}" ] && rm -f "${gso_tmp}"
 	# shellcheck disable=SC2031 # fail is set in subshell, read via trap
 	[ "${EXIT_ON_TEST_FAIL}" = "yes" ] && [ "${fail}" = "yes" ] && exit 1
 }
@@ -478,6 +524,86 @@ test_unreachable_gw_ipv4() {
 	return "${rc}"
 }
 
+# An SA takes the ESP offload type of its family when it is added, without
+# loading the module, so the type must be registered before the SAs are.
+esp_gso_check() {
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
+# GSO packets into the SA. With the ESP offload type registered, they take
+# the ESP GSO path in software, without an offload device. All data must
+# reach b through the SA, s1 must not drop packets on its egress, and the SA
+# must count GSO packets, which are larger than the MTU of 1500 on average.
+esp_gso() {
+	local listen=$1
+	local connect=$2
+	local len=4000000
+	local dropped
+	local pkts
+	local recv
+	local pid
+	local sa
+
+	gso_tmp=$(mktemp)
+	ip netns exec "${NS_B}" timeout 60 socat -u "${listen}:8000,reuseaddr" \
+		"OPEN:${gso_tmp},creat,trunc" &
+	pid=$!
+	wait_local_port_listen "${NS_B}" 8000 tcp
+
+	run_cmd_err "${ns_a[@]}" timeout 30 socat -u \
+		"OPEN:/dev/zero,readbytes=${len}" "${connect}:8000"
+	[ "${rc}" -ne 0 ] && kill "${pid}" 2> /dev/null
+	wait "${pid}"
+	recv=$(stat -c %s "${gso_tmp}")
+	rm -f "${gso_tmp}"
+	read -r sa pkts <<< "$(ip netns exec "${NS_S1}" \
+		ip -s xfrm state list spi 1 | \
+		sed -n 's/^[[:space:]]*\([0-9]*\)(bytes), \([0-9]*\)(packets).*/\1 \2/p')"
+	dropped=$(ip netns exec "${NS_S1}" \
+		cat /sys/class/net/eth0/statistics/tx_dropped)
+
+	out="${out:+${out}; }socat exit ${rc}, b got ${recv} of ${len} bytes,"
+	out="${out} SA on s1 ${sa:-0} bytes in ${pkts:-0} packets,"
+	out="${out} s1 eth0 tx_dropped ${dropped}"
+	[ "${rc}" -eq 0 ] && [ "${recv}" -eq "${len}" ] && \
+		[ "${dropped}" -eq 0 ] && \
+		[ "${sa:-0}" -gt $((${pkts:-0} * 1500)) ]
+}
+
+test_beet_gso_ipv4() {
+	esp_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm_beet || return "$ksft_skip"
+	esp_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_beet_gso_ipv6() {
+	esp_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm_beet || return "$ksft_skip"
+	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
+test_vxlan_gso_ipv4() {
+	esp_gso_check esp4_offload || return "$ksft_skip"
+	setup ns_set_v4 namespaces network xfrm vxlan || return "$ksft_skip"
+	esp_gso TCP4-LISTEN TCP4:10.1.6.2
+}
+
+test_vxlan_gso_ipv6() {
+	esp_gso_check esp6_offload || return "$ksft_skip"
+	setup ns_set_v6 namespaces network xfrm vxlan || return "$ksft_skip"
+	esp_gso TCP6-LISTEN "TCP6:[fc00:6::2]"
+}
+
 test_mtu_ipv4_r2() {
 	setup ns_set_v4 namespaces network icmp_filter xfrm || return "$ksft_skip"
 	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 10.1.6.2
@@ -568,6 +694,7 @@ exitcode=0
 all_skipped=true
 out=
 cmd=
+gso_tmp=
 
 while getopts :epPv o; do
 	case $o in
-- 
2.53.0

