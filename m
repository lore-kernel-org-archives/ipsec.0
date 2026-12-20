Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729636;
	b=z722+UzGeR5zRNkLPSwxSUa1zEUmkQ+fod+7+8JKOptSYBOu+x1VJxxpznPRv+zkjlcI
	 w1Bikg/ml7jW7pyCWiGrC81MpUxNW4lxYXgut+EQARrYx80fr79v0kb2GMoDaeL2pwUpk
	 JjoPTEVBBzcu6H28FlkP26tdS5NFNcIwbsYmvQRvuCSEUdCgfHIecNucgnnlK2afP3T4W
	 NuOECenX4Pk+G4zh/3nkL7FtYdKYdQ3pgGFCLIE5DGIwn/3kmyBsgkbH2dJZYR/t6qCWA
	 gowgr2Q34QxwATx32JI3eOGwL+e/zV95fQcBP2RBflyblF2cK+UDwGHKe3uVgyN3cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
	b=YFe8ukPUJCLTLss+kCK+Bsb/8E/P6iF4a1cXDWEh6f5o/LOkeBN0zxHbmeKhMzbT6Xlw
	 MbJGgV5YSbQZxcV61je1F0rNzcuQTFUnJALpr3oGKXvZwDV+a0HpGJN5Pndl3qLuQiH8P
	 9K+chRTG5iyRvnanFdA2ZQ3WzQu7+SfyCrZv3hS6jjTeHZvzii2kb2CR2DcId9lRd6ZGm
	 nne3WUayzxA8YWrp4eOkCQbJsOjjgdVwgW7BJFDGf5nrdn4Gf+BhPZ48RvsaeeoiEaWgp
	 q8MNY1PgM+hwxnBYO3MZ4or1iHMn3EMj3HHVOUNl+7Y9MxGUkBLYVsVrStgrb2rRTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPpt29Wi;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48EF606A333
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPpt29Wi
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so4026328eec.1
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729635; x=1798334435; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
        b=jPpt29Wi2Uw2Gc0mruMwDtu/WxS6fx3/V8F7Q3WJHX2YGpYIw+mVWggVWEMMfeDeGm
         JsFkFmN5xBWh/f5O14U1J1PCfHeltCPt1+bdDDDtwFacLsNbSPlEJoBmik2TL0aa1ujn
         SZ7bF1sV9Jc9os/0tSd1JpyIxdDEt2TfYd+L6rcYeh2gLxszEkvsSsTBE/YEsfZ7AVzC
         zMvjj+sMEIXuPn9Rl0sd/+s8+awGyW4wnKpgt5ST+FlRbaqy4ApApBvt4d1h+ptbET/r
         Xx9r3c05gNsrjYtZCQ//JK/ehQd5ePk2TqerxyK78Ghjr4ZjyM3nrDBVwBa+c558QzML
         mVIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729635; x=1798334435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkmuGQH7afNwpnJew751Ft6SgkZgLXmqMahOSGa/udE=;
        b=FdQztTBzd5fRTlRevFel02VTeB+GrBwJahEaatWTjDudBY3PvlTlB+arpWxYImZVZ7
         2e5KUGEbyaga0WzCAM2CERQHsNrPID7dkR5emjfOWq9bZhsIBaTSZZPPZhbwjqY9ki6f
         OyJx/Kd7kqfSvqoqgmERJOzki3sglDKN26f5A2pdLwBds+qXO5SrVUo5WKwI8otCKvnl
         B4CgY5mFpUqzkosU+u9Qx8wYS8B4y87D3tH/eOi9b7LCH/2acrM+1+xuyEMrP5KLQyt3
         zX32OxxKvIDCeQ9bX/QMHYJR75yiPmnIRgy1VS8aidBVehqJ2OnYF6DWetjxZmDPbrZo
         3icg==
X-Forwarded-Encrypted: i=1; AL+hErH6OpsM7mbfrMXV5fvOvJIB2iHo4zjGqbldPzMNffmNGWEPxfwpFjRVSvZBnHx4J4hUrB9TEA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGrgiUY2xVI4veePcNDDUaNc6cQWC58gQPSh63JW4Sln3Eaxh4x
	la7n8toqrBTMX6Fez+yTYFM6QN0b1rp9GjVHOZmR4QFKFvzUMzvB5UYP
X-Gm-Gg: AZFdTZe/dBBvu800XaXfBmq2Zyj2b6gbZaHh6/0Qbft5+22Zivyenx1kfAP5M0IVoS2
	wq1T8GommD2LJlV//Zk93es7f+nj4DCSd33BHg7Kfdvdku7nCAVLoLyn5Mcrk8hoOT47GjrMbJT
	5sMRMCmSO96Mpj9OMZM4F5P0GMJ7+9yI/JlgXzYYLqwu/5rn7LYwzG2YoNVnSj+6K2TbbaZQe1a
	hQvapZ0Ok24JqBIc5GzDMlWhwlsuRQTdo4FhWPLHiBd0SlpNjQfvOwHMMsMmzqHtqMgXm9tI9RG
	8EFbXLzYhH1WewByTByaSgnzwlp7xEd91UszCnCI6B94ycnRTzwrkaCNAE9wheivGkfAETL/vuJ
	UitRhkv56R82K/zn+pUSnmuFfSPU+GJEqrXayuOumcdHqIaA2Zyh8jeF7NcUutfx4kCei7obvJy
	8BbHdm1/suNHXRJ22j4AYj1bCyOyrqPI5qkr+kn1l+ReYpEOxU0/SA34MEm33CMmnERlrWt9RAo
	GIhb/763v9B0moEvt8vbI/y2sM47tigEDJknaMQUlmS0AjHqYaKH1bbBiqlT4+RwhfQs/t8UEhb
	FGT4gH3sS/pKmalJwkDkjErk9yeSUPKUj0Rj9mi6U9jiyXtP2oyo4/xr0jgTAxtrnV/d6Wou+cT
	2SDDfCD+aP0PH
X-Received: by 2002:a05:7300:f691:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38a9a3c3a31mr4379923eec.27.1797729634747;
        Sat, 19 Dec 2026 17:20:34 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:34 -0800 (PST)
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
Subject: [PATCH net v4 3/6] ipv6: clear encapsulation metadata after SRH decapsulation
Date: Sun, 20 Dec 2026 10:20:01 +0900
Message-ID: <a5040ce291e42bf5bf9805663b678b6ec3fcc916.1797722463.git.kyuwoncho18@gmail.com>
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

The SRv6 and RPL receive paths clear skb->encapsulation after removing an
encapsulating routing header, but leave the inner protocol record behind.
Nested encapsulation can therefore leave inner_network_header before
skb->data after the second decapsulation.

The stale record can later be reused by an MPLS push and reach
ovs_fragment() as a negative network offset.  Use skb_clear_encap() so
both routing-header receive paths invalidate all encapsulation metadata
when they expose the inner packet.

Fixes: 1ababeba4a21 ("ipv6: implement dataplane support for rthdr type 4 (Segment Routing Header)")
Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/ipv6/exthdrs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index 843f78d2c6c0..ed4d45c6db1c 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -406,7 +406,7 @@ static int ipv6_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 			if (hdr->nexthdr == NEXTHDR_IPV4)
 				skb->protocol = htons(ETH_P_IP);
 			__skb_tunnel_rx(skb, skb->dev, net);
@@ -514,7 +514,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 			skb_reset_network_header(skb);
 			skb_reset_transport_header(skb);
-			skb->encapsulation = 0;
+			skb_clear_encap(skb);
 
 			__skb_tunnel_rx(skb, skb->dev, net);
 
-- 
2.43.0

