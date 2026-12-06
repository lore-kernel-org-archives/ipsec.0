Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524653;
	b=DGTvu4KCYb40buVKagO1GjWnNdwIpRCarFgKzdtPGC3iDE1vNxUnWU+r6120Dbede5wD
	 xhPSdUWzyc6rKpq9EZlQgy4o5XblVzv3AKR9sfLjLLMnod6b9ZSZltYFxXkpCDDk/IDHf
	 APmvbYyR2nLfjJlAj0sS8XRsa867+DJ1e84w4kCXmVkXo6w5OywWtvshIVGl5uIZyNHGT
	 67HYBhVGM0/yZFi8QNX4ApyCJ6R3IjhBQ+MxgoG6aj9WSAeMooUC3L0yEk9ZmCCQuFrDi
	 nJtv8My8ZNo+FAI+5s3XlSmrU29k+Q/gqLupYxXe4e8U9C1TAj8iIrO8+SHh1TKhuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d8JLzYDDCfXuipyaaE0qVQJkLreq6xQZbPNTm8GZmA8=;
	b=vmar1OudP5fut8J0eTnxp9V+wIQAoNgd65m5KCKcqpjJiHe2pVahYtRXajJXbxSt9jDh
	 G7ypf931lz3Xl1WYQIc/bPgiLqwxkdc8ggf201VP5SSmwOhK/F1OKLuRHLu5rewG1mO8Y
	 wz2zx3wyLZ8kTQbi08Ob3fbbeIFrwVRocwPMkGkqZpz2e1Z93Y8rYQC4OXK7qpXNolVIS
	 qOpt8UiKMbHPjYK2Z29SEwhVdmE4S/N0YneSutpt8t3w0kenu+/QA1iologGLY3Mlcr24
	 UFCeYO+do3i8Ym399fs82QPE/xufCwTgoicZIGJ7vXgIL/lWe3chscMRgAjMCi3DBWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PDPXFO4d;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E46D606A31F
	for <ipsec@lists.linux.dev>; Sun,  6 Dec 2026 02:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E46D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=PDPXFO4d
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38699cf08dfso3197874eec.1
        for <ipsec@lists.linux.dev>; Sat, 05 Dec 2026 18:37:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796524651; x=1797129451; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d8JLzYDDCfXuipyaaE0qVQJkLreq6xQZbPNTm8GZmA8=;
        b=PDPXFO4du1quimiHY+Cv+5I4We9nRsVr55nhL2F9CMuwzMfv0qrMdyZZIoIhrtOoaV
         YZnrmh1dANGVdfHbQcs69LY2FfwbbB5+hGP9/G4zYgAzWin9pubyrWbvHK1ZNElkeW59
         nxYLwONf+ffMVI4TjmW/m60FrFsrTbq4oM8O5p36ZRV6HrjPM7ieEWsG5GEGf55QKA6e
         Q5lhXYOlyiob0Ff3ncZWEjjzoQfoYhSOD7LHs1LFtJjVp2Uqv3fbm5OZqqBTPLsr8cb/
         PB72oHHP9qp8TYKw/2nlYeftBw+7EuDocEoNN7IiOfStisXKMNkt6i1Xu/tmafmM8D9I
         bN0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524651; x=1797129451;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d8JLzYDDCfXuipyaaE0qVQJkLreq6xQZbPNTm8GZmA8=;
        b=t3FNCeX/VIlFixZcAS4pFAl0Ob0/Xeiaj9i6BCnrclt1k/sNgTbMZN1P1dQCTO5Rq4
         iqHqpD8EczqujKFXVvZLYGQlY09dfSmbeuy4dCC1rRE7tCY9G+1yRcbH7NZlxdXj/RWW
         nWVep9AbNT4hQsNyPfhbD1lU74w6HW9VCQTxexc6hquhqZiKWp+d+j7UoAUniDF/i2w7
         7XttpTOM4yipi4KCJnlZfu0LVss+x+1AWQeJEPB6Zm5mFl3bmnw6kxNM+KK1zAiSoO40
         gIk4jKsM0NVXF8LvfZoYbQ+M9vGLDZBrrJFkQ+5LmvO/ThNb3mF39CBdJhtjenubocHb
         yTTg==
X-Forwarded-Encrypted: i=1; AL+hErHIcfvXFWrVMuGxaQ97hQcL5QOMBNvnKSq59L4f4vufKjH864H6MxgaEnYYYau7eMWPRspaAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEhPMQR/Rye73jUxj7egAuF7IoJ0VqxEeY30a3Uk+7DveA29MM2
	k2k24H6norzrVz3NtiqKKk6C2FcY8iXo4AiI4HhM3wdpN4eDjCBDFTM5JBJ3312SBQ6tqkwNr5M
	dmyYdzTL+KzcVz3jnYcHOH+1OanAlokmD/jE9/WPzyZXdrYKkGak9
X-Gm-Gg: AZFdTZfbZgZ9sZTR/Otv/vjQXMXk3svxVlQkFV6yV6E88oeIwLpBlAESgU6b7EKi+ZS
	q3JyqJmAobWpcAR/HWB719ZSMEI5N18Jg/1B9XOTPSwCc+QPDC+thR01oWCUyFs2FwXLVhikk43
	S837bhvdzjM5ipioKHl/W36vAGI+kCs6XIHpfTWFd6tdhZ+t/hmtJNK48qMo1FPHaLrty1NXLDX
	BVyBUn6yeR1jsvlMAGZscWzB4mqC0b+GgV3Q13xVmzb8E0HRMo6zj6SjV9LE2Sff3FUbnQWTTCa
	Rk/2lcIp50kntbSNqoO8LO2yd4Y7suxluyzoY9diypwgT0zkCsXEVnF7X4ZZY7xjL/3fEcaKD84
	q0jJQGO3II/d4u+sivOQZh34B5e4=
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr6485813eec.27.1796524651288;
        Sat, 05 Dec 2026 18:37:31 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38752172ab1sm1087871eec.7.2026.12.05.18.37.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:37:31 -0800 (PST)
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
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: don't encrypt two copies of an ESP packet under one sequence number
Date: Sat,  5 Dec 2026 18:37:28 -0800
Message-ID: <d55acc67-0062-44e8-98df-69592dbeeade@mid.andrii.net>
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

A copy made after xfrm_output() shares the original's secpath and
so its ESP sequence numbers; both copies then encrypt under one
nonce. That exposes the XOR of the two plaintexts under any
sequence-derived nonce (AES-GCM and the other seqno-nonce AEADs),
and yields GCM's authentication key; CBC and NULL only drop the
replayed copy.
Give a still-shared copy a private secpath and new numbers before
encryption, and each GSO segment its own secpath.

Fixes: fca11ebde3f0 ("esp4: Reorganize esp_output")
Fixes: 383d0350f2cc ("esp6: Reorganize esp_output")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
The reuse needs a qdisc copy (e.g. netem duplicate) or forwarded
GSO traffic. In testing, a packet forged with a recovered key was
accepted by the receiver. A copied segment's numbers run into the
following packets', which drop as replays, so sustained
duplication may stall the connection. Present since v4.12 (both
Fixes: tags).

Tested at ipsec master 23e2765f3805, ksft config (ESP and ESP6
offload, netem): every case fails without this patch and passes
with it, packet cases and live forgery both ways, xfrm_policy and
xfrm_state green, no splats under KASAN + lockdep. NIPA GREEN.
Uncopied traffic is unaffected: the unshare early-outs when the
secpath is not shared, and only GSO ESP transmit pays per-segment
secpath allocation. No hardware offload device was tested
(software path only).

Jeremy Jean's pending ESP IV/ESN series
(https://lore.kernel.org/all/20261108142652.1330952-1-Jeremy.Jean@oss.cyber.gouv.fr/)
fixes nonce reuse in the output path without any copy; this patch
covers copies made later, at the qdisc. Disjoint sites, no
ordering needed. Applies to 7.3.y and 7.2.y as-is; 7.1.y and
older need the header hunk placed by hand.

An AI coding assistant was used to write this patch; I reviewed and
tested the result.

A reproducer is available to the maintainers on request.

 include/net/xfrm.h      |  2 ++
 net/ipv4/esp4_offload.c | 10 +++++++---
 net/ipv6/esp6_offload.c | 10 +++++++---
 net/xfrm/xfrm_device.c  | 78 +++++++++++++++++++++++++++++++++++++++++
 4 files changed, 98 insertions(+), 2 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 445223a8dc6f1..b6d3d5a88942a 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -2145,6 +2145,8 @@ void __init xfrm_dev_init(void);
 void xfrm_dev_resume(struct sk_buff *skb);
 void xfrm_dev_backlog(struct softnet_data *sd);
 struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t features, bool *again);
+int xfrm_dev_seq_unshare(struct xfrm_state *x, struct sk_buff *skb, bool hdr);
+struct sk_buff *xfrm_dev_segs_unshare(struct sk_buff *segs);
 int xfrm_dev_state_add(struct net *net, struct xfrm_state *x,
 		       const struct xfrm_user_offload *xuo,
 		       struct netlink_ext_ack *extack);
diff --git a/net/ipv4/esp4_offload.c b/net/ipv4/esp4_offload.c
index abd77162f5e75..ee6669beb0971 100644
--- a/net/ipv4/esp4_offload.c
+++ b/net/ipv4/esp4_offload.c
@@ -212,6 +212,8 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
 	netdev_features_t esp_features = features;
 	struct xfrm_offload *xo = xfrm_offload(skb);
 	struct sec_path *sp;
+	struct sk_buff *segs;
+	int err;
 
 	if (!xo)
 		return ERR_PTR(-EINVAL);
@@ -221,6 +223,11 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
 
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
+	err = xfrm_dev_seq_unshare(x, skb, false);
+	if (err)
+		return ERR_PTR(err);
+	xo = xfrm_offload(skb);
+
 	aead = x->data;
 	esph = ip_esp_hdr(skb);
 
@@ -245,7 +252,8 @@ static struct sk_buff *esp4_gso_segment(struct sk_buff *skb,
 
 	xo->flags |= XFRM_GSO_SEGMENT;
 
-	return xfrm4_outer_mode_gso_segment(x, skb, esp_features);
+	segs = xfrm4_outer_mode_gso_segment(x, skb, esp_features);
+	return xfrm_dev_segs_unshare(segs);
 }
 
 static int esp_input_tail(struct xfrm_state *x, struct sk_buff *skb)
diff --git a/net/ipv6/esp6_offload.c b/net/ipv6/esp6_offload.c
index 22895521a57d0..8cbb74651354f 100644
--- a/net/ipv6/esp6_offload.c
+++ b/net/ipv6/esp6_offload.c
@@ -252,6 +252,8 @@ static struct sk_buff *esp6_gso_segment(struct sk_buff *skb,
 	netdev_features_t esp_features = features;
 	struct xfrm_offload *xo = xfrm_offload(skb);
 	struct sec_path *sp;
+	struct sk_buff *segs;
+	int err;
 
 	if (!xo)
 		return ERR_PTR(-EINVAL);
@@ -261,6 +263,11 @@ static struct sk_buff *esp6_gso_segment(struct sk_buff *skb,
 
 	sp = skb_sec_path(skb);
 	x = sp->xvec[sp->len - 1];
+	err = xfrm_dev_seq_unshare(x, skb, false);
+	if (err)
+		return ERR_PTR(err);
+	xo = xfrm_offload(skb);
+
 	aead = x->data;
 	esph = ip_esp_hdr(skb);
 
@@ -283,7 +290,8 @@ static struct sk_buff *esp6_gso_segment(struct sk_buff *skb,
 
 	xo->flags |= XFRM_GSO_SEGMENT;
 
-	return xfrm6_outer_mode_gso_segment(x, skb, esp_features);
+	segs = xfrm6_outer_mode_gso_segment(x, skb, esp_features);
+	return xfrm_dev_segs_unshare(segs);
 }
 
 static int esp6_input_tail(struct xfrm_state *x, struct sk_buff *skb)
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index f153bf695b9dd..61d43141f27eb 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -15,6 +15,7 @@
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <net/dst.h>
+#include <net/esp.h>
 #include <net/gso.h>
 #include <net/xfrm.h>
 #include <linux/notifier.h>
@@ -112,6 +113,75 @@ static inline bool xmit_xfrm_check_overflow(struct sk_buff *skb)
 	return false;
 }
 
+/* A copy of the skb made after xfrm_output(), such as a qdisc's duplicate,
+ * shares its secpath and so the sequence numbers in xo->seq. Two different
+ * packets encrypted with them would reuse the nonce. Give a copy that is
+ * still shared a private secpath and new sequence numbers, and its ESP
+ * header the new number if @hdr (GSO segments take theirs in ->xmit()).
+ */
+int xfrm_dev_seq_unshare(struct xfrm_state *x, struct sk_buff *skb, bool hdr)
+{
+	struct xfrm_skb_cb *cb = XFRM_SKB_CB(skb);
+	typeof(cb->seq) seq = cb->seq;
+	int err;
+
+	if (x->xso.type == XFRM_DEV_OFFLOAD_PACKET ||
+	    refcount_read(&skb->extensions->refcnt) == 1)
+		return 0;
+
+	if (!secpath_set(skb) || (hdr && skb_cow_head(skb, 0))) {
+		XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
+		return -ENOMEM;
+	}
+
+	spin_lock_bh(&x->lock);
+	err = xfrm_replay_overflow(x, skb);
+	spin_unlock_bh(&x->lock);
+	/* It also set XFRM_SKB_CB(skb)->seq, which overlaps SKB_GSO_CB(skb). */
+	cb->seq = seq;
+	if (err) {
+		XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATESEQERROR);
+		return err;
+	}
+
+	if (hdr)
+		ip_esp_hdr(skb)->seq_no = htonl(xfrm_offload(skb)->seq.low);
+	return 0;
+}
+EXPORT_SYMBOL_GPL(xfrm_dev_seq_unshare);
+
+/* The segments of an ESP GSO packet share its secpath, and ->xmit() hands
+ * them its sequence numbers in turn. Give each its own secpath and numbers
+ * instead, so that a copy of one segment is seen by xfrm_dev_seq_unshare().
+ */
+struct sk_buff *xfrm_dev_segs_unshare(struct sk_buff *segs)
+{
+	struct xfrm_offload *xo;
+	struct sk_buff *seg;
+	u32 low, hi;
+
+	if (IS_ERR_OR_NULL(segs))
+		return segs;
+
+	xo = xfrm_offload(segs);
+	low = xo->seq.low;
+	hi = xo->seq.hi;
+	for (seg = segs; seg; seg = seg->next) {
+		if (!secpath_set(seg)) {
+			kfree_skb_list(segs);
+			return ERR_PTR(-ENOMEM);
+		}
+		xo = xfrm_offload(seg);
+		xo->seq.low = low;
+		xo->seq.hi = hi;
+		low += skb_is_gso(seg) ? skb_shinfo(seg)->gso_segs : 1;
+		if (low < xo->seq.low)
+			hi++;
+	}
+	return segs;
+}
+EXPORT_SYMBOL_GPL(xfrm_dev_segs_unshare);
+
 struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t features, bool *again)
 {
 	int err;
@@ -155,6 +225,14 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 		return skb;
 	}
 
+	/* A segment's transport header is not the ESP header yet. */
+	if (xfrm_dev_seq_unshare(x, skb, !(xo->flags & XFRM_GSO_SEGMENT))) {
+		kfree_skb_list(skb);
+		dev_core_stats_tx_dropped_inc(dev);
+		return NULL;
+	}
+	xo = xfrm_offload(skb);
+
 	if (skb_is_gso(skb) && (unlikely(x->xso.dev != dev) ||
 				unlikely(xmit_xfrm_check_overflow(skb)))) {
 		struct sk_buff *segs;

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

