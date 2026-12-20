Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729650;
	b=Obu0txShf9pvnoLJs04U9op63CVMnRfiZK3n2TPI5OmNNCj+UkF0NUsfkiywsgKGEhxH
	 mibFE1yt8R8E156coKvAJ+CE75HryAHubcrgSkb/2quQTtwkaFA62M/4LSyX4F92RJ1NP
	 PKEA/y94TfQUA+kI3gt5cq5IMNZYRhHxunhXoNEFibWiEOR87HHOC0PAQl3TN3ucR0UeE
	 O7P+JImzxX+dK4c6QE2BftLW35ZyqcDk+FpSxtUzQJbqotmV2y3w4fvehaRA4+9i9pxsp
	 PHCkBMIdarySH5/zEjPKR/RN5jNhepEadeDDzsnCAnfX1+3gThcFnEDmJi0lwFY+DIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
	b=vaO+9IXc91VoGk0ghb52oEvwH8J2tcRVNXDy+O65S6So54tBW+Fodz+XvuHJRYPn41Mo
	 h79jmMgRdY3TfFdf7n2PhKVtkkPIux2tou+o9SFspTg1RVTIsjOrjPTbarHWUc4Xv59si
	 D5i3IlcCodouJZcbo3S8fpNTYBm8O+yrnAQt+XX7563d92AkgJoY37g4Xx8wpj7YDVHqS
	 UABAQFFxLO2cbhi2h1KZ78oEFFkE58d3CEHv5vnv0NBqoEzXvjiKHtQbk750MD6sCgRqB
	 fALsBXObgPdRyU/ZBkjj7Wn/F3BVmXeX3a56RyJM9E2y6CP8cBvuoQ0qrC1yRt6++tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBjAL7sn;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64F5606A339
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64F5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBjAL7sn
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso712920eec.1
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729649; x=1798334449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
        b=TBjAL7sn0Cp/MMbyPf4rXuEZGMhZXn/xnqFBSaw51WtXImw4Z3i+QdpWIoGf4e1kz6
         BxdIZ8rCDavbGFV9Ok4sGI5oZNZz4REXjVs2ZeRITr7uAyZY+Q9KKHt32K9RvGHfdqb6
         IiujLB8motNRZiFU+zd33ylz4Pc3hWEO/IGSrJD6dCCPPkv461tpY0S/qvscpHOH70FJ
         YJllv6LWm2y7afceckIPUXOnYNGDmPk01cqLTOKX2kqRW3/Fu0MZhQDlF15+ojXPsLVs
         k9wsZ+6Lp49Gb7rzmbAo1NvgGFOmEqZY3cK3ViHnSVsCvbxmzTIoVlVKjBu2mW9R/GRY
         b6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729649; x=1798334449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2qvJ1940pzCKxwRPkwxo5UGSDPhqcfRXQ5xvsSbGCPs=;
        b=1Q+9Gu8nwNxzfmHW5/LFqu85679Bc7FMMoD1SpYkpkmAfhDD9N+vR2MDq4cMgVHtFv
         Xb+8YnLZcMz4XMEWnGNGStdDNEO9GUetOcpHEnztJpcj//g2y58Xd2QYYRJGV85UrQIi
         NcQxicPKG/KRRSgRsPEu0xILuZyOB3K1QyAH4KlDOoK6n65ifue25fQb7JSPdJM4pTOL
         /3N4IWTjiUPWw3N/HSobwpAwewRCMYIfcXCim1HR8hxyHZwISib558CByYbzcJA8Ct37
         aqteY+or06Yd3apOzZhHkDLC3rF4pUkkVNmNm55NYqjopLnmDtYZxGt5yoXNAdtGM+MN
         dv4A==
X-Forwarded-Encrypted: i=1; AL+hErEEhpHmil8yqvT25JnyNBFR7SOhu8QF9ZMslKyVioZKEo5K7rumcgOVWXfO2vcT1e/0E784mw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsIesRd2Jw+oDxSMn1uxmnpyVw2wiFLr0TH/QLcKClEwmbtKiW
	8x3zToojTwYGkk1Qq39dtnkf9iCDoUauc/5s7Xg9flJiIiDcrGHFA/BL
X-Gm-Gg: AZFdTZcRY0rvbGXPNRsWvxlbkdGHgOhupVQNgvZGEawnoAgOYopIU2JyIXaQEEMhd2Y
	n0BP7dLgR9G8dcZ1ZXciRx8SWjHQae7WP7iNZdvKWoq9VfcPZyYvFgjYRnP9x1uwo+JGeZaEScQ
	lKz9/nNGlq7vGjlukagTebugP8tBKXbFnlwkGfC3RBIrPMBhMt+jKKKu7+8dOJeEHkj/rcjx0Jn
	NshGB54wop8dUB70vQvSnk84W8jI2y0MlkPWoguJ9+kR4BIDRJvPaJ2t0oHPubEIseaVG9l71Mn
	JQyZTew9Scjomun8aNBFAsHUuKaaMRsQ9kG8IyJRtaMC9xgQgpfQCIsTSvOWI5BSMOK4W/pK8e2
	hbOkL01x6CcMLN9iv3He6UkGquRFT0iZPy0dI9iK5Pq148a8wp+T5eHIZGqhdvcYjUDyT3SyOMI
	CF2PQNX4f3OreQyuvkqXoV3BFECdSolHcxsMY7bgY9Q0PDZ740SVoTeIhOJfO0pNt4ySS0QevMk
	ANfykGWW1FGjPMYShnET7RiXeT6n9okfT4cx9LXcwEKZL9/3AZbDHK7i0oYQCkDcnCmoOpY2+O4
	TGkF+hUktLSrqNhzpoofFtJuDt8rIlkc5liAQI0aSV0Mps1UssFjFFKnbZEQXKWXzGafEVAMc+v
	rKT9T7aH1GG78
X-Received: by 2002:a05:693c:41c7:10b0:38a:a191:bfe9 with SMTP id 5a478bee46e88-38aa191c410mr2075017eec.19.1797729648757;
        Sat, 19 Dec 2026 17:20:48 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:48 -0800 (PST)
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
Subject: [PATCH net v4 5/6] bpf: drop a stale inner header record when popping header bytes
Date: Sun, 20 Dec 2026 10:20:03 +0900
Message-ID: <09f5a79a613afbc5543c0cac04eb3ad3cd61e1a9.1797722463.git.kyuwoncho18@gmail.com>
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

A non-GSO packet can carry an inner header record while
skb->encapsulation is clear, left by an earlier tunnel transmit or by a
decapsulation that did not clear it.  bpf_skb_net_hdr_pop() only fixes
up the inner transport header of an encapsulated skb, so its callers
leave such a record where it was: bpf_skb_adjust_room() shrinks without
a decap flag or with only BPF_F_ADJ_ROOM_DECAP_L3_*,
bpf_skb_change_proto() from IPv6 to IPv4, and bpf_lwt_seg6_adjust_srh()
with a negative length.  None of them says which layer the removed
bytes belonged to.

After two such removals on nested IPIP, inner_network_header precedes
skb->data.  An MPLS push then keeps the stale offset because
inner_protocol is still set, and OVS fragmentation uses it as a
negative length.

The record is not used by GSO or checksum offload while
skb->encapsulation is clear, so drop it with skb_clear_encap() whenever
header bytes are popped from such a packet.  The helpers only accept
IPv4 and IPv6 packets, so a valid MPLS record is never dropped.

Fixes: 6578171a7ff0 ("bpf: add bpf_skb_change_proto helper")
Fixes: 2be7e212d541 ("bpf: add bpf_skb_adjust_room helper")
Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179752403189.3147.17573078481350931796@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 7cf8d9d81346..f2fd74b931b2 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3463,6 +3463,8 @@ static int bpf_skb_net_hdr_pop(struct sk_buff *skb, u32 off, u32 len)
 		if (skb->encapsulation &&
 		    (s16)skb_inner_transport_offset(skb) < (int)off)
 			skb_set_inner_transport_header(skb, off);
+		if (!skb->encapsulation)
+			skb_clear_encap(skb);
 	}
 
 	return ret;
-- 
2.43.0

