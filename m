Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598306;
	b=OPPXnpSr/QM3x091/NrO4jFV53du7wbdqNs6vIeI7+UerHXU1fEJFti8ZWohq7PUsW3A
	 KmaTBH931lJ0JaqUbUP3vuVEaAXx3HlAa8yX/rsq7Z3u9DzljlHo5SugrgIHxEox1qFQu
	 ve0gnCZYqNCoxXmMdyRmjEycuwPPj8xc8AI9us4om3vTkcq+dFgUAOPl05UD72/EFP1L4
	 SSy4QxwY6LTvBB5devmWd+YfMmUZrP37snUYDJq8Wttwrh51kBD6t1z+ME6KTwJ6X46YX
	 0gRYa/bxJ4Um25kkD5rnKOrdrWod3eei25EfFacBQYBxDZUuxf1aq22dv7bX8T9lc3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
	b=0CvsjBb3wi8DPkacjWXG663fGIugvHWJva1oPvFKNF6tQNfS1Mit1rBCJ30mY/YFQY3+
	 wxll8vbXaXrsf214Ax5HPlP///m/JTmVoWU65D8d5xRwjMsVnCWfVsJmBUPd/M1ufJFqL
	 PQDjVuM0Z6D8c+xDF/Y8JvCaPJdb16TJek8qGXwLpvOtsd0AtYtryczdYIz7+cwGuoxVf
	 0KjcOKW2hGq0ttQU44gsaVVVkp6g/948kYPW1s4i+ExvCTBw0j758kOxqF5KCbRJqCwJD
	 nhnf8z4qmDxzH6ZuLG+z9g4XIek/kpAeBj7YcWjx5/FN5Qz9wkLie2I5yWmhUDdyXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CpI5H3GJ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09520606A336
	for <ipsec@lists.linux.dev>; Sun,  6 Dec 2026 23:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09520606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=CpI5H3GJ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552e47aaaso65680366b.0
        for <ipsec@lists.linux.dev>; Sun, 06 Dec 2026 15:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598304; x=1797203104; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
        b=CpI5H3GJDZMQ8lXvKU6CB8FoKauUcsCFIV86OIEUjQhVQgl7keHOeTboT5QMvCk6A/
         ajdUPsnMlwAA58SGQN0SK3XUgy46RFr0uk434D7LRSsgF6VYJk9wlqwCrnE2KpaOuUVw
         MtyiYk2aZAXJpV4UI/KhcZIVyGeORETUQEkdB0mZQoc8owEa2pxhhzIBjsDkVOXZkwpH
         baXK62JePxjt76GrhcUWeRKNlYEEAnL0QUDRGaRBehzJISccWZPf9avIyTlrM9BR4Jti
         0dAULg1cF0vqactNZk5zkFX6xs8tMhKTCDZYtjcdjENqmmXauzYpQxlx0xkz7C7HTUHm
         b5YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598304; x=1797203104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OeJJS9+L4020J5AsN9+BJUPcLK4Lw0hRnWadkiNfPY=;
        b=LhqgL/GvL7qe1d3xux5NvVe28ZKWFTl8M82uip9KRnybzGy+rtvac0D8jESOON7pH7
         3VJ/oEHXUjNLFdwJg5l40MceRvLD688J+6tlpcCSRIQn2wLI40hB629djdLv2986UTJI
         A4Ixu0QfWL6ksrQABsUN1AE9qyH8RgoOCDc3gyHea9DcoACT6Z2tEUL/zP5qwHOPQjpS
         ifxI0Q+CSXFjkrDEK2j63pXpz059pAElc5cfM/HGnU2aAui+ZYmTsdSSBJ3oQGCOlte+
         qGj1Z1YxJwIY91fEL6ueQC6V7ooya509jkzYtG22V/MIJFn30KrQCK+SFQRFvJfAqfKx
         ggIA==
X-Forwarded-Encrypted: i=1; AL+hErEieCAol/cTwFH+qsoq8YhgkCl84bO46mSiL4GnTsuDiV2T8auB3dQjMpETcgvUPmsIbpf/HA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Ib3Hd/YiOHZ2SGbDFkNQbb+O0mvSp7FXOUYAYV5P5IALTcTWc
	34PeB3eRzD6puzaoF9mzxlGmKHbo83QxNk8bRcbN/I/9mHBOlC5Ss1Id2f/EXoU7Cw==
X-Gm-Gg: AZFdTZd9XK2m7VLtBAsXf0EOaJkCnEDK+bEzuIkcG5g/wVNA8LY+m8lJweu7uXnO+v3
	NCFH0VuhCuHSf+M4j/pb1reriPxSNFY0X13HrCAum8ZCyDveXVjX+qFXV+048Z+HhM9ZfgTzVJx
	JkJVYbP+DB4IxtbWt3YpadQzNf4u9u7ZOqbNvGZ5mHlTpzwesg7nFq0KZk2qpS2bpkXwONndbzx
	zCAT4B+IkSMEQPteP3zq/cnhZUL+2mEkUzzodaZBF88oDgWadS3JF80VsiiRSfMbAyf3rQieihD
	SG8Y8kLlJJlAo56E6H/Z7YvCs/etSEXwXLBRoKKBxyEO3abUCi9KopNcGGHD4h9BnEAI7Q5Lgk1
	o9ZUeruS+KBWh10m0YMVoH0EaHHVIMHzsyaKZtUcdWDmwGnbMIog//oL2EtmWN5g963pfk1u1pz
	rCPdfz+yuLc/z38kAE/VffHmXZ8mtHinlH0I74Ibv6/MkseQdRvKpoy6d/V+Br05dObcG4Lkon5
	ppYtYuFfywnifNP7HkcGwzuT7Nkz6kNhQMWIIIBFkBIdd6cDh5z8NsgASkxYOwQ+M2Dn3luaHwN
	hcowCZQfLr063Z3zDNPtxn/RsKMoW9tZrqg5WKiwKqhh4t9gaetZ98EoOrXxquFV2CUDvBBVIbN
	BzPQkdfbSgcVI84ngnmrNuHPUNmkC8NojJKjUi5Ew6TL80bdBhOp3v3InVmvkBy+orhqrmrYhc4
	z+EzX3M6wzBmBHp49VecnNCL1TykZYJ4f4R/2RG9BZR3ee05HYdUeXIU4rDff8zsuIrp8tY1Fae
	/mUEIsfhWQqzBgJlDn/5IeD9E8H+xNs6EQLdZ0z855TDsiV7k2NeLPW/s2Vvaou4ZCQ822NRboD
	EeH++4JEnO+ADSeXSDqyKaflqbaxDvAO0lmXR9GhM3ICyMW0ISeYLsxHu7GCuljfDQ==
X-Received: by 2002:a17:907:3e2a:b0:c55:416a:a908 with SMTP id a640c23a62f3a-c55416aab51mr252860666b.19.1796598304431;
        Sun, 06 Dec 2026 15:05:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380300sm373150466b.23.2026.12.06.15.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:04 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: set the inner transport header in BEET mode
Date: Mon,  7 Dec 2026 00:05:03 +0100
Message-ID: <20261206230503.627379-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Transport and tunnel mode save the inner transport header for it. The
BEET encap functions do not, so inner_transport_header keeps whatever
the skb had. For a forwarded TCP packet that was never encapsulated it
is unset, qdisc_pkt_len_segs_init() gets a negative inner transport
offset and drops every GSO packet as SKB_DROP_REASON_SKB_BAD_GSO: TCP
over a BEET SA stops as soon as the packets are GSO, with or without
crypto offload.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while chasing GSO drops on forwarded tunnel traffic. Tested in
QEMU with network namespaces on net 6902a2bb708c: a forwarded TCP
stream merged by GRO into an ESP BEET SA, once offloaded to netdevsim
and once with no offload device. Without the patch both GSO packets are
dropped as SKB_DROP_REASON_SKB_BAD_GSO in each case; with it they are
segmented and handed to the device.

I used Claude (Anthropic) to help write these patches.

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..e52d924fe8798 100644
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
@@ -367,6 +371,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

