Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729629;
	b=SZ6jV59NE38vm0u7rbo6qyHF5x06TRuaquN3d1UZyV707zN+h4ZoC5jdch1yBz8sukVN
	 YFAAG9+iI8wyiSOXN9Ex5dMsCAyLsz0C2MGWNZPpeG+JoF3zIk9o3EiApUbxBcy8uQcm7
	 YmfGNLKeoFUUp33xi205H1Xb/C8RFp6CB/7P590eWx6eogXvcddkS9YnxZlzSTlHxs8sh
	 2kEgkykaqDhw3o0nVrfE8Q0h6UpWCjBrRygr5SxmqdyLceJjwuNerGuIulHrr/5fgUlh0
	 mQr7H2tpsNypTnqSRbALWCxu6I7NmMsiM803aMWBZWA0Jnwh5cD1ExWW11PLWQlOQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
	b=da08dinmcb7sUJzDysLK9W51dID3nyg5s8zc9bOhXI+zBoKcBEOgM5ppYZ84Zf3Cqng0
	 mnyfCHo7Hh0/60e334Ro7ImcG2//MkHZ3S+txJhIt2+R4lMcNm8rnihopw3nRejE/HRMg
	 ONfpNN8C0DWMOUHIH9Ulbuh+h7/DGjVOW9e9SIVK269tfuhzjerYusjW1CO/D20+HlgdL
	 Ov54oCkGooX6CR6gjgirK5e3uqFbVXKGDXk65HRwvGQh0DWDtT+rpsWFLuTO0Uw/sS1dK
	 qMcfoyGw+exMl0Tp85uw7XZkr/6Yr4KAdMlHNlhRDGbKGvzoohA1Z2tD4gFxKoCyNTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4XTQcGE;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B033F606A332
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B033F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x4XTQcGE
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso712729eec.1
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729628; x=1798334428; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
        b=x4XTQcGETddgMjEIEj+TfoOtDPdb9Ahwj008U6w8uYiEnC9TbiP/3K4Fhk6G5flOhs
         KB78ldj2dY/9CAGgj1tu1BxBUclJEforg4uA5Kmo2sY+Dl2FAlVrz9+huPv3QeegMvYv
         o+0ioHKMz+FDgoFbMFkpFuFpfvgBqqgN06hfLfR0R+llw1VqKx4+exxCKYoCmDfiEYJr
         77c01yvFznwlRgITRF0uxEeTIrxddNxTTGXtY+VxDspA8X6HmCvft4miTm92VDUvOK4c
         mXqykN3xGlXnc6pw7t1j3Z3aa8Mmomct5TcnACbAkpY1PcP2aezjpAgvTXDQKpYjsANF
         f3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729628; x=1798334428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Bx6XKNQlUuutvHQId0Wn0HZuQKg44ONnra8LuZ9/ps=;
        b=zthbNtbIR8NBDIQAB3kC6pWsa3vrpNkuH+ZWhy2xv68+z/Z+iGm/MxctupX8mYprpI
         ElyKnldNrQnj8ZMDEZc3Q6qyB9WpjzJ0lq061fHrk3EQlQe4iPWRNm9TboCcSnyZoYTn
         clJUiUMQgZrV0100JeTVkITSNSEnVPxZDmuolC2Z3YglvQvhoGd+hlvW/2o0qV/B2ORQ
         2TBdQPIbkAFd+dmDhYjzfm+W0moXucRUTJhYO6EHsuTnqfvdN0XOecXAOPaKt/q+IG3J
         c3CuFuiuNoy2pxsEN/GaHbZOYeXo7vFvsmHsGEaMKREdHqcRjmlx+mc7xGuakXuOCB1C
         EBxw==
X-Forwarded-Encrypted: i=1; AL+hErGgTaZVXU3uHtpp3HuqTT8lGFBdlyxDdC7HmRkfIunNOgH6WpVu02vS3DoIykKx6KwzsiqVvg==@lists.linux.dev
X-Gm-Message-State: AB4q+uF9Aj9mPzNUatOZMrTujVK1pB7NglIyUbxaqil70Wwp3I/adpsY
	QnmJoFANFBvybLZpXYHqGfpwRk3JW+94lXmrfBNdS/VsptzEbDPzujVx
X-Gm-Gg: AZFdTZe/S4wEpETEVVdv8yxIdgGgbg7W2ahof7Yj9BLHPb9fcHhD3+7JgR88wvyQOf5
	hI4WEj2PDLoU47DGX/qBVvC1FvlJtKKW27Gne5ECBZ7lKlcRThdUY1aJ7PiDs0r6uR4nCWEGqsO
	QcNL7zJ2a1bBv96TlN2FC9424XfUfS7MflShIaqdX5iwQCPtn37eLNWAD2BwA7z6uY5Iu+bNizy
	7W05LqwgXiTEtGIDMSblaGxVUvwO73/04GJSRClqQiUqHW2HfSKWxGqc0jw2pj/2hLcGIvrwUYx
	e88vsgBetSsupHtEhqIQ3r4aQjRei6uwtuQvIRK0TVew0WOwdcXOyLuGjwm4BFfk3hS9mXlwEXc
	4V7D/pfCWQMS2gofc8CSScch4rsvDjzDwmwUpXgckYXEYNJOGCcAIwsUmyi1blgIILiH2s2EvnU
	j3FhbmOukqn9AtCxWkWy/bOLT/reCMBR+/BKPDkZtoQ86v280w0ZsSPCTZbDs7sdfnWsBXJ+Skb
	YRlkddOFv+OOxTVF6lvf6zN4TG8oM+A9Q09jov34t4afdJrbKIk1eQdV99v5ip9U4ddSXKLIR76
	o6GRtJ+b+1QO/eZeZqXPI/Vy0zN5mhL/iOlaekzS2dNCvSAUUhP8lh2d3lpcnBi9CQhZo7fMGgc
	FBcIPAbHk80HDKRRCnkiuZtwkD4GI0hbLsQ==
X-Received: by 2002:a05:693c:2d89:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38a9a024062mr4720620eec.3.1797729627733;
        Sat, 19 Dec 2026 17:20:27 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:27 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 2/6] ip_tunnel: clear encapsulation metadata on decapsulation
Date: Sun, 20 Dec 2026 10:20:00 +0900
Message-ID: <5d784bff984ce570e7c115c36d43ec8ecd70fce2.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

iptunnel_handle_offloads() records inner headers when a packet is
encapsulated.  For a non-GSO skb without CHECKSUM_PARTIAL, it then clears
skb->encapsulation so that another encapsulation replaces that record.

After nested IPIP packets are decapsulated, iptunnel_pull_offloads()
clears skb->encapsulation but leaves the most recent inner protocol and
header record active.  The recorded inner_network_header can then precede
skb->data.  If MPLS is pushed, skb_mpls_push() retains the stale offset,
and OVS fragmentation uses the negative network offset as an unsigned
copy length.

Use skb_clear_encap() when removing tunnel offload state.  This clears the
inner protocol marker and the other encapsulation metadata together.  A
later encapsulation or MPLS push will record current inner headers.

geneve_post_decap_hint() marks the skb as encapsulated again when a GRO
hint describes another UDP tunnel below the removed Geneve header, and
relied on the inner protocol surviving iptunnel_pull_header().  That
value and the inner header offsets come from GRO, or from
virtio_net_hdr_tnl_to_skb() for a packet written by tun, tap or vhost.
Save the inner protocol and its type before the Geneve header is pulled
and restore them before the remaining tunnel metadata is marked valid,
so that GRO-hinted Geneve GSO keeps working.  The hinted ethertype
cannot be used instead: a virtio packet has inner_mac_header equal to
inner_network_header and an L3 inner protocol, so ETH_P_TEB from the
hint of a nested VXLAN tunnel would make software GSO drop it.

Fixes: a09a4c8dd1ec ("tunnels: Remove encapsulation offloads on decap.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179638227378.3146.17732161383387547386@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 drivers/net/geneve.c     | 14 ++++++++++----
 include/net/ip_tunnels.h |  2 +-
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
index 0ab729f055ea..429493e923d4 100644
--- a/drivers/net/geneve.c
+++ b/drivers/net/geneve.c
@@ -576,8 +576,8 @@ geneve_opt_gro_hint_validate_csum(const struct sk_buff *skb,
 }
 
 static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
-				  unsigned int gh_len,
-				  struct genevehdr **geneveh)
+				  unsigned int gh_len, __be16 nested_proto,
+				  u8 nested_proto_type, struct genevehdr **geneveh)
 {
 	const struct geneve_opt_gro_hint *gro_hint;
 	unsigned int len, total_len, hint_off;
@@ -628,6 +628,8 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
 	 * After stripping the outer encap, the packet still carries a
 	 * tunnel encapsulation: the nested one.
 	 */
+	skb->inner_protocol = nested_proto;
+	skb->inner_protocol_type = nested_proto_type;
 	skb->encapsulation = 1;
 
 	/* GSO expect a valid transpor header, move it to the current one. */
@@ -671,7 +673,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	struct genevehdr *geneveh;
 	struct geneve_dev *geneve;
 	struct geneve_sock *gs;
-	__be16 inner_proto;
+	__be16 inner_proto, nested_proto;
+	u8 nested_proto_type;
 	int opts_len;
 
 	/* Need UDP and Geneve header to be present */
@@ -701,6 +704,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	}
 
 	opts_len = geneveh->opt_len * 4;
+	nested_proto = skb->inner_protocol;
+	nested_proto_type = skb->inner_protocol_type;
 	if (iptunnel_pull_header(skb, GENEVE_BASE_HLEN + opts_len, inner_proto,
 				 !net_eq(geneve->net, dev_net(geneve->dev)))) {
 		dev_dstats_rx_dropped(geneve->dev);
@@ -713,7 +718,8 @@ static int geneve_udp_encap_recv(struct sock *sk, struct sk_buff *skb)
 	 */
 	geneveh = geneve_hdr(skb);
 	if (geneve_post_decap_hint(sk, skb, sizeof(struct genevehdr) +
-				   opts_len, &geneveh)) {
+				   opts_len, nested_proto, nested_proto_type,
+				   &geneveh)) {
 		DEV_STATS_INC(geneve->dev, rx_errors);
 		goto drop;
 	}
diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
index 5cccf4c0e691..90f4c9ca1cc1 100644
--- a/include/net/ip_tunnels.h
+++ b/include/net/ip_tunnels.h
@@ -669,7 +669,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
 					       NETIF_F_GSO_SHIFT);
 	}
 
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 	return 0;
 }
 
-- 
2.43.0

