Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185867;
	b=CShBi529gbD/p3zFR6kX+f1sq3ePsSaXM/d9/IReOpe4QGSatMzK6dqt6fJVly39mTeD
	 wxaxvK07RlyD5zV/A1o56x8bsIWxqoifYvpPtFKUHKTYZfJIbmxJahkfpkRGDGnglFP2M
	 KU94XscvTVySt3QmprRdpu8tdRCkmbQmk9hW3X5bib2ttB9SNFs4MUfpkoU8Nd57VXjU3
	 kGAUXmrsm3hbaCfqPDYZ7lTpm7dh/vbSUsD4TKGU0fX7KeMz1udMh2C9wPktGu/GqD6s8
	 4Np76XHn/GYjUHDbYiYvNo+AvhNck9LyRYRwSTIC9uLrcB8MeXUeC84w7RY+RpmaiDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
	b=jKlb0t4GOv9TtE7s6E3hxn8w0QdHO2S9803aIgmnPWowhYYBGpHj0F3l/AT/YqtNdj1M
	 wuVpWRxdWcLdpcyKaea9fJGHF69pjsRwBGmeUSNJq+iY7AnHzpTYTBG4EtGZCGGOnAvyH
	 jSBsapsOqo4TInDDbno5s50mBeYbaDAmQ45DYsSjhPKN0qDPysAcIRpY4Rr4BrFd86D4n
	 ua2HemeZFMBCwSgE9jg5Vo5UITHrWKIiuKWkXMZ36mV+57abntYhMZ2mzQ3SzVZ6cDkop
	 JwyxUOa6g4zGncX41aQxF8tSgxSKgH3rTPypaj4hq0z4ALkeVtL2z+dHWPVw6aNkAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKC4hM27;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8224E606A31F
	for <ipsec@lists.linux.dev>; Fri, 25 Dec 2026 08:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8224E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKC4hM27
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1504654b3a.1
        for <ipsec@lists.linux.dev>; Fri, 25 Dec 2026 00:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185866; x=1798790666; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
        b=TKC4hM278kV1rCdjLbvz4hRKpXhxbvjLgQxP71FSFBKttJBzdXLL1q10jauKcRBCM0
         jEpVI2oNQA+Se1z9mBh3lH0YV3MaNJd0URgNk3gJKcBe9rHF5gyg8KAzQv0hiWc/JFzn
         S9LXHgROlRJAT5v7oUte96ZkNA7E3SA+ILAELcQP0LCIL7otJrrEfyaCSDYmevfrkbpQ
         QscwQGCPGSDkgh9i7qgSWbV9p6i5kKg4i+fpJoHCBpeQ34tvfWedIgCT5YQAR1a0eDs/
         2DWdZHACHmo9M+LFdweY7ySIkf3MM1bHy8vpVB62auTaS9oy30YSXx8VU+gSxIstf8Hk
         nP/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185866; x=1798790666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mxh6NgBpzb99ogLpouhnJjOf3tjroOqN7nhezjci7gA=;
        b=GK+ehneqocgGzHq2+iFOwqXaJDtn4PYEGOQxoiNRwib2D/coRay6cmn387sZC64P02
         E6+VFyZKRWT51Z0Jx7C4uuFxF6/OyUFEfok35ynbmVSLyIubrsm1fnnCJWJAiYeZn3wc
         LZzmP/fZW/1BhFZlx5qOIRKn75mFg8FxvWbkEE6jfRtiEUTK4tih4ylh9ObqqBkzsi9n
         VkLzlwyMeVY/ZaWW6wflEsnNqaVII3u1xIVe6rkVjEMSr3PqMvrC28xPfcgHPu3bzhT9
         Dal4ppf6PPfkXQ9O3eq91HW4hyp3CaPZ3wAdgs+QhVptgAX+krKNWybFGjdfLUjzbhZE
         3yDg==
X-Forwarded-Encrypted: i=1; AL+hErENdct7h9LPkTuBveQDJMK5TVbAgB9mrwYPAmUi4Foe30np5NTNAxe0BP9IkWCmHilK3axksw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFK0BR54zJKO9O/e/ntLOyPWry0sc8uftPHJXGk7qpm4aJ4EB1H
	CgDkxhHpzI/AEVG/RSmh+fP2v3oPiJcTHBTwk5xXud0M1fDbyykBTWc=
X-Gm-Gg: AZFdTZcLAFdvHIsmsAgPEnqXXHGWlJq9U3ZUg5CVJgLOaqrDr1Gnz4CciBs2CY3JCTw
	U6llyLf0wBRx6u8zjNwSFsDvXMgvXj76t0Hz45kpGsYlTyBi8Lq49YGKDeSKVUvNkB+QpFny0wn
	libdG9OKsJCzbCF3Ec7ktYrAvgUEA8QAgb8YyGkOO7kb3eIaVhX0l1UIktR9WEG13y3Moz9r5BG
	XLMQs8J9Z1Jmb2vm5yM4OMXw09YPkcpvwqGpbmTmwhlfoATdUQG3pHHCfRLRutxBvNeRvlcIlP4
	TYmjA2KckjkD2XnXXii7nUSZIg7/+ljIaX9msGntlKTxH9i9caVWZDq32IIIO1ERmJsde56suza
	AhEHvw7H0v2iFua8cdsis+26wj3eznQxCBxY+bDenTdoqLF4Id03tg7ivjRRTCrBIB7Iy5DFF7H
	KNwUIpDSthVP9U74Y1JSDj5ENEOqGKs3e+Kt5grXHpyh34IGsfBqxzDspISbpL01jclVyaf0LPA
	O3fJ+ySu0bKb9tMrfCpAcRiBfpFVczNmYHklCY/uPhYa5agYmbN8Js2L389Vqy+6vPi1GBSBfFU
	F+K9Z87vOEXcRrdU4zWRul01MtmOouDLmBSXO8Dj+V+1NDlWuMXxzX7xw4Ekc2cvBndFHLEN39j
	iP+6LJ/bxg2EX
X-Received: by 2002:a17:90a:281:b0:3bb:f0e9:7b70 with SMTP id 98e67ed59e1d1-3bbf0e97f6amr3879416a91.25.1798185865544;
        Fri, 25 Dec 2026 00:04:25 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm31338064a91.16.2026.12.25.00.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:04:24 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: limit recursion in esp4_gso_segment() and esp6_gso_segment()
Date: Fri, 25 Dec 2026 17:04:19 +0900
Message-ID: <20261225080419.201388-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The transport and BEET mode handlers pass the packet to the GSO handler of
the inner protocol. If that protocol is ESP again, esp4_gso_segment() calls
itself. A GSO packet whose payload is a row of 8-byte ESP headers with the
right SPI recurses once per header, and nothing limits the depth:

  BUG: IRQ stack guard page was hit at ffffb019400f4ff8 (stack is ffffb019400f5000..ffffb019400f9000)
  CPU: 1 UID: 1000 PID: 63 Comm: exploit Not tainted 7.4.0 #1 PREEMPT(lazy)
  RIP: 0010:esp4_gso_segment+0xa/0x550
  Kernel panic - not syncing: Fatal exception in interrupt

An unprivileged user can trigger this from a new user and network namespace
by sending such a packet with a packet socket (PACKET_VNET_HDR) towards a
BEET mode SA. My reproducer also routes it through an SRv6 encap and decap
first, because otherwise qdisc_pkt_len_segs_init() drops it.

IP-in-IP and NSH had the same problem. Use the limit that commit
006c8b834aed ("net: gso: limit recursive IP-in-IP segmentation") added for
them.

On commit 19ccdec18fd3 my reproducer panics the kernel in 2 of 2 runs. With
this patch the packets are dropped and packets without nested ESP headers
are still segmented. I only tested the IPv4 side, esp6 has the same code.

Found with an LLM-assisted code audit.

Fixes: 7862b4058b9f ("esp: Add gso handlers for esp4 and esp6")
Cc: stable@vger.kernel.org
Signed-off-by: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>
---
v2 and v3 of the IP-in-IP series also covered ESP. That part was dropped
when the series was reduced to the two IP handlers:
https://lore.kernel.org/all/43510074c063f57e5738ecc55057e7fbbcdb1fbc.1789802623.git.zihanx@nebusec.ai/

The reproducer is available privately.

 net/ipv4/esp4_offload.c | 5 +++++
 net/ipv6/esp6_offload.c | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/net/ipv4/esp4_offload.c b/net/ipv4/esp4_offload.c
index 2309468..261c599 100644
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -19,6 +19,7 @@
 #include <net/gro.h>
 #include <net/gso.h>
 #include <net/ip.h>
+#include <net/ip_tunnels.h>
 #include <net/xfrm.h>
 #include <net/esp.h>
 #include <linux/scatterlist.h>
@@ -220,6 +221,10 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* The inner protocol can be ESP again. */
+	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
+		return ERR_PTR(-EINVAL);
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index ca947cb..b37d0e6 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -19,6 +19,7 @@
 #include <net/gro.h>
 #include <net/gso.h>
 #include <net/ip.h>
+#include <net/ip_tunnels.h>
 #include <net/xfrm.h>
 #include <net/esp.h>
 #include <linux/scatterlist.h>
@@ -260,6 +261,10 @@ static struct sk_buff *esp6_gso_segment(struct sk_buff *skb,
 	if (!(skb_shinfo(skb)->gso_type & SKB_GSO_ESP))
 		return ERR_PTR(-EINVAL);
 
+	/* The inner protocol can be ESP again. */
+	if (unlikely(gso_recursion_inc_test(skb, IP_TUNNEL_RECURSION_LIMIT)))
+		return ERR_PTR(-EINVAL);
+
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
 	aead = x->data;
-- 
2.43.0

