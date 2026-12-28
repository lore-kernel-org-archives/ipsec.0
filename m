Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467890;
	b=x/Z70ziHIzIWaD40WEl8ZgJlTXRfqDKr20gFvjBGjICLHIk3dVuQD+qB3vxVnlytFgqc
	 Lx0Po0LQC7PZIeBR7zZhaa3rimqjXDTWHlFqev4ceLqaLdm1aC9bzMidGsNAZUkQJXWOx
	 ER5yGDj0LKWNvcbPGN7Beg4uo00Lsu7jfpgP9Lny6f6R0TOEvG+O3X4vAmlBBxBwa9DvQ
	 6RvgP+rNzzf0od//big/+lPhRS/yL7gs3H3ENDa5PpqWto6vRwGsyQTm45rkEIVCWgGGe
	 D25BBe8GO8ch7yC0SqYyva8XlHuVwjoLOXyj4JJmKHb56LA5//18ZzOKtdWmz6oL7vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
	b=G+bm1eajq5GzKgILkNS0zbJ4JngG23eHyaaUwbPO3/fo742T9JBuQOwoX1UfXQ9ODZ40
	 lnfWC1z74eMtheRjxIG9lDHaCd5fiWHA0P/j9WdDxeN8QZR1Xp9M703g88LwlFCLYzGT6
	 4yJBoNv7GW7yf2sIKqBwMvN9kAV1o1YwvFbEBMjadmAru4ZZZ2x8quYqQuM3TFUOZzvB+
	 xrz0LTBVT0vYRaTuy2K4s26jsNwkophfnW+ABSCp+DP1KM+aSxuj2S+ofZgyBrZYnVjTh
	 I97/hO9DXNxzMz1gxHvUK8jnvIl2S1hGiLjqp6tcEUZx6v/8IoKsL9egsSHMqCQdDtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="YQ/kII74";
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE15606A6A9
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 14:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CE15606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YQ/kII74
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566eb60272so832098566b.1
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 06:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467889; x=1799072689; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=YQ/kII74dOpSnIZFFEiRyNlSVY6n5szniF7UIlxbO0bNdpGJK8P0Y9+p49V1+BVk8/
         ZEqovggpmU+o+ZyAndns0G061qddBIORwCZ9vSM+wSSMv7iGtT3e/8RSAsW3+SmL6C2w
         x/PI54POVWtzCGTvAiq0qZVDvkEr7isES9UC9kKoZLfoyA+xdCV3tanV0BXv0pmq8jws
         Y4gX3X78IQE4Cn8NSrs5J6tLpWDXHq1qeUxZyFXEB7pfZ7IG6HyldIny6ojIWe313Qro
         RQHGWsEnbquKJN1Gp1hrJY2DGA0aYh2vWSvl9rim9N1N9EHrsyo2Gd8GUtNQQF9xqpQK
         0DsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467889; x=1799072689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vb2LdpHAqBO57dchDavYDE5wZtVj4PQi0bSCsSypgus=;
        b=bqD/ygDjprT74riz1v7BJRIege2Bd5fyUItq1LmD5Gf2uz3q+8Fv9mSdnvo7jdOb3g
         xqI+oi/2jWRMiI+ldHfXLdIr98XD/0H3G++PuepjgJ88WZTX4mj3Kg+zhkGNHfaENZCN
         yxPOm7KlEHekR+jmE3QFqgogPzNFQclo23sjmeHFXhsVEB5VA9TmRcSScPtzpXR2PamJ
         MTBwWYw61KT3qmMYzzXIW0u41AsRcs6O2bAZL26FD1LOgAUbH9U8TijZxZplonf6ustL
         Ll/0oiuB8CsWijrCggpXb0qYcSPIWFMnqilK2j0Q84ser9isZV5G7lT6VrgGFUwT9jmA
         VCyQ==
X-Forwarded-Encrypted: i=1; AL+hErEX9oWTFoaw5lgvaa+z/IPX5eion5HDRN10NGsT827zdb6nGjhQqIkPLA9DlulKuYqEObAcxA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQhJjBbVeLskBSkFLv4VifrDlAL+XoWZcBtwgtD2CK2I6bUmRm
	539Zs6qI7XCOUgv3c7aolsX9/eh8Cip2o04Ra0qSlDJrQBjPr2ma206K/eD3JumZ8g==
X-Gm-Gg: AZFdTZc8/YNp7XDH3c09uQcKnRSE8GXh7CI02xHy5IyiuxkoDMN1cTUe9FA2Eni+IxV
	NQXU39ZM9AAJrRVItJ5KonoY+NPqFsphmTShGOh5+oSU2Oy/QmN1o0qPjvJujpTA1ZvTlKZuguw
	uT4aOIw9cFvGpTQlKo8b81rMSKJEo7WpcsNOJW7LxpOxaN7teHIg4XvC1BdPpH7KeHt1/7T10fs
	HNUP4c2hhbkiOygjLhZuT7FASr4+QrKUPXyro1B3s0nU5tj7CA2Ql5/+okp5pIc/OYWxwepaw5v
	yTaCOm7SgFTReCdw4CW7d5wzhjHkeck9pqau9sWtSTZa8kOJb7TNyqpnmzcqZymenZhwKBxW2j2
	s1sSsokgiZiI001aSX4ZPJ598AEJiryPq4o34DE5ynI5q7JWxJmcOtie4JMv4VpwjqVkeYQdN9T
	97SQUxTiICWhUhA7/RDa9miKj09QJ5TrZLzn3wMOamNnvhzGx6vSTpKlQe+IocnLbVckokML1dM
	I4gpYJyfWifSDzJAQhQmGWiAHpK0A0f4DIHVRy+OWxutCizSqcEv8B64pysy1BdS3azNWlCwbtX
	dKK57j8n6wInDjg3s+pMerqkZhq6g0dmM9PFoK3i/vw3v63fN2KZtaqjxuVavfCi4xwKc09AZ3i
	ue2AAq79JUBCWsVWtmcuD0o7Kal472DwJ7q2mfHsigfMmX2p0bJOdqbv589rAXWCARWHxwazLM2
	vIYFbh8xS75KJ7Kk7s57yCOKirNUB5yFVP6+llHDph+gea9UU5BLVPfJGcVi9F+5KE/e6S0RK+V
	RpiU3TVSbo7nitF2CsfEMuPbt2EfNfn50PCCe4jgFUuy5ymMmVNkoJVqz4RLGC2Cn40NDXBf9Cm
	XLhiwf9L5A6aJphroBNqhvgo6PoLHHOngQ8b2AWgxzdqu0Zfo0nfpU+J6vX7gnE=
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1354853866b.32.1798467888669;
        Mon, 28 Dec 2026 06:24:48 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm5725027a12.18.2026.12.28.06.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:24:47 -0800 (PST)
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
Subject: [PATCH ipsec-next v4 2/3] xfrm: do not take a decapsulated packet for an encapsulated one
Date: Mon, 28 Dec 2026 15:24:40 +0100
Message-ID: <fd6a8d88ffa3fd810e4d8df31b6edb3ea8930e54.1798466595.git.julius@bairaktaris.de>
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

A tunnel that decapsulates a packet clears skb->encapsulation and leaves
skb->inner_protocol set. When a GSO packet is then forwarded into a
tunnel mode SA with ESP offload, xfrm_output() takes it for a packet that
is still encapsulated and segments it before ESP. Each segment then goes
through the transform and the stack on its own.

Clear inner_protocol of a packet that is not encapsulated.

The bug was found by an AI code review agent and confirmed in QEMU on an
unmodified kernel with the VXLAN cases of the selftest that this series
extends, with which the fix was tested as well.

Fixes: a204aef9fd77 ("xfrm: call xfrm_output_gso when inner_protocol is set in xfrm_output")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4: new in this series, before part of
https://lore.kernel.org/netdev/20261218102241.3268842-3-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 3a0e8ab44b388..2a5c3a853c8a8 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -812,6 +812,9 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		sp->xvec[sp->len++] = x;
 		xfrm_state_hold(x);
 
+		/* A removed tunnel leaves inner_protocol set. */
+		if (!skb->encapsulation)
+			skb->inner_protocol = 0;
 		xfrm_get_inner_ipproto(skb, x);
 		skb->encapsulation = 1;
 
-- 
2.53.0

