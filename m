Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467888;
	b=T2No15V8a3FaJ0b3mWor4VrlIjzw7c7yZmuUlYSLoyjoCbmUd9ARg+pAZvyl8YWp+7+h
	 CJAEn3Mb9MeCgpK+4YD02TRDMeOdnGQeIGPmtWE2kF1LyfxIApMoEgoZUPCUGhP2G5zLE
	 ekO7dcLOWyHYMejNgJxk8i4afeuLy+J9V+OaqJXlVA64zQ6hunbZEjLYzG4BHkgSlW03t
	 qDUVntbaA+DDDwqGOBJ0WiBNa9VFVEiQD4dpNVstDwq5CORRNavtivMMdE361yuvVm7v0
	 O1SLYUZXXP50PZ+Ggw982tDU9202hdnOBAh3f6WCGvZxjKJ5PbKMLpMEdXu+1gIXBXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
	b=U+MMZ9AWpSVP1hIRD3DxcrlahUfifsncnO7F3SMs2xnrH/ARrvOR0+/uoTZ+m28r9MIa
	 Y8lSrVDshXIZnzw7WogorgWgnIbAwFpQ9OZyIP7WZB/YHt9mQbqU80XbJ0U5qwrBdJ+IR
	 elu9jz7Tx5o0jVBTva5xDli6Xp0EHVQae4DnYadCX33/EgHHYzQ+xGBH6Nwtbw+YmtssI
	 PVpup2LT0VvfotMQ0z4mNEGps8ML+D/pkbuku2zQBI4aQTdNrIhgjA1IlXWPmySwa4q07
	 tbP3hWmJ6diZinztPVR6N7Fk3S0qC0Y0k8J/zlGPJFDBqkNlKRGmRNACmQl6HL5iKBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DB44LgJx;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CE04606A697
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CE04606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=DB44LgJx
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so2242894a12.0
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467886; x=1799072686; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=DB44LgJxkuiqsd0Q6/+sE7DnedHn6jbPZ7Dd87bSgLsmUG08zq3For0rht8hVbJg3F
         VRllnKkhHhQWHjoXCf+6nMtxNCcOBb9sPPebI92iohw9rcLOmrvmcbvfXs31SkpMSHA4
         9gjDnUeMfmsgjeXGdMrYqoYLfhPSLuoVXWtdKEysa1rDmlz8A6dZB2t5HN84F89s1D9S
         TkOEWY43GpVxpYyQAO4q9yJ3sm5+LUnTnay4taRGYQ1iWkpu4PwJgE3YpgnSd8A4u7Nk
         +SS8K3emOwlDx57PH8Z4MGtPPtQgu4HI0/8SOLRa2/rLfyivMTOebTbG4FW4C7ItZM6a
         n59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467886; x=1799072686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HE2o/wd0a1JoxqKd5u9sG4fOW4ul3mneN2hm8gHVSGw=;
        b=Wl2rRHsqoMVhj7N+nHYSEimPhxmhVwNAS66Fct7Yjnem4+bDHMUvHFMEnIzhyzUTfc
         yGHRK+IJjfTDBPR1Hb12nBsJgTXzSfgTEhV1nUwYsRlgFfwJDMhXZ3EcvgJDhQoUtmws
         5ZRCfB6/3UJudGeGazdyFv49OIFseTWkMYnhDWHfG7b+m+vpIQJaGyPlqSrDtyiFdWeL
         cuWTbNIZpv1DyJM95YcVMkM6DHbOfukUcTulbEGG4Bd5ZfaqjTnTqg24KoIwq+fXD3T1
         XL+EYb9EKSr2nvVvFHtrFnxTXztkSGTUvqp3LMB5AO7ZG3lZ+kERdDTSWgTNVdoCD6Fu
         FhUA==
X-Forwarded-Encrypted: i=1; AL+hErEXsuIqTzb410KClvrtjKiTZmBx0Pnqe810HPK5A5nTtHwCuSBmPfkPUMVyPL5Cndm7LE6IqA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGXiiplS4FDc2gHYKZ3noNp9qfJZyztOLq4WUpFTdvoP7KmrYM+
	TkiP4wOBVAB/TFtzq0Kz97AqXqmO7B7gIslqMFsUmWqd5Trcww5Nes2PlMyArhBoSJZKnpEL2H6
	Bd9peGnPb
X-Gm-Gg: AZFdTZdpLLw0iJVospk7q5kzAQcWrSdPYXJc7t1AlgliuN9LXvLDYZbnN6bt/3+Bap6
	BmTCWXTa5J8vVtq97liE/gVb3v/gWWqcKLTFAxJ0TQmrfTc74qgyiM4YP2pzt1KxkiE6j+MxShE
	V02qpo/AJFPwInkzpIWmoi0WbIbLcKwEtc+JNBAyZ3ZhvH+ITmxm+MTpLxxDr3DC6iqQwbEp0HQ
	JXhG/WA8cDx6ewQ4QwhiAD5WuW5nPLL2pk4bp8VFthcpsu5FU2CUQ5leKOprDdNj5nih4/sqyVd
	MqD7H0PFWTessA2QwkrHJ7Z9OmEKtlXrVMsoFDxUq32BzzfHGo5+0GsbYPiGltt9hoKIf8i8zJq
	+wUf4DAxaUAHAD605cQFl6+uKgqsHfnzulL2Kb1wT9KX4qxbcB3yg2DcxiEzUns6Z+4ZiklVHvx
	TXfS10lP4nZCbYZi60qGVKSQa3X9z+/l2xjBAWOX/ykjcvrLok+pmpqooPlXN0Bslazr2a7pYfn
	zldsgNj5NtAL1nKcqn5u/OoQIVsO2bxqmXWalhSY7fEFbgCJ+/1Uw/qXMhyqXGRuoErC9zaivP8
	vLZvN85lpw0cxm0etKAc87kttIM/p5bbgRA3sIhf6c8jMZaK08OY+zfnd2udZmEGQACHUhh+j+A
	dvT68lnvCI5eRKDBKltIErGpBVZbB9EkSgvyuEDZ9qCMVOiEA6BjMuhEd3RMkXCp59cM6W6Yx9N
	XMGrhj50LJoA9D/30hwKmiDsFRnnnoQA7TZHQO2iq8tuLpIvfWnJ9woA2tShy46rrGxlqmtAhQl
	wJZIeY3qoqJi2jP9CsgKn9mvzWzLbA7Lp2yixA2cSRst1Ghx34DQkhLmoskx9YbDZBYsjzd0leB
	NqfcGnOjH53CP5UJzD2+unyv7cdF7wpGawIIfn82ldGlLVU2RgUe/lTpOjHpGwbuetGUEJq8Qau
	LoftMtDGa
X-Received: by 2002:a05:6402:1ed3:b0:6d3:e9b:f3a4 with SMTP id 4fb4d7f45d1cf-6d30e9bfb5cmr9033287a12.40.1798467886379;
        Mon, 28 Dec 2026 06:24:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:45 -0800 (PST)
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
Subject: [PATCH ipsec-next v4 1/3] xfrm: set the inner transport header in BEET mode
Date: Mon, 28 Dec 2026 15:24:39 +0100
Message-ID: <2d9e524409bc3a44a767d6d0d7f795587dc24f09.1798466595.git.julius@bairaktaris.de>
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

The bug was found while chasing GSO drops on forwarded tunnel traffic and
confirmed in QEMU on an unmodified kernel with the BEET cases of the
selftest that this series extends, with which the fix was tested as well.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: message says how the bug was found and tested; the call moved below
the option length, clear of the check that ipsec adds to
xfrm6_beet_encap_add().
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v3: https://lore.kernel.org/all/b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..3a0e8ab44b388 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -235,6 +235,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdrlen += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdrlen +
 			       (XFRM_MODE_SKB_CB(skb)->ihl - sizeof(*top_iph)));
 	if (x->sel.family != AF_INET6)
@@ -369,6 +373,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	if (unlikely(optlen))
 		hdr_len += IPV4_BEET_PHMAXLEN - (optlen & 4);
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	skb_set_network_header(skb, -x->props.header_len - hdr_len);
 	if (x->sel.family != AF_INET6)
 		skb->network_header += IPV4_BEET_PHMAXLEN;
-- 
2.53.0

