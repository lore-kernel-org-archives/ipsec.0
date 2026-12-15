Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342190;
	b=CCIIT21ryrd9FVinY1FXikUcICGudSSJG4w4XZ+VjLH2NZ3pnN4eNLnxF7k8GwAW+4b9
	 MXRfW+DA7Z1rpbqnmzfmV0pZwIegf6RH2On5UjC682Sabe2TsstRr/Beg5NYYnwm9c9Uj
	 JZzMwyN9ENiaEy3pbj2bhULJ2zOt8Tfh9Z3QlfA/JYd6nRC+BOjcdx5sMsn2ug1ebN34b
	 zC5EWYu+VY9macSiCLFmgu5scXHnhdqR6dCxRVLbEKk9b9J3cNzNT6kukaAceTGh1a9AB
	 J1eZmAiK1+fbCBVEt0MaApxsLrZkgrB+1FFXrC8E675G65HSNTGYwnTd3SYAmom1a7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
	b=exiVjTFvtwSftOePWwDJZJG+n+xyCnmv3qhRoJRtgECzXRdFPMR2gEN+PrFBLiWFSuzI
	 0Hnee9D/+9TT3nnTPFucL2pezOrwYwBWcQizIvJ84y+TuVF9gQCw5XEVfJaEBxf1lTdnq
	 ar/wR8ZU3JlzvXX505hsjANnRK9r60LLFcYUttdCFWdy/Ct3y7Od9qhClRgZwHwJu12ys
	 e4/umgy5aR8kij/5zo35bEFHOLrUcpNjqtEnhshEIUTM00KJgpCpmxlfFysjw8xiHmZ4r
	 9KnWRz66l0MBCF7MAWOcw8V38o3cvmPiKaIQz0oxRkM2/UaEi4C5gpbp21urVX1bOPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=XKIFqyww;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7379F606A327
	for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 13:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7379F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=XKIFqyww
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso387723a12.2
        for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 05:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342190; x=1797946990; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
        b=XKIFqywwqNbbvcqPWlhdqkX2oQcmy2/eIUAvxyhVXPDmJp4oBfIHgPpS+mGEF0VQsD
         KJhGXQZKHi+wLoTYTyb44GOcSeYgJaF+rRCwjdZtbQwT+IC98nOeZxqJTSfEgrZubC1E
         UmyrZy9jgHlKYrJyOD0iyMl1qY/2TeB/eeemrGuIqt7WQGsuFT9+Nwb9sWC1Uxw/A2Gc
         K7GTIsUFrH5AGo8cq76a8jvb44y2pnlvuv1A5aExTYmB0eFv5i/u6Wry2nojkOzlu2G9
         pWPhtrSis4L5ZCB+xtIQA9vbtPCxQrne8CQI9AHIQ6ZWRHru0vOhtWu0wDL33Qvc1NQ1
         B2Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342190; x=1797946990;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ntPbOVgWidriqcYDEC7CFzSDPvypMRdy+/Gb76e7afY=;
        b=ut2XB9TKt4hcfmXHm223MnkGDLPIOpy2xBhzWekEo47pyv5+UfZQBX/Fo+LokHmDCA
         7fWIO/TSCr+xjxxmbpOnG5NdJQ8azcx1tkt0EWMiejL7UxqJ2YvdnLwFhoBnCuhU4R7a
         U+a8z2FCkhDv8ioDWVCmx8oCrSOKp47Wcnw2PcVRYh4jrJ2v0BtgbFS5VBOnJAUjtc+j
         yRyig3cVr0TfvDtwDI2SIT1P2A+IKO7AZJVdyilBdPLVfEsePNXSVkrfvwr18ZIWn88Y
         6uVL7ifNw0vsFYpmIOTMO51jQPc7Oe7vNZixivvj0z+uR+ZNkAz27p+vx6LiXMLAU32n
         Va+g==
X-Forwarded-Encrypted: i=1; AL+hErGVD1c98xNh9l21KalUEQeLzmHU9CHoFUjzW4lflNKBkvrX1lC1D5H7VH9CofJIArUKuvrjPQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ/+I4izbyzUrODT6+tO26SREv5OsMK0VOBNKJCC6Oj2cRMOUm
	uXZohiPFzeej07PlNh/gLmACHTgyMJSYZnGdtfKfULxtDZlfDFQkKyVp9PfoLd3vBrM=
X-Gm-Gg: AZFdTZe4Jex6nFchAJ+U5bEL7J2h8G/08vPFddAoILZ1IDxCTaEkpKNlx7i7kbtY4SJ
	eu/9Fbxme8PKZMeJ2qZf85YqhOpS3ynE3yueWS+Z3hYxRHaCLWX8FYoeD7ioyc61T+bwmzL8TF4
	Lq9v8IcKC4YiTBqWzppUNf2Pz/E7OCOR8FdzWjU03r1Hn2/TW6S934cmDLfyPok47WLMXNJkuWJ
	vqI2zbCSXAwp/4uVxAciiBIqtAeFSQNXV6jWdZYhvT6wRXBnSJJAzwVpcuKqYe0rf6veU0quV4t
	4WJcnGV7oAtYv+lyM/xU7XSkRQ9ZubsvTjImSN+xB+IIdUWtWEeO/45JLqM698fFXAWtKiwE8Fz
	V1L4ZpR210BhNsGHM84KitdIjJ25Yx3mvxKQ5MzhxLzhgT7S6X0j1wrs7/VbPYhOWwJonjUSJEo
	ysw/4J2l1X1Kl7Tqw89DDAPKGSSa5d2206IMZ/zmxmlE/uFRKM9Q+fwfB0qbKQaTe/QwiFKNJpu
	jty67WXrwZAz9Rn2X4IJtanEA+8cq9Ko07wANPIxGaNz4WOoahhp23YZ1THQzyvOEqSIorkDHTN
	lNzs/BeI928DZnp79WYm0JJWv+hD7enV5tplxmEzPeyB
X-Received: by 2002:a05:6300:586:20b0:3f9:9114:8029 with SMTP id adf61e73a8af0-42708b24528mr1321527637.90.1797342189773;
        Tue, 15 Dec 2026 05:43:09 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:09 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>
Subject: [PATCH ipsec v4 2/2] selftests: net: add vxlan over xfrm tunnel MTU exceeded test
Date: Tue, 15 Dec 2026 20:42:56 +0700
Message-ID: <20261215134256.1953484-2-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
References: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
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

Forward an oversized IPv6 packet into a vxlan device whose UDP traffic
goes through an ESP tunnel, and check that the gateway sends a Packet
Too Big.

Without "xfrm: use the frame's own socket in the too big checks" the
kernel oopses in xfrm_local_error().

Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4: new, the reproducer of 1/2 as a selftest.

 tools/testing/selftests/net/xfrm_state.sh | 63 ++++++++++++++++++++++-
 1 file changed, 61 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/xfrm_state.sh b/tools/testing/selftests/net/xfrm_state.sh
index f6c54a6496d7..f6dda22f020a 100755
--- a/tools/testing/selftests/net/xfrm_state.sh
+++ b/tools/testing/selftests/net/xfrm_state.sh
@@ -24,6 +24,9 @@
 #  eth0  eth1  eth0  eth1  eth0  eth1  eth0  eth1  eth0  eth1
 # a -------- r1 -------- s1 -------- r2 -------- s2 -------- b
 
+# Network topology x with vxlan over IPsec: ns_set_v6x and vxlan_xfrm
+# vx0 is 7.1 on s1 and 7.2 on s2; its outer addresses are 3.1 and 4.2.
+
 . lib.sh
 
 EXIT_ON_TEST_FAIL=no
@@ -42,7 +45,8 @@ tests="
 	mtu_ipv4_r2			IPv4 MTU exceeded from ESP router r2
 	mtu_ipv6_r2			IPv6 MTU exceeded from ESP router r2
 	mtu_ipv4_r3			IPv4 MTU exceeded from router r3
-	mtu_ipv6_r3			IPv6 MTU exceeded from router r3"
+	mtu_ipv6_r3			IPv6 MTU exceeded from router r3
+	mtu_ipv6_vxlan_s1		IPv6 MTU exceeded by vxlan over IPsec on gateway s1"
 
 prefix4="10.1"
 prefix6="fc00"
@@ -101,6 +105,7 @@ run_test() {
 		mtu_ipv6_r2)         test_mtu_ipv6_r2 ;;
 		mtu_ipv4_r3)         test_mtu_ipv4_r3 ;;
 		mtu_ipv6_r3)         test_mtu_ipv6_r3 ;;
+		mtu_ipv6_vxlan_s1)   test_mtu_ipv6_vxlan_s1 ;;
 		esac
 		ret=$?
 
@@ -161,7 +166,7 @@ setup_namespaces() {
 	ns_active= #ordered list of namespaces for this test.
 
 	[ -n "${NS_A}" ] && ns_a=(ip netns exec "${NS_A}") && ns_active="${ns_active} $NS_A"
-	[ -n "${NS_R1}" ] && ns_active="${ns_active} $NS_R1"
+	[ -n "${NS_R1}" ] && ns_r1=(ip netns exec "${NS_R1}") && ns_active="${ns_active} $NS_R1"
 	[ -n "${NS_S1}" ] && ns_s1=(ip netns exec "${NS_S1}") && ns_active="${ns_active} $NS_S1"
 	[ -n "${NS_R2}" ] && ns_r2=(ip netns exec "${NS_R2}") && ns_active="${ns_active} $NS_R2"
 	[ -n "${NS_S2}" ] && ns_s2=(ip netns exec "${NS_S2}") && ns_active="${ns_active} $NS_S2"
@@ -394,6 +399,49 @@ setup_xfrm() {
 	setup_xfrm_mode tunnel
 }
 
+setup_vxlan_xfrm() {
+	run_cmd "${ns_s1[@]}" ip link add vx0 type vxlan id 1 \
+		local "${s1_src}" remote "${s1_dst}" dstport 4789
+	[ "$rc" -ne 0 ] && echo "  vxlan not supported" && return 1
+
+	addr_add "${NS_S1}" fc00:7::1/64 vx0
+	run_cmd "${ns_s2[@]}" ip link add vx0 type vxlan id 1 \
+		local "${s1_dst}" remote "${s1_src}" dstport 4789
+	addr_add "${NS_S2}" fc00:7::2/64 vx0
+
+	run_cmd "${ns_a[@]}" ip -6 route replace fc00:7::/64 via fc00:1::2
+	run_cmd "${ns_r1[@]}" ip -6 route replace fc00:7::/64 via fc00:2::2
+	run_cmd "${ns_s2[@]}" ip -6 route replace fc00:1::/64 via fc00:7::1
+
+	run_cmd "${ns_s1[@]}" ip xfrm state add src "${s1_src}" dst "${s1_dst}" proto esp spi 3 \
+		reqid 3 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x3333333333333333333333333333333333333333 96
+
+	run_cmd "${ns_s1[@]}" ip xfrm state add src "${s1_dst}" dst "${s1_src}" proto esp spi 4 \
+		reqid 4 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x4444444444444444444444444444444444444444 96
+
+	run_cmd "${ns_s1[@]}" ip xfrm policy add src "${s1_src}" dst "${s1_dst}" dir out \
+		tmpl src "${s1_src}" dst "${s1_dst}" proto esp reqid 3 mode tunnel
+
+	run_cmd "${ns_s1[@]}" ip xfrm policy add src "${s1_dst}" dst "${s1_src}" dir in \
+		tmpl src "${s1_dst}" dst "${s1_src}" proto esp reqid 4 mode tunnel
+
+	run_cmd "${ns_s2[@]}" ip xfrm state add src "${s1_dst}" dst "${s1_src}" proto esp spi 4 \
+		reqid 4 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x4444444444444444444444444444444444444444 96
+
+	run_cmd "${ns_s2[@]}" ip xfrm state add src "${s1_src}" dst "${s1_dst}" proto esp spi 3 \
+		reqid 3 mode tunnel aead 'rfc4106(gcm(aes))' \
+		0x3333333333333333333333333333333333333333 96
+
+	run_cmd "${ns_s2[@]}" ip xfrm policy add src "${s1_dst}" dst "${s1_src}" dir out \
+		tmpl src "${s1_dst}" dst "${s1_src}" proto esp reqid 4 mode tunnel
+
+	run_cmd "${ns_s2[@]}" ip xfrm policy add src "${s1_src}" dst "${s1_dst}" dir in \
+		tmpl src "${s1_src}" dst "${s1_dst}" proto esp reqid 3 mode tunnel
+}
+
 setup() {
 	[ "$(id -u)" -ne 0 ] && echo "  need to run as root" && return "$ksft_skip"
 
@@ -408,6 +456,7 @@ setup() {
 		xfrm)          setup_xfrm ;;
 		icmp_filter)   setup_icmp_filter ;;
 		icmpv6_filter) setup_icmpv6_filter ;;
+		vxlan_xfrm)    setup_vxlan_xfrm ;;
 		*) echo "  ${arg} not supported"; return 1 ;;
 		esac || return 1
 	done
@@ -548,6 +597,16 @@ test_mtu_ipv6_r3() {
 	return "${rc}"
 }
 
+test_mtu_ipv6_vxlan_s1() {
+	setup ns_set_v6x namespaces network icmpv6_filter vxlan_xfrm || return "$ksft_skip"
+	run_cmd "${ns_a[@]}" ping -W 5 -w 4 -c 1 fc00:7::2
+	# shellcheck disable=SC1010 # -M do: do = dont-fragment, not shell keyword
+	run_cmd "${ns_a[@]}" ping -M do -s 1400 -W 5 -w 4 -c 3 fc00:7::2 || true
+	rc=0
+	echo -e "$out" | grep -q -E "From fc00:2::2 icmp_seq=.* Packet too big: mtu=1360" || rc=1
+	return "${rc}"
+}
+
 ################################################################################
 #
 usage() {
-- 
2.52.0

