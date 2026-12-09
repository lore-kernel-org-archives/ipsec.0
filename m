Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821462;
	b=OPAchTRgXG4biRLma1TqF9+Wd8phahxWTTnvuy0gtoOMGSjub0yKLLPVR96XTBOAuaqS
	 RYBYfIb9khjWMRg9rTFU6VN/GJpAKoP2gqdae/7bi4fpRQrxForlE2AqK5RGq8AqVlLl1
	 r1kn9RgsJ6bghoTDbZl90wq5t4sz+2aBGHkS8Ci9Qd2UJwB20mcKrFi4kfaL8pqZYujQg
	 qfq6LsFDVQ03c4IzSox8PQyhb+FU9E0Tqm0lLma2HW+A2/uPZlYjmsKYUQXwaYwSYP/te
	 uH7jY7q1Y53GVzxdcb9ih3GfPOhbzUbFLqie0T3wiqBIvfo77BBylpoRZA+qxGWkjnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
	b=qWq6vv6KVAOu/4X8dubm0Vq2fVeooZ9FvgiSNB7oIN5LJHrvP7h59yE+Qt3DzjKm8hfZ
	 qaDcdCJiFv4dfChOX4/EzLsTVyOq7Tfl8udyMqznWFfIyDe3JjUnXLSchzvCpjK79kSuQ
	 Cq7guWzOWjoVaLxaK9Vpw1Xbhw8BRN0jJP6zEE7NiRkBzXZH9sjbegucXeeonXHU+Gwmm
	 aDiS6iL5R7wLTtmTWVR6mXH+kujomW/WgFxoQjw7QCqPnwRpSAHozjo3PVeGwOK1Dv4xo
	 7TqlamyTs8IfWb6pnxkZVDz4OcunbDR+w3NioQd2vO1h31d1FXdQqCB+csugbyWl7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bKZgPeBr;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E1E606A32D
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 13:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=bKZgPeBr
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f0458cc9easo10069415ad.3
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 05:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796821461; x=1797426261; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=bKZgPeBrQJIok13UZMIZMuXzbcvmvI7DZbxc2LHVIc8RDlKUx2rLHBpdkiKHbwU18H
         ZPtYnfrED1kUIlfvqgZK1qWoqjFVY3UZ5CvZqhn3CWk/gqhzqp0HCDId/lpn0Go5/Umw
         QXxocUTqtjpxepN7210ekoW0jASjjsb3Hmwtm/pb+E1iyMaXLHzpmIcuiUTVdXk9GPtu
         pbPBmhPC+k3D4u2FmTUvCK81LWPgfmjHZgslKZKPrj6JyuvJkTtTlmmIHxwlQgJaLmm8
         yjqxAJn56wzTUX2q+KdF68uh1RgmivEIYb0d2H4NqM6I4mKhRhvyGybrL8t54p8gpFCL
         wMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821461; x=1797426261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=VwPfSbMwI3stxNPDOaTMgpB3/I5fRTt6FTp6uHURp/gPinQm6S4P/bl8lrhN/2A6OV
         PzL8OfnYBufzwl3vl1OhEQYuqqN29UEcRKMd31w9PpPd6nYLj6NcN0CZDILxHoQvGMyF
         GieaoterdcQl2Nt7mKmehHgoVANMqAjxkhk5fROesYlrsC3evOiTrp47fBFxA76qfcWC
         HNdTKSsHEfBvITfPUbze9k1TdMChNShkKmzSsKu1GgIyxavWeUsVxPDpuJQYletBfSH5
         SnILqzyXE0nXLWY0MjS4lCj7CaDZfmhdeHpYENkUZJ34k6GihW1r9aZ6Bu7CZ0IlB97x
         VM0g==
X-Forwarded-Encrypted: i=1; AL+hErElmWdpFHNzA1zA0Ie0sqCvqWEaPZfuRkmJx6xmFP7plIBl/S6UTsqx42/okaJZmjpGCVCoYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHj4zZQFGJuaKeRECcUBGyN8p2mgA5njHkxc2qGpZ1L1RgOutHY
	sRB9K/er3+238xBo0Am89DzGatIuJmskLTNKu0qcdVLDpbudYwHPb9DUPAtcLc5oijJ2MhXSeDw
	Cfhg4gA5/A1US8a0Y7tl/3Vg5Rq5ce7Snm3FIHF9GJR8r4FcUOEMx
X-Gm-Gg: AZFdTZc4SsfP3oowh8y6R0jE37UJaZyqAmWXaaw61oZNBDexSTpwbQKO88q5aOOvAWs
	PSWi2+J1zd+mhXQc/3/QfIoRj5qpq8QkLdRY0KJPViDNnHdG8J7oJsvMBiKcWGxUFWhaIVwlxCX
	ELGkwD2cf93tfXJvc0jJAG1E/Sbj0nCKXs+Ua+PmCDKv6yM1i1LhqJxKIr83gwJRTTl/2FVtjfj
	XtLcvbwiX23pwJSr0mk6b9hoMyRl7h03VF7Q/bsxIN2/UQeRm1wBxTPIgGKxRbnhHkT6K+5I7J7
	oTPRXEc61MRnK33rlsqNwC9hz1SQys5ALES/2S+ze/viJOcRML3wV+CtLnPnklFzO3TJBwHdbLe
	zGJSoB+Ftg5PhWs2MaFsy5uQkx4o=
X-Received: by 2002:a17:903:32cd:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f42c574e40mr28043405ad.60.1796821461211;
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dfc3sm726245ad.3.2026.12.09.05.04.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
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
Subject: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Wed,  9 Dec 2026 05:04:20 -0800
Message-ID: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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
Found by an AI code review agent. Reproduced on ipsec/master without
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
index 76272b0a1829..398c5f76b651 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1821,11 +1821,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1838,8 +1835,6 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1851,6 +1846,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1914,11 +1910,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1945,6 +1943,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(sk, skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

