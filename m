Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458495;
	b=ffVb6ynvIvOSBJ3iPi64iGmscOm3KDeMKYe0hHco5Jy1qS+6WMpYTpIdaTz4n0csUm4g
	 6oNrNwXQfdJlfh1bZyfYhlogtuVm9PP/dZBov1smHgkGyzLfyB2smgZrfzGAqx0JFnCIC
	 jxfyBXkZBERyL4zX/yQqMXMv+IT6082M+TpPDzRRrVEs/lu8PerZLH/I83gcb2QkOTQbJ
	 0mXOPo1aLZD2NA7HOOWd6HlkFMuSuIo5HQ6IKcl3kxMZF3AEV5MWaCseap3QFB88gFC4Y
	 +Y201PjyfS0gt6SSDuGovg84s9iRpTBd4EzVVuAN1V5C92thuwDy5chUn3Y3ixaHTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=556s7BFxN9ypOIhl+M28k+TlBiHXVyjbQtucNSJ4JtY=;
	b=mjbhAxz6GR21nQ6jlqhJqCXvsL95RfQq0FiPuj30chbnbmeyODOtaTE39RjJXX9ioL8t
	 tpLhZw0XeLhzFhnXLhL9GOWjTnTp3oFIakMJzDrs4F8PpUwst1ZjLbXRvHcPZI6dZ1eSd
	 /iMWZigzLHPEWmfV8fXV3dTze1XCQWOw0SOY3PUcUhuewBKlDIiotokJA8B7d52cAofC5
	 qnBSKWVA+RVLcEAQ4UBgKab/SAOZfZDJ2KXvPfBAB91LVizQBKeM1umi9UzhKK5P2Sj7H
	 8EbQPUXa01HpZ4umFIP2CZqu48x3Se0v34GIWlIN2kAXnosbdMq7X0ErMs0cwXR0Rww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ikvcbz/M";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B13606A682
	for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 11:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16B13606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ikvcbz/M
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so3433486b3a.0
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 03:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798458494; x=1799063294; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=556s7BFxN9ypOIhl+M28k+TlBiHXVyjbQtucNSJ4JtY=;
        b=ikvcbz/M6gK20L0SyDQFa+M2OpdCpCNahafYX3HODixXR5TnpkHMGydL9IMy1Dfs2q
         ws1s0SWgtz6MuEcaBNLvyl8kCIpZ4d8sy34/RcdeX4aEvQnUZf7n4cx4G0eICkEx6S03
         Wnz3WV5A3NnoPxz8NC+k9SeeA0ml9BEhwCHZoozxLrT/dCjzW2YsvVYqYF2UlisHdAiL
         ByJsZGpqz8vllU8Rrdhvb2pdJKmxYGJWrJjhtmv/kY6gRrq6QQgyC7x7bZeXYYi2+mDe
         OADYpGyeAVRSYEYYZpsGbUwIGq/TnwbEaHQpdBnQi579JKbXsKfFvModzVIFi4471cGC
         4a9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798458494; x=1799063294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=556s7BFxN9ypOIhl+M28k+TlBiHXVyjbQtucNSJ4JtY=;
        b=sprYky+2D+dAXA1UR2juazqKtJ3N4jzxxcPsBncvnYNnlmcIefv+mPAK0/x/Dwekwn
         XHq5TKbROjvWMvesUyomwLWyuvE5O0TiAnMLd5VGxMMjg2mn6vvlflJcpqnDmA5ekWB2
         PRWAK/p0oULT/K450uoVBPRj9ZSTpkedziyQE8hnjnJ//v/f+Nh+QHU/88gQTDc8nrwu
         Of507zCO2dVQfIpxnNMn5oSlKQbxGhKYnxbuY5wEOlsPKBC04/woTFe7DaJ2DH8OLL8X
         ybjdMrDAk94i3C13V+nCQGtxx75BwiNpaTpfQr2DMAJiAdGgqkMll8LMcoVqhj4fItaD
         h+dw==
X-Forwarded-Encrypted: i=1; AL+hErFRnKLY7mdBFeG8cZ/x0UPIZEYdcQrPTIRk37HH4H4vnNJ3zLVYvwXZxxziWiuzZkL5e5n9Hw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGT/MBYSkzt7o1qQLbpbARU8DBLYwkXui1RG+qYZfnsq4GbZsvs
	iWI8T3XiNQDrLklfGlU1GU7SPa8aprw2zCa6RqZy6XjVKzxbL1gBaNdf
X-Gm-Gg: AZFdTZdIlsnzCsnVe0sF0+HkqRGQXDT+1SfZruQgK0p0M6yk3eGJIr5cUIB+irJlF2Z
	SkSvw2XsKIbNtPxrttB2Ttw2uNpkXPOlrXZwuvLggwQA5Q7ti/gYK9Fxmdg0VF+o4p007dMpoK+
	nputIhAEExfLy6uYqd0nXksRWZB5wK/LNPJGXsYL4pbafZ1K9hayXHOrHHHQNPWYGbSVFA43/g1
	cMYyQEwBgEDcpLBQUXmjpyABIxFMkBjDoR5cMBVfw2a0K+W897kICmMQXxQJQ25zcHqUAnq6iD2
	bVxp+R33f8BL2+zV8k9VDQtQq53leL3zUoYi/+OIxlIWGEOKXutacslnSVgGYpwKpcXlvOHCrqt
	Of/GPx+aVv6sZyc/eTsT9LyBtoZ3YUB5/CPi69pln68pwiMvISfW5cuZdOVrZghwav1VQBozPAG
	K7g8JM7g+W2KcW6SAEROIDPEcGNeJZE0JQLROge2QEMjZulAl/NQal9+i92mp3Ea4IbJJfCeLVz
	uZ8bXI2vdyt6mCV2/KciSoFT1t3GjMRgvCgn5W6GjWav7OLVwc9BCphFs29ZkvFHl7yTRs33b69
	dU/4lWFkIa2n+NVds5VQiYbxnmlC9Z3mUTvokQvZMmah6gO7WDx0NBLi4dB95QVj
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id 98e67ed59e1d1-3bc283ff795mr8608024a91.19.1798458494304;
        Mon, 28 Dec 2026 03:48:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm42301096a91.14.2026.12.28.03.48.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:48:14 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: iptfs: don't edit shared skb data when aggregating
Date: Mon, 28 Dec 2026 20:47:11 +0900
Message-ID: <20261228114711.779-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

iptfs_output_queued() aggregates the queued inner packets by moving page
frags into the first packet, or by splicing frag lists together. Both can
edit data that other skbs still use:

 - iptfs_consume_frags() moves the frags without new references and sets
   nr_frags to 0, even if the skb is cloned. The clones then have a wrong
   length. If two SAs process two clones at the same time on two CPUs, both
   can take the frags, and the pages are freed twice.

 - The first packet's frag list is extended through ->next of its last
   member. After a clone was unshared, as in ipmr_queue_xmit(), the members
   are shared with the other skb. When a second SA walks that list, it
   finds the packet that the first SA added and already freed, and links
   its own packet to it. A cloned first packet has the same problem, as
   the frag list pointer itself is shared.

KASAN reports for the two cases:

  BUG: KASAN: use-after-free in skb_release_data
   sk_skb_reason_drop
   xfrm_output_resume
   iptfs_output_queued
   iptfs_delay_timer

  BUG: KASAN: slab-use-after-free in iptfs_output_queued
   iptfs_delay_timer
   __hrtimer_run_queues

An unprivileged user can set up both in a user and network namespace.

Take ownership of the first packet, and of later packets with a frag list,
before editing them. Do not take the page frags of other cloned packets,
but append these to the frag list, which leaves their shared info alone.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with KASAN and
lockdep, on mainline and 6.18.71.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Fixes: b96ba312e21c ("xfrm: iptfs: share page fragments of inner packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

Traffic between two IPTFS peers was compared with and without the patch for
small packets, packets with page frags and packets with frag lists: no
damaged packets, and about the same number arrives. Some aggregated packets
are lost on the receiving side in both cases (XfrmInBufferError), which
looks like a separate problem.

 net/xfrm/xfrm_iptfs.c | 44 ++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 41 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..5ded12e2ebd 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -2099,6 +2099,31 @@ static int iptfs_copy_create_frags(struct sk_buff **skbp, struct xfrm_iptfs_data
 	return err;
 }
 
+/**
+ * iptfs_skb_unshare() - take ownership of the skb parts that aggregation edits
+ * @skb: the packet
+ *
+ * Aggregation adds to the shared info of the first packet, and splices frag
+ * lists together through skb->next. No other skb may depend on either of them.
+ * Even if @skb is not cloned, the members of its frag list can be shared.
+ *
+ * Return: 0 on success or a negative error code on failure
+ */
+static int iptfs_skb_unshare(struct sk_buff *skb)
+{
+	struct sk_buff *iter;
+
+	if (skb_unclone(skb, GFP_ATOMIC))
+		return -ENOMEM;
+
+	skb_walk_frags(skb, iter) {
+		if (skb_shared(iter) || skb_has_frag_list(iter))
+			return __skb_linearize(skb);
+	}
+
+	return 0;
+}
+
 /**
  * iptfs_first_skb() - handle the first dequeued inner packet for output
  * @skbp: the source packet skb (IN), skb holding the last fragment in
@@ -2147,6 +2172,12 @@ static int iptfs_first_skb(struct sk_buff **skbp, struct xfrm_iptfs_data *xtfs,
 	 * including the basic IPTFS header.
 	 */
 	if (skb->len <= mtu) {
+		err = iptfs_skb_unshare(skb);
+		if (err) {
+			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMOUTERROR);
+			kfree_skb(skb);
+			return err;
+		}
 		iptfs_output_prepare_skb(skb, 0);
 		return 0;
 	}
@@ -2274,7 +2305,7 @@ static void iptfs_output_queued(struct xfrm_state *x, struct sk_buff_head *list)
 				nextp = &(*nextp)->next;
 		}
 
-		if (shi->frag_list || skb_cloned(skb) || skb_shared(skb))
+		if (shi->frag_list || skb_shared(skb))
 			share_ok = false;
 
 		/* See if we have enough space to simply append.
@@ -2304,16 +2335,23 @@ static void iptfs_output_queued(struct xfrm_state *x, struct sk_buff_head *list)
 				}
 			}
 
+			if (skb_has_frag_list(skb2) && iptfs_skb_unshare(skb2)) {
+				XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTERROR);
+				kfree_skb(skb2);
+				continue;
+			}
+
 			/* skb->pp_recycle is passed to __skb_flag_unref for all
 			 * frag pages so we can only share pages with skb's who
-			 * match ourselves.
+			 * match ourselves. The frags of a cloned skb also belong
+			 * to its clones, so we can't take them away.
 			 */
 			shi2 = skb_shinfo(skb2);
 			if (share_ok &&
 			    (shi2->frag_list ||
 			     (!skb2->head_frag && skb_headlen(skb)) ||
 			     skb->pp_recycle != skb2->pp_recycle ||
-			     skb_zcopy(skb2) ||
+			     skb_zcopy(skb2) || skb_cloned(skb2) ||
 			     (shi->nr_frags + shi2->nr_frags + 1 > MAX_SKB_FRAGS)))
 				share_ok = false;
 
-- 
2.43.0

