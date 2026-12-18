Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573636;
	b=wa6xzycDhjbqk1IXVzp9NoKtFj7XkP6/Xua4ID3tybFmQRCYyOBN9TtoPxxIoHUXAjsj
	 b4yEPCi0oh18A7YprFG/yjd4vZHV5g7WzVUKEV2Jucycvr1ZEhb+MuJOm9+fEwvSEE68e
	 tvKp4FtyMvBRB/trJzhmPd2ZW3N5ABBo8ioyW3AgC9J8biAk2wU6WhFnqAnK4lI45y2QB
	 x+zpdoJuVJSx+A0M5gbnKDWQWAOZrW4LQuJV6tWf5Vl6KEF/6QmnJwamRvqrPkoMcO0Cq
	 GtgwMKvO3HtdFVqTxo4k9zu4FrGHFHLINMBL3YjgwPqCE+WPbeQ7hinDMzzvqYPx0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
	b=r4Rf63zh+FvATUoLwMnR+8Wvh7DNYNe9zOnGPidtHhw3e2X11iAP3Ju1mggmYIjrcsth
	 FFJJ3HTrna3aAQ1btzNz9Tck4E7+zOvDJLh+SApZjKA//sdxbivjhK5IQRComVfZqRnTA
	 xg4Zf3VU0cJrrigasEwPcFGWi4GAZdTB1VaSqJ5gQ41xSLSan30k9aWa3w49Q3NPmBubD
	 +2V5DkWDiL7kZmYwR8PFhXNI3Z7/hPG05EiTOaQXQ9gdiZK6SnYA7nBZ62Gyq2mqm29he
	 od7MyoICI/WrKTwxhlo0gH71O2DY7AD771q+EhCP2IVK13NY7lECQZ6hjVFwYYlTaUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=nk8kv4LB;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0689D606A32C
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 06:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0689D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=nk8kv4LB
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-3869f03af6aso381990eec.1
        for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 22:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573635; x=1798178435; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=nk8kv4LBVfj8w7lhG9NbiTmq6THwvfUzbQxAGJEsPtEYGYFZ4fbELnDJabDnnAM79l
         NOhN9ioMP0/dPotFAeEacICJgWB5H6S+40f94jKruMXzNypI2qyPTZg2IJoevwDBpVPJ
         tB+nNmEZNhrCSBeZ47rii1LCHg+8dhz4oMi+D+sw0OPLR8qeo6swk1wdvLtIfUHFqmi7
         RutyhX+iO0gwd47IiUS9R/29xBj5WGMVqBd/xJXIkL15E4VUbr9Nfal68EiOqqD3tFdi
         OJNH1wv1/9U0w4DEE6Xq1fJ7JnMw/MEFsGswOIK4wUBo9wC3M9UZbmgsq78GFjxmyI0N
         XQrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573635; x=1798178435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=WABz5zk6pXXwpgCCDFEK+dwuUJ4g0htF4Sh+HpSpmsAAEolzuUhar3+k1z/XKJU3nL
         ezYpx0EhApjOA/gArTDjn9omAryKD+/JiAE3z9kJdpD44speIA4H6bjv/QcssXZ9H2pi
         tVoNrTr2SsrLLHdFbi1wOD7WvioE7+vX5yRZiKORvhxkgkzTScfb6WNqsN7NRj3jpkWD
         D1K4lXGKVJWI5OPZSLQ0rOkh9cWYWl9YsonHisgqeh1cuHsq4INMSrZX0RoYr8qebhNM
         UkXioyqQTVO61OQtdrUdtSnjHex1XkNlkCRvk5KCsjta+ZgyM+lPnOv+ezsqSQDxDqA0
         ck3w==
X-Forwarded-Encrypted: i=1; AL+hErHHQmK52VdC8Df6pRrAxD/JWFjgZcQThefJwpY7KodiQHhqYS1YARkLHHBsHRddUAV9317ZUA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGx7X1zWDESsIq/U17Ln3fILy2cO6otvcI4C/3rvoqTivP4qKCt
	x6S7GxSt++XOSP3mqD+yH6wu34SWAGpaIqe6Xa00BnQbOe+rBQkmc8iheOJDWkJR+G5lZFU/mnm
	6EwPNbrBNWMsh8snKVyIQcgxD7KQAf2NV/UlvG1QqaTBIjJ1pzm+F
X-Gm-Gg: AZFdTZezGE02B+5mvGbBhibltS6KhSTs9lyVAguzbsbSdSeCtSI1+J8XhKMS4jDkXKB
	nir34HNdOHOPGnhIC6fO4mCGrfTTYcBb13/pxplIttpnVQAIcfNLnILtxHkny9Hbn6S1mD7Ey0u
	CPAhIsCmoad2RknehFZwQ43Zxc5XZtcwXhv1qut8HfFSK6fwxwH+RgUNivbHbT9sMfvxLmfwOwZ
	U/vKF64+LqTSdW21Mrgjscof6tpCdq3uceOlUuQQAeBDmI3Bs1GQka7HJ4bd5UZmQEBReSyZdDC
	u5Bt6+Zps8ZB9X5hLysdNZHX/2yk2cPoJYURJS4M5Z2mkCtBL4EP1FcT2M4/mzLjTdDHCZXXq8l
	5yWUPChYFaeLMwzOzy8YIykjA/noLY5LUXRLg/Q==
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr8452531eec.8.1797573634812;
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5f0asm1016750eec.6.2026.12.17.22.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec v2] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:00:33 -0800
Message-ID: <730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

iptfs_output_collect() drops segments that do not fit a dont-frag SA
while holding x->lock, and the error it reports can be an ICMP error
routed back into an IP-TFS SA. When that is the same SA, the CPU spins
on the lock it holds:

  watchdog: BUG: soft lockup - CPU#0 stuck for 45s! [swapper/0:0]
   iptfs_output_collect+0x275/0x5b0
   __icmp_send+0x59d/0xa90
   iptfs_output_collect+0x424/0x5b0

When a hub forwards between two spokes in both directions, two CPUs
each wait for the other's lock.

Keep the size check where it is, but move the too-big segments to a
local list and report them once x->lock is released.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
v2: rebased onto ipsec master, where "xfrm: iptfs: report the too big
error to the frame's own socket" dropped the sk argument of
iptfs_is_too_big(); the report helper loses it as well. No other
change.
v1: https://lore.kernel.org/netdev/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Found by an AI code review agent. Reproduced on ipsec master without
kernel changes or fault injection. Tested with a kselftest, available
to the maintainers on request: without this patch it locks up the
machine; with it the test passes. Under KCSAN no race was reported
near the change, and a bounded model check (CBMC) of the function
finds no lock nesting and, for every segment, the same outcome as
before.
The patch was written with an AI coding assistant and reviewed by the
submitter.

 net/xfrm/xfrm_iptfs.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013ebd..36bdd62854ae 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1836,11 +1836,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1853,8 +1850,6 @@ static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1866,6 +1861,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1929,11 +1925,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1960,6 +1958,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.53.0

