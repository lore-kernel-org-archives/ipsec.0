Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578771;
	b=XVyEml8OSMVXyRxzcdBB1/7UcO/9K3p4YUD/T9Lds02m+yGgV8wdPbyLSVSDv0VQ1+DL
	 QUS40vLlwGDwngRZ/6BGQMjsWtBQswyG5tAsN1RWooYd1Hh+4V+oxhRwivtLseRfn3fe1
	 c5/h3+Pdt9pyj8iQua6hjbWkwOY6Vx2QEQpHWPfTV6kZAzq8hi7NxCCO0rE1wO/vSDUP2
	 6m19etB5dlN8gGKn1gzmm9ImZ0Eo5ym3GSX9bFxigm1gYT+fTjzVW1qXG0pjY2QnQ/6ZM
	 T6ENnEz+wOE+JMAA82dt+LdpmcYRQks+BmroQyNPRmCxMz4p9nBRd8zQvtKahiAW5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
	b=W/4+z5U7Kgy/IotUyxzA3GGi2Cai/auG+QF2rq/NRDDr1ayyhjkj1uoCgj9JjDKqvcY4
	 Nrb5XB4qvbt1NOwNas1C1P0YzmB9Rf/ZWJh+xFGALnv5J2vs2yIgBK0CpvZBk323WVb+l
	 dH7N/jj8QL4IlqpQoS5ybvKlQo8wr6jOhmIb5eGhN/tLdXpP732791oZ5pBEQ5WHOIz3e
	 b49ZR291XDqFn2XQ6vcxKG4Bi/4Hfxpmrx0Kz8e8ZMUFLIyo2opBk0wm4uFB+lKh9zPSY
	 3vw0/lUeqXP9UHRdMO/xrHAJAUuz4H8jePr6dXf1zQ3azv7qhNvJcKnlPtierWHfn5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn87GFw8;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D237606A32E
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 07:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D237606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zn87GFw8
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so11176275e9.0
        for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 23:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578769; x=1798183569; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=Zn87GFw8J6co6Vn086wwgQYs+IPGwCHWC90gXCP+kZQTt39lQ1E1R2fgahMMysE4S4
         EzKgNzRZa4S4UIl9dlfl9jTnq7wQs30CoKb9Su2DWXhpWdeP0js/oWniJ/6pDUE0v1Hy
         Y3hRsYe+txoJ//jvInrLoRlCjkQq6Zz/VTRFwG3MIzplvLARTMYEO0pIGCfIA6SvBEr/
         C5x343rYtdtwFUYxuDIT4EwLrWHsqVkXHw2tLXSZ5XsM/7LWBzJaA4tda/ptUFEALrrS
         KPkdfo8bGcjCIG6HLdnpI+fx//jrcvkJqwQIxlnXmA9EmmgRBfs5v037b9ZFwlE5hzsx
         TndA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578769; x=1798183569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=j6oMpMgmRLvNd7O/PcrdfMtnx7SIckItXmoVXkWB0ZNGZTgXtBxxtkmdtaMI7L0Suf
         k2v69HZaUBdd4/asN7tSE8mECdCr7VvEyFjOiCIKQxtx8q1Kmo+ION3VQJbD5k7pjIQr
         e4dj0Kk2z2wGWoGIJZIocuK/RsL2UuBE0bZ/WQJcYcLqnp7oNydu1WTa6zXsC0DVdMfB
         xhJI+73WYj7SSuF329r/TL187rBxNvb/ldt0h2xB6UBzzjFJ5nqFVdRBXhk5u0N4paYM
         uEtSoPLPrLhSDmZHO1UIGQYG85DzbzEmJ8ZSj+cqlz1EzMr373ZHVGNLuxHQ/DJNcwSd
         4W2w==
X-Forwarded-Encrypted: i=1; AL+hErFqd4vQLCOm3YAUBC3H3T9avtONPCojc4a5E35VX5ANAtRHLVlpxmAD5xNpOBdPEdGk8iCDPQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGBAIqSRy7iOGrH8uCmlZfLotr1Cv0ZgF1f7/6/S+cQZkZFykZQ
	g4bRUWQMFShvPNekMtVLLx4ayDH+PY1rGwmnNyVfwefP8ti4fuunX7uA
X-Gm-Gg: AZFdTZd1GdsXtfamag6A3OSo3E6yZTtDoObg+cHWBLAAttLH3XaWV0JXtJ+/IFulhJq
	wEUhJcHnJA0LyU89fXBcBs2k0zr7QyqFQPuY9YGYvIfeofPhWx1FhCVSOrelz1vfvr/i+gd5vng
	Iu5p4bPvL+dveMhjmaLp+hBsxfagucu5yL9YA0lfgli7F5KkfEkFy17EU4v84rsdNyEZVXu4RX1
	bbzDKWmaaP5RFjvwhF8N2qsQ3WMiEvD4YEzqINvjhzYgVx78H4MDfa5v/YA4fGfQHXvU2VWiWYs
	XGsS+C8CvrEmXAY+XWFg05neFf4wDjpjjzIKt77Knv48NHNktoAmkbmlcrfTN6BfJbf0FEdxPLP
	gNBcRH1fGrygnKYW+HIVwsevuUn5Do0xmYXX+fgq9vYSVrOCfcTZoRTHinEOYoumEu3w28+xj1G
	+l8v5gNSEwkC4movppq2X4DHrBy+vXK+dzEeY0YjGNByUoFSaADaEQlbCV4bcZpc7xJVRcn6W3d
	FecwieINa8PUiPpFs7bDuQJJFDlEpCe5tY1UjS7pcecZtspbMXjfK4KqbtAlFpjVXjf5tQYHysq
	DzK30geWKtBoISlHCIgI0zx9QvpXcHwRa7mfqgacnM9uDlz/Bexukiuit+DqLrGV7Qc7bcK3BdR
	LbKoMtbVO1SWj4Mi8dFYQIxM/cD+oJthBPmA/IQlx6TjAtBgx048eppGy
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr66250915e9.7.1797578768775;
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm340067595e9.2.2026.12.17.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: dst: release the child of an xfrm queueing bundle
Date: Fri, 18 Dec 2026 07:26:05 +0000
Message-ID: <20261218072605.64955-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

xfrm_create_dummy_bundle() holds the original route twice, as
xdst->route and as the bundle child. dst_destroy() only releases the
child when dst->xfrm is set, but a queueing bundle has no xfrm state
and is marked with DST_XFRM_QUEUE instead, so that reference is leaked
for every queueing bundle.

Use xfrm_dst_child(), which already handles both cases.

Reproduced in a VM with net.core.xfrm_larval_drop=0 and an output
policy without states, sending 20000 UDP datagrams to a multicast
address so that each lookup gets its own route. Objects left in the
rtable slab cache afterwards:

  before the patch: 20000, still there after the netns is gone
  after the patch:    101 (the packets held in the policy queue),
                        0 once the queue is purged

Fixes: b6ca8bd5a919 ("xfrm: Move child route linkage into xfrm_dst.")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 net/core/dst.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..6f0fd7f4ce2f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
 
 static void dst_destroy(struct dst_entry *dst)
 {
-	struct dst_entry *child = NULL;
+	struct dst_entry *child = xfrm_dst_child(dst);
 
 	smp_rmb();
 
-#ifdef CONFIG_XFRM
-	if (dst->xfrm) {
-		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
-
-		child = xdst->child;
-	}
-#endif
 	if (dst->ops->destroy)
 		dst->ops->destroy(dst);
 	netdev_put(dst->dev, &dst->dev_tracker);
-- 
2.55.0

