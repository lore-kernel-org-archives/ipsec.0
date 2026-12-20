Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729656;
	b=JD0WDd/+xvdjTDcoQnqghkSz9m1ev2MRNx541LmVbBf6PWc5ufPqVqDyRhbZnaxM090c
	 IiLmbg7N1X201UGkAKMLG3tyfw0MxFkaXlEbxXRVTXg0+NhPxcEtIXkvDbx0ZIKWwduzz
	 rArDLVR46yh1VtcBjHthwSsD+LYhaLMbPCRtLJCpwen66Q9PqI8/aCF0zFpDo7xc3rJny
	 EOfz3byEU4qUd3IJryhRln5enu7VoGkxNiDExmi3MTumM6LKsd74pSSdi+q4iVqe36RiC
	 8rZ4n8Sl9eDtEfnfcQMrMvsqe7z+AqiqeMpBAbgoAYEVMXdcmivnUsmN6cW+ZBZYVUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
	b=aDgUKAk3KHkWi/yh3O+lAXsiqfRnwUvk6HMdo75d4LDzradt6BsvbI6lKkWaOJMeVGb6
	 pMwCv+YT829LeXjGHvb7NXkHurU9E5uRJin++U3zBlowZn2C/WGI4sIKOTMXAMf9AKlEp
	 CcQzWz4INNh/iy8wYR1qZjmlhPjyNUX7SeqGFnHGAQlbu9wVwuQSn3x618+dpkoS9tAyV
	 Z9k7HHj2fqJlu8eywfVPz0qF02bFCSbYrdC0V82r5ZPh5CyW6iror0k336QAMigXg4rfR
	 5/patcfTOKk5rnfK9NQLWVEwgNQ3D6oCLrEL1T5PVfjs2V0W6Pz3yIfO9sl1y+ftC4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jpvql0D8;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA3A606A32F
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA3A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jpvql0D8
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso5543920eec.0
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729656; x=1798334456; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=Jpvql0D8/in7/nOUGY0IjLUJFCTuSb1dHEWLqTTXJRBChhO7pgMHz9yoVf4HpHOcK6
         EjD8tCajM/aNMdAq1sNE1IILUWXzgZmVfgkNylZ4gb0jImHHJGsCykTo27wV/VHtw5Vs
         3eXHMPMW8/ELLsRTsjn7kg3gYItGqq4A8qG87i9qFj+sszunuGdnyB/9DUwnemWSsJ6k
         GNX4v/v6cDV5jPOLbnlyhyczHazcrs5/PZEMQ6OavFna0m12QPQuyMlwInmyoLRgeLrH
         +JTO9swrE8DQUSvkUzXMUqbsVSceBaxYikuzwJ0xg/y/tntXzdMobFErlP+PgdBHESZ8
         eO/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729656; x=1798334456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mE9g4M26Isa5YutaxSQkEODAzqTaSbX8uBw8Lt4R9us=;
        b=1PbDgm8QBLHa95IYcqHoMTPAeejEy3dhDE/StEYQSvzyPiIY9gfPf4jxbnHoNEmtap
         R8BZsPlkbX2xbqBwjhe/HKQYEbiUhNRp2j9YNlp42zs7keIY8fYXqe/EIQejhOnDkdZf
         Dhm5h/M0T4IKPXfu4g9N0PeXxNFREmyoxi4/pomN0ImeWlxCZEoz5euVKz0FC0J+xRUD
         RE2RmsQYPSstxSd8JOKP7JHsNXqsAYmzH0w3hC4i5Kf1HefvW9yqzWFVnPAQ5n33MMIM
         9dVKPvB4eCrWKmusnyAMUzat1q/P2WP4Zr7gBAroEp95P37+ZH6PjbXClyP5XpUdX0Qr
         rY5w==
X-Forwarded-Encrypted: i=1; AL+hErFTozuHEM4+x6PxS5YxweCwK5n8AG19wK0+MgQ4ejFHuxuCWID1sgkGbGyTvLLc3B1fTZkPxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWhSejGOVugvfPxRHReIOxdPZYMqh7W3bvJVp9igUplECl7BCD
	ESCU/r4+fir22NobzqYOdM7F7Mtcjao4lYKZnpggnBdXHNz9LG1/slqg
X-Gm-Gg: AZFdTZcjLEDSi0Bv6b0o0LHOmermubO8Yqu+322fLrBmvdNTRYRcpJR8hgwu8I3Vo//
	Rfl/0SfaeqNO78uiEkKCsI+q8E4987bGQaG46mQbgfe5wcgXOisMq6WB7WFaHF6PCNnLCU7qpLj
	JGFK0//011no458gUfEPLFyQofGeMM2e6pEwzEaYAThzzEtsEUFQcphuEee6u3j6b6M45hNrh7H
	WlfDNkn4E7Gw5d/QjpnIhMREU2ksXjrGadfVv3l1gIWRC8WWodqen3VUX9edDvFzXCSWOkqZ4s1
	pq3BcaVQ/u3gxlA4GAcRRTqLghrSpUPM2TowI5fLQcWjsSiJPoKPiq+6420JHSUDDbCM8cA8MII
	gpjjcRcw9cVPl3+mNmXjOLKMwmlVsFTs5214Ufu9i/r8cIvg9b+oY0MaF/UiyVYhEEweCMCBW+T
	U704byCWbMyg64sMWhwiGr8yb7YcBCZKGZKfJv/7OOD7YIk++E2j7axM1xfM9U+BrWU8RpK2+YS
	G054KUAbaAJZHMD3CSl00oXks97xL5zcTUqDxcX0Z5bCPvPstwdAnSNXLyKHu2r7nsqWtipl0bu
	XImPXuZAHff+ojwvB0IY1hEcXcZN0MGD3HLBJQEIBKegZt5q83BwSI5rfNuykS6ua6ijCa77Lb6
	jt5IwF1DSYiZk
X-Received: by 2002:a05:7300:7488:b0:386:b351:d5eb with SMTP id 5a478bee46e88-38a9a38e586mr4970442eec.7.1797729655685;
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:55 -0800 (PST)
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
Subject: [PATCH net v4 6/6] xfrm: clear encapsulation metadata after tunnel mode decapsulation
Date: Sun, 20 Dec 2026 10:20:04 +0900
Message-ID: <13178b0db26fe5b8c0dada9baadbfe320f0c0c00.1797722463.git.kyuwoncho18@gmail.com>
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

xfrm_input() removes the outer header of a tunnel mode state and
re-injects the inner packet through gro_cells, but leaves the
encapsulation state of the skb alone.  A nested IPIP packet received
through the IPIP states that IPcomp tunnel mode creates (via
xfrm_tunnel_rcv()) keeps the inner protocol and the inner header record
of the sender's tunnel transmit.  After the second layer is removed,
inner_network_header precedes skb->data.  An MPLS push then keeps the
stale offset because inner_protocol is set, and OVS fragmentation uses
it as a negative length.  ESP and IPv6 tunnel mode states leave the
same state behind.

Clear it with skb_clear_encap() before the decapsulated packet is
re-injected.  Every mode that removes an outer header (tunnel, BEET and
IP-TFS) ends there.

Fixes: 48d2ab609b6b ("net: mpls: Fixups for GSO")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179752402947.3147.14305599023090182482@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/xfrm/xfrm_input.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d51392a..1e7c3a52ac8a 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -747,6 +747,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			sp->olen = 0;
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
+		skb_clear_encap(skb);
 		if (async)
 			dev_put(dev);
 		gro_cells_receive(&gro_cells, skb);
-- 
2.43.0

