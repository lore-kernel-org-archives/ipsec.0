Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114430;
	b=4Rph7VGK4hnzIAIpBeYwIrwlbHoPVbZbbAbjTlzEg1zPjHOq9uBZmjwNe9+7QyPP8UeM
	 qLgj71gnS1Gz/ArHoGFxQcRBbuRJAEveT76T8capNFOldFfj5UUIDmxxzBqK4NanCUGUe
	 O7UEHBdZzX/RFVSe7Yy2fIgyTl5pS+RnkWtZKrpScAnHQoceMgnOZLCThKhOJFsDMKAqQ
	 oadeUWYhpedkwCPlvNQDqNQDEAFaQiYeHdiP5Pk4OS/HFF9+NYEtBeeaxYBDDlr4EaS6u
	 BqXyq/8URZnpteXji2Z9GVlB6t21yXyrzf0rs8I27MxeeoAu9ORJgLWO5o1vE3SZufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114430;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JifIyWKhJ8yTzFbR1dVOY0JZx4xbpKLuSPQjLV0JvEY=;
	b=PzDv1Ht27lpar3Yvg8+xK7RFN5vCtziIZFT8Ixla9tpt6QgGFTzRS+X7cmi0Z0Ocld4G
	 thrAOi/Li/EAHfaqg9aj4+T5ygl5xDY2GdFcW8ZoMdcaF3ihoMgFAZfv1Qfjip0uCfeoK
	 U855HGP2nVkzLqfzlpnZx7TXmsdYW7w7/HM1rLalspJ5QXWmLZPaR26gCO+tQV1bcOqCQ
	 y/D4kjiWhJiXQ2fVKLrNZSbkM0nVPxxK5ibuwvnBSE/JqA1HDQn1iarW7Rx422v0Ji6z9
	 tm5vuPbYIrUbZlnGn5dWmxyRVrDtl/9i0bsH9rNB5two3sQlsRSw7tl3+NtJdAE7bQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sVRMBOVy;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B63606A31F
	for <ipsec@lists.linux.dev>; Thu, 24 Dec 2026 12:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4B63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=sVRMBOVy
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JifIyWKhJ8yTzFbR1dVOY0JZx4xbpKLuSPQjLV0JvEY=;
	b=sVRMBOVy+6544epH7C0fC4bX4mnRShrhGHwNw1q+25vwMr8GAFnshyACcAKNAEczXn43QT792
	GlgcuZDemMkM5hJJ3Vn9KWzw7Uuw+lx7t5d30fRCZDRR82woPBT1nxyFjFLARuXs6XTis1wh4jh
	Bkdn/oCzGjUs8OXgco+QvNw=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jw75p204Jz1T4G2;
	Thu, 24 Dec 2026 20:12:14 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id B87DA40561;
	Thu, 24 Dec 2026 20:13:45 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:13:45 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>
CC: <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>, <yuehaibing@huawei.com>
Subject: [PATCH net 2/3] esp6: fix IPv6 ESP UDP encapsulation crypto offload
Date: Thu, 24 Dec 2026 20:37:56 +0800
Message-ID: <20261224123757.3782888-3-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224123757.3782888-1-yuehaibing@huawei.com>
References: <20261224123757.3782888-1-yuehaibing@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

IPv6 ESP crypto offload still lacks the UDP encapsulation handling that
IPv4 got in 447bc4b1906f.  esp6_output_udp_encap() unconditionally
updates skb_mac_header(), which does not point to the outer IPv6
next-header on the offload path; esp6_xmit() skips esp6_output_head()
for hardware-offloaded GSO packets and does not set the outer IPv6
next-header to UDP or write the ESP sequence number after the UDP
header.

Force esp6_output_head() for hardware-offloaded GSO UDP encapsulation,
set the outer IPv6 next-header to UDP and the ESP sequence number, and
skip the skb_mac_header update on the offload path.

Verified with a netdevsim IPv6 UDP encap offload SA: with the previous
fix only, tcpdump sees outer next-header ESP (50) and parses the UDP
header as ESP; with this patch, it sees UDP (17), 4500 -> 4500 and
UDP-encap ESP spi=0x9 seq=0x1.  Non-encap offload is unchanged.

Fixes: a10fb4a84a69 ("xfrm: Allow UDP encapsulation in crypto offload control path")
Signed-off-by: Yue Haibing <yuehaibing@huawei.com>
---
 net/ipv6/esp6.c         |  4 +++-
 net/ipv6/esp6_offload.c | 12 +++++++++++-
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index ced910d44b47..31374efaa540 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -351,6 +351,7 @@ static struct ip_esp_hdr *esp6_output_udp_encap(struct sk_buff *skb,
 {
 	struct udphdr *uh;
 	unsigned int len;
+	struct xfrm_offload *xo = xfrm_offload(skb);
 
 	len = skb->len + esp->tailen - skb_transport_offset(skb);
 	if (len > U16_MAX)
@@ -362,7 +363,8 @@ static struct ip_esp_hdr *esp6_output_udp_encap(struct sk_buff *skb,
 	udp_set_len_short(uh, len);
 	uh->check = 0;
 
-	*skb_mac_header(skb) = IPPROTO_UDP;
+	if (!xo || encap_type != UDP_ENCAP_ESPINUDP)
+		*skb_mac_header(skb) = IPPROTO_UDP;
 
 	return (struct ip_esp_hdr *)(uh + 1);
 }
diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index d70895aea4ce..6b0b2c492c2d 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -313,6 +313,7 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 	struct esp_info esp;
 	bool hw_offload = true;
 	__u32 seq;
+	int encap_type = 0;
 
 	esp.inplace = true;
 
@@ -343,7 +344,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 
 	esp.esph = ip_esp_hdr(skb);
 
-	if (!hw_offload || !skb_is_gso(skb)) {
+	if (x->encap)
+		encap_type = x->encap->encap_type;
+
+	if (!hw_offload || !skb_is_gso(skb) ||
+	    (hw_offload && encap_type == UDP_ENCAP_ESPINUDP)) {
 		esp.nfrags = esp6_output_head(x, skb, &esp);
 		if (esp.nfrags < 0)
 			return esp.nfrags;
@@ -370,6 +375,11 @@ static int esp6_xmit(struct xfrm_state *x, struct sk_buff *skb,  netdev_features
 
 	esp.seqno = cpu_to_be64(xo->seq.low + ((u64)xo->seq.hi << 32));
 
+	if (encap_type == UDP_ENCAP_ESPINUDP) {
+		ipv6_hdr(skb)->nexthdr = IPPROTO_UDP;
+		esph->seq_no = htonl(seq);
+	}
+
 	len = skb->len - sizeof(struct ipv6hdr);
 	if (len > IPV6_MAXPLEN)
 		len = 0;
-- 
2.43.0

