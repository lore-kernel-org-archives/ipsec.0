Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361128;
	b=4/VLWUMhrW8VRbgtw53ya2tVYra7vY0N3Ia/wNG+j41SXwUM6LNODcT7IIDHhwDHIztY
	 Svq4bdf30Vu9zq2BgGHBN/gGI/lVQNxhR8VJljknmAjbxCjOBIk8DeORE9ubDPkKykZey
	 szpDe/h7gIxvZyE/6AjMNNouNmyfqaSevWQJikaOvJmUktxO/0DM9nbvsve6VPh1czkNM
	 Otbl4IebMv2NI2GIQipVqSly1LbtXfRg6B70a4cSUdJP8yywbjwMcfBnadyR0CCsq1vHV
	 86HMFziHegSP7G6sUBg+kYcVMUGHbIbAau4siGEub9V9mak7GXI4tU3rKsTsY6I1jxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361128;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rf9ECdqzt/QzRNLO7Fq58UxrDRfXHWPobN3Tp63K10A=;
	b=mwba2qMteuISsDOQG8PuRsSPEBWP4uag9U+fIPRCf18e19c5QHN7GJVLQuyeDLjvSYCA
	 JMfFtUKE4/5yYipDeCTbWfTvF9rc9YTYvTlpB04SHnpLSZkCqXvYrcrrD+RlcRrqgI2P0
	 r8PE2YxI0qNM7QDYc/VOFxq5x9Iepdiw+3gWM86UbsevDKQTKQzbpTFYh4tc6wP+n2uMn
	 Q5xeS+xHlVbwIdTkWxI8amaG2S2Ov1tJDynygpxQPExZxpsXaYt9kfFv8wJQQ7VRGcGu9
	 SC+qfi9ZCoGnNHFZiD38pCi+i/rg1AdoqghQkZw0ctG+9PmVlOKwUBBu2btKpKOcC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yWPGVvg3;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=LPj2ooJS;
	arc=none smtp.remote-ip=125.209.209.79
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFD7606A32F
	for <ipsec@lists.linux.dev>; Fri,  4 Dec 2026 05:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEFD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=yWPGVvg3;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=LPj2ooJS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796361126;
	bh=n+nMiRAKCLCe/lBKX926DLIIWOrjg7iBrgAVdI1wNUI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=yWPGVvg3A6/F5m6FAChDWP0d5AdhNb8cvxX+Su8ytpwTwWamioJNAmkHvYJbtTO27
	 nKRdYwfW7o9f66+0hFjWrugvPZyiWI32cVc7HMjYta8u6OyAv2heLfxJ+il93Vi1/8
	 U2+At2pseq5ROvJ5N0E7rl3hs/oilGjyOsYmuECUyLR3OkMDEgkfHrhRUD5Ljl37B3
	 BdekixStyOUePf/jPNxj7ecuxrGEBz1UyXsk53/WuEyGgmp5kOazQBEZHC1gHbg0ao
	 1eNgSP2VzPd+INJw8gxTudq98h6flZOJj1Fw/6nGAtx7gDdUmuV/TP9H62gP2rxATA
	 UTQvg4IQ9i6kA==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id sRxGUBhPSZubMjMS7wBN4A
  for <ipsec@lists.linux.dev>;
  Fri, 04 Dec 2026 05:12:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796361126; bh=n+nMiRAKCLCe/lBKX926DLIIWOrjg7iBrgAVdI1wNUI=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=LPj2ooJS4p4i+2LE135VT0Jv3EWISY3Ij8bdRyFp8pQ/b/mVF+sdLdR2oRTcx/qai
	 nUik7FI8Jw4jV/NWGtCfM5P4voBcve+1Tmq9dusPTGWZj/qqwDTMDH4pMh37ubm5XB
	 tdIvsHz4P3J8y8XnI+NGD9VXkN+VasFU5p0vvlaG/wr27gOuvyGMMyUFzKE4bdyR+Z
	 sT4+4hgjf06xo8G19+4+850bl0TpdOwoNe8quf3XYO2vVsa2JOJOvlbLNUc7JuJliB
	 u/JfEEcDcAV6Z/Lwosv+BpZgU6qTsjGePPX6DHvcCrAZYTfNIyC1X6BvJW/Uy9IcJT
	 DQVk0yAFWpHDg==
X-Session-ID: kMVYfMoBQxuuPrBFQ902-g
X-Works-Send-Opt: wqYXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAuwjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: YdnZKqMlFqJZ+Hm9Kob/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id kMVYfMoBQxuuPrBFQ902-g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:12:05 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: initialize unset MAC headers on inner skbs
Date: Fri,  4 Dec 2026 14:12:04 +0900
Message-ID: <179633878834.538813.3134233076431912228@skku.edu>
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

iptfs_alloc_skb() leaves the MAC header unset.  When reassembly completes,
iptfs_complete_inner_skb() sends the inner skb through gro_cells_receive()
without initializing it.  An AF_PACKET listener then derives a large push
length from the unset header and trips skb_under_panic():

  kernel BUG at net/core/skbuff.c:215!
  RIP: 0010:skb_panic (net/core/skbuff.c:215)
  Call Trace:
   <IRQ>
   skb_push.cold (net/core/skbuff.c:225 net/core/skbuff.c:2680)
   packet_rcv (net/packet/af_packet.c:2195)
   __netif_receive_skb_core.constprop.0
     (net/core/dev.c:2581 net/core/dev.c:6397)
   gro_cell_poll (net/core/gro_cells.c:79)

Reset the MAC header to the start of the inner packet when it is unset.
Preserve a valid L2 header when the receive path rebuilt one from the outer
skb.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
This issue was found by an LLM-guided test generator used in our research prototype.
A reproducer is available on request.

 net/xfrm/xfrm_iptfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..22f83e25a86e 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -665,6 +665,8 @@ static u32 __iptfs_iplen(u8 *data)
  */
 static void iptfs_complete_inner_skb(struct xfrm_state *x, struct sk_buff *skb)
 {
+	if (!skb_mac_header_was_set(skb))
+		skb_reset_mac_header(skb);
 	skb_reset_network_header(skb);
 
 	/* The packet is going back through gro_cells_receive no need to
-- 
2.43.0

