Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.8.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738826;
	b=QOltFLRrMwj0qQwO/RyW50V8rzYEw/UT7cTSaEFxliSQqCQfv2mmztiLwV+9a0mOjo2t
	 vOynCwaTnF2RaZXhfwBJfWMeSIn2/y+sOkOlBu/1AkP0CMKua2gWU9mFawEaZmej2CQBm
	 pa464tffWD7bgJqICcKC5p+VTsSyRjoqfmWrsBfHAObZsdXNugb6GYA5zR9ROayFBlv+D
	 c6r71k4dR/8o8AbVJVKHuS+N6Eltm1cJv2K6gi0U1ZHKjBLj3AvSzsOn6l40ujSi+bqaR
	 nnTaoWgmbMTVg8JThGpX6r190G8VR0D6M028xGThfy3F40WhkTp8E6R5bFAVZuTq9hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738826;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding:
	 X-Citrus-Version:X-Citrus-ID:X-Citrus-Virus-Scanned:
	 X-Citrus-Spam-Score:X-Citrus-Spam-Report:X-Citrus-Spam:
	 X-Citrus-Trust;
	bh=HJZt0ICRtERXtXlmvdyqfcBX/wgSCyCmcGx5/nds/uk=;
	b=2hLBH4CMElyor0h4xpMsQFwSctHvIeLTORWNGZIg1wVNonvLSP17M51uX7LWh23vhG4j
	 2bGGYMtWXTkpb8siR1rOA34nVLNp/Tdnw6UVTH6Tf4Q9lWuHDqb3a88hAf5YdRVI9uyJl
	 WBRwvgBSskF3e1ij8QVseJE3froBcRn7ZnzgbrighIh+YXn777EUv6sBMWc5k/ne9tuBq
	 qs7EfYy01kdrCV2E1ybh5O/sVuXBlqu1TJQ9DGSRwOjStbrOy/5FvBCm4vp1ePFHCDyAw
	 OYzEMYsoKAyN1m5l1Pncc8g+Exnixg0cOhf/uYKYXP9smfKnRLINR0jxiWzvOAq398w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrus-it.co.uk;
	spf=pass smtp.mailfrom=citrus-it.co.uk;
	dkim=pass header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=IJmmLVrj;
	arc=none smtp.remote-ip=159.8.160.46
Received: from mail.citrus-it.net (trinidad.citrus-it.net [159.8.160.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CAA606A69C
	for <ipsec@lists.linux.dev>; Tue,  8 Dec 2026 14:07:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CAA606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrus-it.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=citrus-it.co.uk header.i=@citrus-it.co.uk header.a=rsa-sha256 header.s=moruga header.b=IJmmLVrj
Authentication-Results: citrusmail; dkim=pass header.i=@citrus-it.co.uk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=citrus-it.co.uk;
	s=moruga; t=1796738808;
	bh=7WU9jW42vZPzzWTQ6KyTzTyTlpmFphYFSJifhYmcoKI=;
	h=MIME-Version:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Transfer-Encoding:Content-Type;
	b=IJmmLVrjrVcz7hOxcZg8oURfPqBJJwSX+1j9aLcxTCmj+BBkLXVzFFyckle3yMiTG
	 BYIsexbIaXQd3xongWq1DacbZwmhS32dcq8uFMjv1KvVDNUUxnXwj5CnCvIxm8fKlD
	 JagqpTRhZjPAbhW1KaDdUy6Ru2qUA8r5II9ljAHs=
Received: from webmail.citrus-it.net (scorpion.citrus-it.net [141.125.147.104])
	(authenticated)
	by mail.citrus-it.net with ESMTPSA id 6B8E6lcn009015
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 8 Dec 2026 14:06:47 GMT
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 14:06:47 +0000
From: da@citrus-it.co.uk
To: da@citrus-it.co.uk, steffen.klassert@secunet.com,
        herbert@gondor.apana.org.au
Cc: davem@davemloft.net, chopps@labn.net, edumazet@kernel.org, kuba@kernel.org,
        pabeni@redhat.com, willemb@google.com, horms@kernel.org,
        netdev@vger.kernel.org, ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: iptfs: don't take the sequence number's upper
 half from skb->cb
Message-ID: <58edfdb35c1e4293e0e3f420a2d31e0a@citrus-it.co.uk>
X-Sender: da@citrus-it.co.uk
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Citrus-Version: 6.0.708f41c
X-Citrus-ID: 106B8E6lcn009015
X-Citrus-Virus-Scanned: Clean
X-Citrus-Spam-Score: -4.1
X-Citrus-Spam-Report: ALL_TRUSTED -0.01,SMTP_AUTH -3.3,TXREP -0.78
X-Citrus-Spam: False
X-Citrus-Trust: Trusted

__esp_seq() builds the 64-bit ESP sequence number that IP-TFS's
reorder window works with from XFRM_SKB_CB(skb)->seq.input.low and
->seq.input.hi. By the time IP-TFS's input runs, ->seq.input.hi no
longer holds what xfrm_input() stored there: in skb->cb it overlaps
XFRM_MODE_SKB_CB()'s ihl, tos, ttl and protocol, and xfrm_input() sets
->protocol to the ESP next header just before calling the mode input.

Without ESN, every sequence number therefore has 0x90 (IPPROTO_AGGFRAG)
in its upper half. That is harmless while it stays constant, but a
packet that decrypts to a different next header moves the window: a
lower value makes that packet look old, a higher one makes every
following packet look old, and the SA silently drops everything until
it is replaced. With ESN, the low byte of the upper half is replaced
in the same way.

Recompute the upper half with xfrm_replay_seqhi(), as xfrm_input()
does before it stores it (it returns 0 without ESN).

Tested on Ubuntu 7.0.0-44-generic, where this code is the same as
mainline, with an equivalent change and a counter of packets whose
cb value was not the expected one: over 190 million packets, the only
ones were packets with a corrupted ESP trailer (from a separate sender
bug), each of which cost that packet only. Before the change, one such
packet with next header 146 made an SA drop all traffic until it was
replaced. Only non-ESN SAs were tested. The mainline version builds
without warnings (W=1) but has not been run.

The cause was found and this patch written with an AI assistant
(Claude, by Anthropic), working from our bpftrace probes and the
source; the testing is ours.

Fixes: 075694765446 ("xfrm: iptfs: handle received fragmented inner
packets")
Signed-off-by: Duncan Austin <da@citrus-it.co.uk>
---
 net/xfrm/xfrm_iptfs.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..494ac0aabea 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -219,11 +219,17 @@ static u32 __trace_ip_proto_seq(struct iphdr *iph)
 }
 #endif /*TRACEPOINTS_ENABLED*/
 
-static u64 __esp_seq(struct sk_buff *skb)
+/* The 64-bit ESP sequence number of an input skb. The upper half is
not
+ * taken from XFRM_SKB_CB(skb)->seq.input.hi: those cb bytes are shared
with
+ * XFRM_MODE_SKB_CB()'s ihl/tos/ttl/protocol, and xfrm_input() has
stored the
+ * ESP next header in ->protocol before calling the mode's input.
Recompute
+ * it from the replay state instead (0 without ESN).
+ */
+static u64 __esp_seq(struct xfrm_state *x, struct sk_buff *skb)
 {
-	u64 seq = ntohl(XFRM_SKB_CB(skb)->seq.input.low);
+	__be32 low = XFRM_SKB_CB(skb)->seq.input.low;
 
-	return seq | (u64)ntohl(XFRM_SKB_CB(skb)->seq.input.hi) << 32;
+	return (u64)xfrm_replay_seqhi(x, low) << 32 | ntohl(low);
 }
 
 /* ======================= */
@@ -978,7 +984,7 @@ static bool __input_process_payload(struct
xfrm_state *x, u32 data,
 	first_skb = NULL;
 	defer = NULL;
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Save the old mac header if set */
 	old_mac = skb_mac_header_was_set(skb) ? skb_mac_header(skb) : NULL;
@@ -1246,7 +1252,7 @@ static void iptfs_input_ordered(struct xfrm_state
*x, struct sk_buff *skb)
 	xtfs = x->mode_data;
 	net = xs_net(x);
 
-	seq = __esp_seq(skb);
+	seq = __esp_seq(x, skb);
 
 	/* Large enough to hold both types of header */
 	ipth = (struct ip_iptfs_hdr *)&iptcch;
@@ -1441,7 +1447,7 @@ static void __reorder_future_fits(struct
xfrm_iptfs_data *xtfs,
 				  struct sk_buff *inskb,
 				  struct list_head *freelist)
 {
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	const u64 wantseq = xtfs->w_wantseq;
 	const u64 distance = inseq - wantseq;
 	const u32 savedlen = xtfs->w_savedlen;
@@ -1492,7 +1498,7 @@ static void __reorder_future_shifts(struct
xfrm_iptfs_data *xtfs,
 				    struct list_head *list)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	const u64 inseq = __esp_seq(inskb);
+	const u64 inseq = __esp_seq(xtfs->x, inskb);
 	u32 savedlen = xtfs->w_savedlen;
 	u64 wantseq = xtfs->w_wantseq;
 	struct skb_wseq *wnext;
@@ -1638,7 +1644,7 @@ static void iptfs_input_reorder(struct
xfrm_iptfs_data *xtfs,
 				struct list_head *freelist)
 {
 	const u32 nslots = xtfs->cfg.reorder_win_size + 1;
-	u64 inseq = __esp_seq(inskb);
+	u64 inseq = __esp_seq(xtfs->x, inskb);
 	u64 wantseq;
 
 	assert_spin_locked(&xtfs->drop_lock);
-- 
2.43.0

Regards,

Duncan Austin
da@citrus-it.co.uk
-- 
Citrus IT Limited | +44 (0)333 0124 007 | enquiries@citrus-it.co.uk
Rock House Farm | Green Moor | Wortley | Sheffield | S35 7DQ
Registered in England and Wales | Company number 4899123

