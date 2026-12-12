Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093002;
	b=UsXLAulwcbpqR2Wqh+6AnPrtPIzLiMuQWUdKlEXedzXX+QznAplF1qvG/GGiYPeCBQR5
	 ic1BD+TV4/QwQXUVWiwSFSwGQLRXboWjP7YjMd7xj0aOepsZQs4pp0TcLl6geuVDT1Oo3
	 hWU8Kll4UK8acXaZ6x+PS0nQJGnjZN2jFdU3pp9b6ST96zJHbEdpsecDP8qix/4vxPtc1
	 FdgrnEtcdfrcegx25XduAjgM5AW4hyxagcgG/sKwSd3bs6SkcAhar0+wKLxiuE6iXmQSI
	 KiTCMU91fzjaIdz/tJ2e5lbH8oKaGWX/nkbnXFONKtMpeXt72kFRRj6ApHvljMEVGbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
	b=OfE9MkDpSS8beSJsO0vF+yS8DbPubqUEC0J97SrxRQyfsNAI12KjxTus0+SJVSMpS9ew
	 XApJkAJ9rtklgIRdEmxpOAVGWLYan/XxWv0QnRO61pyJf3M2sx5P4R35Dq+IP0F8DStT6
	 TH0ZgfSERjTxOMWANAzoF/jEAgJ/3T10+KKvNjTyGwV2gb8is/rXPXcM+b8Koli2eVdb7
	 L2WSSLPQFAXL5IikaVJ6rZyBlDLQ9lKY0YhtSl7umRurfYD5P7sZCxXHG/ZDTqZMoXo7r
	 fkXZpo3Zekkbsj/AFJtmYmLRsPH+F3kFRnvDcxkUY51SUbkj6PycIS4pqnEGmcIEDOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tFaPFt1W;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65B0606A338
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65B0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tFaPFt1W
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c52640e8b95so385751766b.1
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797093000; x=1797697800; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=tFaPFt1WZfRVObqWMVGiFXBuGv1e9OyLqOkn+WinspQ/tDM2QOCvFX43PRBj3Ewk0c
         kdWVYqDOWWxTdVMan9vR931P7X+6R0v0rnotik2lnz8Ow7uqCYqic9iw8kKMYag7MIV0
         uPOVDUkyPFR+rrv3TrTZhL7ZoiZBI1kHc0tx3L0AEhM+IsiBxONwOs+9Eoq8OlucS+WN
         LXsntZteJVpBZUHugK+VxbE5yUBjrhn0+MCIP+DeO/IeR6NnlSbmxJHGOOkT4RvcdIbR
         KjRXBMTX8a7m4bb7lBUlKmWx7lKCJ/c+0Z+tMzacruz14wZbVk2SDwJmz8f0zSohHjL5
         a1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093000; x=1797697800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEY6fkvmmXqK+v2DsaiLNNJGc7afVU3ZniSvvQETnvA=;
        b=tf9yCk7SJMBUksMx56fJtqsYFHlEaIccTL7XUVE5raI7+tDA3WurhOszI5/emjRxzX
         M1Gz98HPQCdTYrqY4jsiIrXmkzLcl5jh/ylpUgEvKLDD7bc/clbL/B2euF2hMazeq+Qe
         7bVUwv32d8c0VRjgvJVsjuz5TBzRBxZjg+r4noKz56iFPQ1U+QZjVrOxwY9Bi6P/BIRr
         uyT2EajFydTQ7C/0MRlK853dRudliseKcJ2y/NgTw//GHK9Rpe2WacSkKZWxn9iEoOFQ
         sXeWw0X6P56zBkRhgkxqIIq7a3KiAcfn3fDR8LI2qxXtVAXbfWobPKZif9A59BbvhKI6
         QmxQ==
X-Forwarded-Encrypted: i=1; AL+hErFtM67/7WAv6I2uIY6jDlytq4UvP5qYxjyJHCbTtDxvA2iM59gKEJVwsoBHsHpYXMWz5GO47Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z+cilfc7U/+kG7SER0Mv5olNQeTeLdQcUjJas6arlcxDbD59KO7
	h+QC7LTRZA7ROrDYbKWyMJyrsxonXtPHU6of7hVj/7jzSkF/Ouhn7DBDFXfXJF2tFw==
X-Gm-Gg: AZFdTZd8nLmx3FHUcFTodO7xqBeqtZcmRle0/rL5rCIjuVV33t/XIyZFL/hM8c1A76d
	D10mXkZRS5ZFAWZjPt7MvZrQpJdi9M4gPy/qnd5GazsrRAqpAGydPkNko42nKNxwjiIsvR2FzEC
	RZ4F/OJ22XQAqnKXSrKvZKuKc5RK1GdR3Cx3ZYAXLexkFDjamefvlZlec5K1V7L1XlF1Fw7jDWh
	HssEGSnlT3BVNBl59z2ux/N9XIwkJis2Uk7hfDcRGpnzPiPH1N7dO+eM0JrG9PuCeo3AVeZPC0k
	8Qox/PqJ4xGJczG5yTG/ljq0lS6ZvyPVxHBn7WGKXEGnDJ+hqkEAZlQprHBwR0shrQx3zVCTl46
	MigW/0oydN49gR2ZtZQtsvQs0iQxRGqqNLHh5xTRlhQNNhxnfVwYdQYFuOjeu5GqURrKAhMm2th
	Uvai/41LrTQHDWeQPvV0auagAl/BVG1+RexY44UgJJOFv5zBNvjZ2Chfp3Naq+LoFGJjlBAOJLS
	tSNVHDewBnqmiv+nQh3qHi5M8nx4u56emKhQZ3qcHnxl3uODEOuHvkPG5nM9uOkQBNovRjq1XWF
	h2Bo6MHEFE/Wrpp4t1S2l9jz3YKHX+tm0qVm9xmMM+1KA4WPvSFYttpv/m3pWQ2bmAyfiQN86J3
	WgIObapB6GvO5hvJYWl94yJIlc3H8LT6Jq4BgdH5w3Bix5BvmD3u7lNlxpEH5L8nwZD8MssHsA8
	5mHDeUhpbv7FNQZHBAXFD1iy0jaSV0RxarfMAwa7fWV23Iw4P32BrBVPL/lKAQgE06BL2CPPRzk
	pSmHC/rCejbyC7MZTSERqjvUdRlOwqRCyF+LyO7nhEGzbejJb10+LdohUf+3BM6XW4lCrSB7mgy
	25RzIRHe4jU=
X-Received: by 2002:a17:907:b41a:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c55f39c7690mr92787266b.43.1797093000191;
        Sat, 12 Dec 2026 08:30:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55f07459a3sm63919166b.5.2026.12.12.08.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:29:59 -0800 (PST)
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
Subject: [PATCH ipsec-next v2 1/2] xfrm: set the inner transport header in BEET mode
Date: Sat, 12 Dec 2026 17:29:52 +0100
Message-ID: <7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de>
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it since
commit f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB
is not encrypted"). The BEET encap functions do not, so
inner_transport_header keeps whatever the skb had. For a forwarded TCP
packet that was never encapsulated it is unset, and
qdisc_pkt_len_segs_init() gets a negative inner transport offset. Since
commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
without crypto offload; before, the header lookup failed and only
qdisc_pkt_len() was wrong.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..b77c2dbf30e02 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -364,6 +368,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
-- 
2.53.0

