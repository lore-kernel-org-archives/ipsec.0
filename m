Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477247;
	b=HkGqwT0VZ6qhzYjM38IiqhWrP4YgukcpdiH71IA3B1q2NYSkxN18vMNbSzmbUmdqvH/5
	 KLeDCu1Kreed4rtJqASys8k9nLu4iHNghI/nhoFhXLEe9eRiBkKDWRVJZkHKHCBcyKO3M
	 4dXtSYAakzAK4/cqksNZptegEv+dgkwpp0mywxOJEjREcudTRNM2zEZhhbkCZz0k9+aro
	 HmYJ3Ij6nlfJUIbIu0UAfN5xmfu1ULVRXcuAH32uslKS4GK0G8Y+b9FraAhYR39jU4YvD
	 7UcKYo/k6KQd9PNk9Doh7OOBPmDu6bzOfrFL0IbODSf2481hjwf3TjLlB/kCWdVzIPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 From:X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
	b=fbOR7G4WF6SlmcJ+VGygkip6Gi+pIkcbGvyCy7JruznE0ixUyN13Nw//Xic4Lru3s2dP
	 U1k3mkHD4XSyOag20IeW6rsrSFLf5H+XgiVq5cjzrcuPSCQa9uOqLQ8QM8hBFEuaCC0+m
	 s1tQrlbG76xJtW1Hx+P+NEqMXxar5WAtorpXFosbYTsDwav3Yzh1qGw2PqXBcVLzKtQfc
	 H5ZlQe3qy3H4unFs5WQkFXOL746W5e1UVZNd6sjt2hrUgpK0+JAof/RCfHbEQQ9mW1pNQ
	 /b5sguJp//XGtAlescXImMV+eW/bn5AHdyZfr4HAras7+VxhTaPmchmtVBtgvKX48bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrVxrzVp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79BF606A682
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79BF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrVxrzVp
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-926556efd5eso63531066d6.2
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 09:00:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477246; cv=none;
        d=google.com; s=arc-20260327;
        b=ADIYmQskk1eC69LiOS+isvUKDgZbjwfEHvykdTVSVNvjd9Pv3twfxfRX6jhL+e+scg
         nUFo5cfxfGpGiHvRGJhew+PQLnKTb6NjLprobI9oPAJazyF2bhPdbGVIXlMaNXkTguK9
         hraycRXl7ONl8Kf+oKQOblIsMdfUpEiwRi0XFTy+zy2ToafVOtNn6t58fDEdGT5RMJdT
         bO88Om98XdkQYJPL88BJooAdTfX1P9PyUzwNlgd9WoK8e4C4QK3inmgC+6/shr8ujImI
         o1uhuk3OepxyXbp2TOv+iMhYCLfC4edvhdNUKkGw3KlooskAKvzi7PVEyqY5E7RiSEGh
         J2XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        fh=9asMmbFKTntDBKy3dO6lDlevRKdzkLIHYWOs1GKtI2w=;
        b=mpk1/1BBcFR2z2VsOJKzlwc0VROIorEDv9G/kz+TwHDBM9Ac6WdejKZ+uz4YdeqYz7
         Hrzg+7s+e7ohKKTLgGY1KP46hCJmY08fr8mPJBY/CGlua0MvpxaZXkTLId2J2nB9Dk+X
         3NtJPCiyelZd96tfqhRFGI+SThMtmejrJiv5wZkClaqhKl83byMCgHSqZhLkjdRijdy7
         dGKbQg+EjTCrNyB5xwD2aHFN6kVWUs/0iclAmRZoYwHufcXQCf7870mLxnvrJiA2mSpN
         Qtr7YW7EEVmGqFylABsCaRtiyNbccFF5qD6idDvA0JaCWl8lX0RyZDTVjKH4Sh90kAVM
         qh9w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477246; x=1799082046; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=TrVxrzVpvx65Zli5GUGuYg1JLT/FRDCufWiYuHD7ByF1+zF0VdNXB//fIAc1gOhFgy
         0nWKOwC69V/WVoo7JFMoDd3F9mLOW+a9zE3jLTNprq+3t7np1LX3xJrMr2X7w/LSoddb
         Y98IJEsvP/iY+HpCcu49pnSEtrzJCs6J0AmQcVxVw0l8pV7s3ArqQYYjg4s0LM6eNf5w
         wQN/A+pCOIyI7JQT+VukwKzua9FLO6tmJmfpe2BPxYhGjZPHmZoKLSMlF06fQb+3MuNm
         Wb+hDWPQcPzchPykFsjwTouQC40IirC4zSI1gzRfYyO66jePIouHlev0bD4e/2bRa62W
         9x7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477246; x=1799082046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=Uns1qVlwvrLysPNrwbSYYsg/GPhcQfGNlovLSwaGxnA/VRxcKDV/KOu3rSbg3QeX0h
         x2x8tGmX6fy1DV45sDJ5sVAmI6QYWz7JNCfEXvl9/ntsSiyk1p8TztL+f3cW7f7jO3tV
         vYvDzDUmZ6R3LUj2GoC5YAsy5fzIcgL2x+JWGmzSVIMjAbTQTjlqu48S1/cYKNE9Fr0r
         /vMLy0VWfa8/3gFkhorU0Pses3BEQ+IBlf6Av7mCwM4FpbIpdE7Y3vu0h1mbOxQQE1j+
         hIJ6BhkYYOiDbsjtdxfnJ+axfewaxZJRKJa7qTg5Ar8SpapaZ7kph6xIfIVuRxUEOD5t
         Rl/w==
X-Forwarded-Encrypted: i=1; AL+hErHQubSTQcfny2beIuG2wIn/a1sEwwzvoQ7oIvOMHr94cMLyvirqmuSRC6aRH5lpAKu3ocKgAg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFt2Kv9GXfPI257oZ3ou4A7UqwSst+NYVtoBh5+8J+6YojKNeiv
	yi8Nof4754adG/mQ2CkGmRD1jNvHITwkwTD4hcq4mTPKv6Aff8++jvvGpj8ywOqvRUQeTDkXaGw
	Y1SW8r7RNo54nW7WX2cb1u+Dupk3IPLM=
X-Gm-Gg: AZFdTZdzNvfLCDtGG5IZjOTO0aFu3V4TLPlyeMCtFn5lRdIo1BaumIY9NmlXYim69b0
	zgmgDJ+LdBK8Pyt5dF7B5KccLQUpn8La2wdYFGbBsFie8KFLByhbuqSEcucJ1DaL29/8IarRrKu
	brW0b3APkWYRmHDCRQxL8OnbVIwNyaOGmFp9qxpozD/KwqfDDiIYftu1MxAoMNWLBl9CdvKax4S
	RPQbEmlG8QzQIErtwthuEqfmvlO3k9p9mYyHA15KDGIfdUbb8oSV5JLynQjwTMYV/ws7FUkbf4o
	nFXdWeJF/ovBYr0fowMkJgiwKT34hmIFcYwsHLregf707TOzdA7Se23pdgOn7O0ObNqDvs+evdg
	uioSY3Pku+gBhz/epzWN3eua7B901tk/dcP6v0/6duCwhRyYqOfef4Mn8vgo4tbTLTBKq92Krot
	/Nw28=
X-Received: by 2002:a05:6214:62d:b0:924:8f56:4f60 with SMTP id
 6a1803df08f44-9249fe6efc1mr368283036d6.45.1798477245457; Mon, 28 Dec 2026
 09:00:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:00:41 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:56 -0500
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:48 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:40 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:57 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:52:13 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UprDPxbKOkclZL6xwPNxQW7bQ-XLxHaKvqfhCpFyvnX7vJexvbd_L9IGbfkfSHG-raT574ZM-NBfzRF8DWye9Gu9dMpDwZhpf8JFvy3pBgF4Dn8LkOIfV29_CcDejned4BEcRp3S5Wya6AHH3Tw9WWVmZiwRLo0zwukZ2wH3yfy1hojI6CTfbHgrpCkFI2EUR1TW3YpU3MqcvKXx2s-RJtpBPRmSIvJUY44Hx7ziZYJjHopXNB_B8AssdCSizdNpg
Date: Mon, 28 Dec 2026 12:00:41 -0500
X-Gm-Features: Aa3M54pEUENa6vtYpKH8RW2vZnJfXy17V4hng-m_-NBTd-injeXaqelxuK0k7BQ
Message-ID: <nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com>
Subject: [PATCH 6.12.y] inet: frags: prevent acceptance of partially
 authenticated reassembly
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	Jeremy.Jean@oss.cyber.gouv.fr, edumazet@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>

[ Upstream commit 6fb4e32f2ce3234ae0c416872e911706a3484430 ]

A reassembled skb retains the secpath from its first fragment, which
makes it possible for the final policy check to accept bytes that were
not covered by the transform recorded on the skb. This can affect IPsec
tunnel traffic, including AH and ESP, and allow a packet to be accepted
even though only part of its payload was authenticated.

Reject a fragment when its secpath differs from the fragments already
in the queue, and keep overlap statistics limited to actual overlaps.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
[ jiawen: Adapt the inet fragment API and IPv6 statistics for 6.12. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.12.123 QEMU queue probe accepted mixed secpaths
before the fix and rejected them after it. No end-to-end IPsec policy
bypass was tested.

 include/net/inet_frag.h  |  1 +
 include/net/xfrm.h       | 17 +++++++++++++++++
 net/ipv4/inet_fragment.c |  5 +++++
 net/ipv4/ip_fragment.c   |  3 ++-
 net/ipv6/reassembly.c    |  5 +++--
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index 6aea2d1ac376..c1fb419a9cf0 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -173,6 +173,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OK	0
 #define IPFRAG_DUP	1
 #define IPFRAG_OVERLAP	2
+#define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4

 /* Max sum of the truesize of fragments in a queue. This keeps the sums
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 1c5bef6de4c7..1329c3148063 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1129,6 +1129,23 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }

+static inline bool
+secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
+{
+	const struct sec_path *sp1 =3D skb_sec_path(skb1);
+	const struct sec_path *sp2 =3D skb_sec_path(skb2);
+	int i;
+
+	if (!sp1 || !sp2)
+		return sp1 =3D=3D sp2;
+	if (sp1->len !=3D sp2->len)
+		return false;
+	for (i =3D 0; i < sp1->len; i++)
+		if (sp1->xvec[i] !=3D sp2->xvec[i])
+			return false;
+	return true;
+}
+
 static inline int
 xfrm_addr_any(const xfrm_address_t *addr, unsigned short family)
 {
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index 8ecd70b4f20f..bce0b95befcd 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -24,6 +24,7 @@
 #include <net/inet_ecn.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
+#include <net/xfrm.h>

 #include "../core/sock_destructor.h"

@@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue
*q, struct sk_buff *skb,
 {
 	struct sk_buff *last =3D q->fragments_tail;

+	/* The reassembled skb keeps the first fragment's secpath. */
+	if (last && !secpath_equal(last, skb))
+		return IPFRAG_MIXED_SECPATH;
+
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index 62c8bcbce628..eb592c055434 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct
sk_buff *skb, int *refs)
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 discard_qp:
 	inet_frag_kill(&qp->q, refs);
 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
index 34031424c978..8206be907f17 100644
--- a/net/ipv6/reassembly.c
+++ b/net/ipv6/reassembly.c
@@ -236,9 +236,10 @@ static int ip6_frag_queue(struct net *net,
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
-			IPSTATS_MIB_REASM_OVERLAPS);
 discard_fq:
 	inet_frag_kill(&fq->q, refs);
 	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
