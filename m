Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612693;
	b=YoKkOKxWuq9TwHxRCZ3UE4pLBd7lyv8+EhI5343LP6ZUbsEqi2B8oOKy6m/9zwyAIb4M
	 t94/k/58KiwZkzeSnpHnl9uOjk3wsqmZeD5jDKMfevD1U/T/qiGdm8hgvxxFcYjknZbnA
	 EQ7iWGzfCjjKt1JVP+Nm5k7gYlaKvshGAsYzS3Ivq93u8yC3ybFfg2x2A7B0ev7I3Zpgb
	 1BU4I1Otw5J8A5tnBPGuC9kPkcRyWHGqRrnVwOEXcw4N4E3ZbQszH2c4RjdOYm2lgKuQn
	 0kEqT81pF+jOXfeM+tb8ReX1YzmiIYeeaqMJJs8kEGz5UwbB9kIeo4eujtMou96FERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
	b=Fa/fHbdKARbtBuN+/u/wdP9rdyBCuH4EnzSk191JkKwOB2rKSLUIAPChniX3SdJRTQ94
	 tBzKj7bMxSMsSx0tgOUePT4jcWW/W3haGKdGszL5IdqBEMDUxyC4h84iCETEFREFffuPU
	 0HBA0W3FiQSAMrwywAexM06uVi+be34jgV8xwQT2Hi2yBNxCu8/Mc7ZemdgYVfIKNd0p6
	 45an94MG9oL5L1R3yma01Fu7SDYp6ya5nzE6nuch4wFrxuT+YbnKWsLdP2l3ZaNgzzF7R
	 QGs3I3fezbSD9zMyi0flgps0iaHwSFKACJD+UA1R9gSXei/p3hYQSbWQMRP7v2JwVXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=kHh9vZSw;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EF9606A337
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 16:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EF9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=kHh9vZSw
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so1000594b3a.2
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 08:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1797612691; x=1798217491; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=kHh9vZSw5oefEkqKmjPdCXROdINhJICl0Ytzs9QTyIyARgqnwIhV56uM/3Ym9YMuMQ
         fEtyEhzqiN73bvLF5hgERR7GeIimmsI8wrpG6XUYKn+TcfFSKtrFxHZnrSREFE9zjGkc
         o7/6DzgkFGD6HJ4VO1yoxIO3Q7fT1ZhmSyWv4y7IWgk67MOD5XrznCjYWQaU9y1luDoS
         tWj0Ss6zJms/s+4yv3qBY9xrcQ87DBCqcTTXvwLdFjMftVaU3/gdKbdYhOySF7WGtHsz
         xmHqV1iUDq5RBiV8rN8KG6pVqaRI810b+8MyaC7RqTvcf+wWDLg7A5UjmgN9ESoMmoNq
         O29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612691; x=1798217491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrkDBk7V+Rn+8PV7nYODk1bvf7oWiVydSvzhVKh9/FI=;
        b=jtU0bHHJ1TZYaWV06v7ox+7KWKYmFfyHRTKzo4utXVLECy1fNmn418LdFvYHe3yxHl
         Lh5tuGeC2K52mhT/ksRAcj1TEyDpA9RpDXsjmZbhv4jLUj73kKd4l8CQpzMi+EiyvgcC
         SD6cB6vj2Nb7gT6DSQhmvOB5kRRh+RlfkFRrGLy81kCcN33O+urgsJhH/uGHJPRtrGAU
         vvwyhWxJlsGPAJXNmsDjvdlwJGRVrkOqEhCxl49qgGoMZG4f0nPM+VrUbjbuyDAh/kuf
         w63MMRylvYNje3+Ep7FOod7awmOngaBAfaWDs3RojV3CfY/Zuls24Ku3mryQtMAlKTdJ
         UZbg==
X-Forwarded-Encrypted: i=1; AL+hErGhRWO1Vb7xj0xQWiBg/Ze9dzqPJ2RM6Vr4KtfA2gfQUKZCfvYoeOEn7Xk1SQqyOfXxl5qtOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEK2sXAH+ouJHGm27eI2npxcJa1cCDbOItfogc1sxpAWHlQcekS
	F/CCRRwQyZfQR4LfG4i6Q6GtOvnTij083BkA64gKNWz+6PHfplZR2zDeZtaC8ZsO0zVW
X-Gm-Gg: AZFdTZcwB3XI4lbDRYSOazW9dqgROCqalZ9AHqVhEVsBFnazPTXojVQMEdNG4+6qJEI
	KtMVgMjItybca1DNozn6ddx7RERuLm55XXZrytEuL7nZ/FXFkJH5vz37QkjHOpEUCB0XOr2UirM
	IapO5g7GwYwDUoGiO7QTQtIMTK9li8OtOF90qLBwIDj+VoyAjcyFrmf7Al22mlgaPwaUIVpaZ8Z
	Anpz9TFYoODTvl3/rdyI9d29VWCV/JnOZ3vgzbtbT0gvAasN0Z0xYZ16GjyfQ1D8VrKyGrfNAod
	8VP4eZTTvqQP2pjS5/KNcCL2sUGrKGYtUGPyX/bm/NhILyAadGGUU9z/n6+7plnvvRSo4RK8MUL
	fL7/E/5wSxcPM3vVCGoH4vR2qDYwphOF/OHA8cd20ZLsXZu3K1AHvBlnxczbuSL+2x5T+JtM07K
	2t49wgIFXpeWQF299OGrQ3HuWDMQOuYVcE3RNn/B4hzm6L9l5t3tOdezpYwiIEZF0S93pggOxc0
	E59eAijssnHdlX9zFkhJ/XAvetVtTrMUE24BgKKQi/sfmTS/mDwNeMdFr7ZMeOMq70nvbvg4oBD
	3t9FiQJcw4x5n1mu+2mQBUKXYtnl6RlACpsMMTF55uYp4A==
X-Received: by 2002:a17:90b:2552:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9701fa4bemr5230653a91.63.1797612691494;
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b229c3sm299523a91.7.2026.12.18.08.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:51:31 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-use-after-free of a saved skb's route
Date: Fri, 18 Dec 2026 16:51:25 +0000
Message-ID: <20261218165125.3027985-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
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

IP-TFS keeps received packets until the drop timer fires: an
out-of-order packet in the reorder window (xtfs->w_saved), and the
first part of an inner packet that spans outer packets
(xtfs->ra_newskb).  These skbs keep the route of the outer packet: the
outer skb itself, or a copy made by iptfs_alloc_skb().  Each also holds
the state through its secpath, so deleting the SA does not free them.

If the network namespace is torn down first, the timer frees them after
struct net is gone.  An IPv6 route's dst_ops is net->ipv6.ip6_dst_ops,
so dst_destroy() reads ops->destroy and ops->kmem_cachep from the freed
struct net:

  BUG: KASAN: slab-use-after-free in dst_destroy+0x76/0x180 net/core/dst.c:113
  Read of size 8 at addr ff110000254b3530 by task swapper/0/0
   dst_destroy net/core/dst.c:113
   dst_destroy_rcu net/core/dst.c:133
   rcu_do_batch kernel/rcu/tree.c:2650
  Freed by task 13:
   kmem_cache_free mm/slub.c:6770
   net_complete_free net/core/net_namespace.c:530
   cleanup_net net/core/net_namespace.c:722
  The buggy address is located 3376 bytes inside of
   freed 9984-byte region [ff110000254b2800, ff110000254b4f00)

A user in a user namespace can trigger this with an IP-TFS SA on
loopback in a network namespace of their own.

IP-TFS input does not use the route, and xfrm_input() drops it from the
inner packets before gro_cells_receive().  Drop it when the packet
enters iptfs_input(), with the same skb_valid_dst() test, so no saved
skb holds a route.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@presceralabs.ai>
---
Tested on ipsec/master 481815c2a56c with KASAN: our fuzzer's program, and
a variant that leaves a partial inner packet, reported every time before
the fix (also as an unprivileged user) and never in 12 runs after it;
inner packets are still delivered.  Mainline and net-next report too.
Separate from "xfrm: iptfs: fix KASAN use-after-free read of a saved
skb's device" (2026-12-17), which misses the partial inner packet; the
two touch neighbouring lines and git am -3 merges them cleanly.

 net/xfrm/xfrm_iptfs.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index a0df08490fb3..9c1fcdcb420a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -10,6 +10,7 @@
 #include <linux/kernel.h>
 #include <linux/icmpv6.h>
 #include <linux/skbuff_ref.h>
+#include <net/dst_metadata.h>
 #include <net/gro.h>
 #include <net/icmp.h>
 #include <net/ip6_route.h>
@@ -1753,6 +1754,14 @@ static int iptfs_input(struct xfrm_state *x, struct sk_buff *skb)
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
 	struct sk_buff *next;
 
+	/* This packet, or a partial inner packet copied from it, can wait for
+	 * the drop timer until after its network namespace is freed, and its
+	 * route points into that namespace.  IP-TFS does not use the route,
+	 * and xfrm_input() drops it from the inner packets anyway: drop it now.
+	 */
+	if (skb_valid_dst(skb))
+		skb_dst_drop(skb);
+
 	/* Fast path for no reorder window. */
 	if (xtfs->cfg.reorder_win_size == 0) {
 		iptfs_input_ordered(x, skb);
-- 
2.53.0

