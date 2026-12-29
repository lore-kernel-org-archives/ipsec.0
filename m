Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567830;
	b=JWuPh/Oe2v15JdB2EjCxf7h/4wHMIkEHy1rYWfrpJCEo9Xa+GjVyltKPy7Cu6D9o4RUm
	 cunawyocSv8/1DGFzg3WD/0VBE8Hj0BcBJqogZ+vHsbtmZ36glaFkpRR5fykFloWWa+1a
	 YKpZ/7AWw2sPffuSAG9HTpaFKO6rPZep2/69kY7y1meG9l/eiR/wNCJCYd5TFnvFp7j+l
	 AernXb/OOlsyc2/1HVyWyV0zxxrUT7RM9m7IANlyuRWA6L8nM6Vg4S3naCwaGDEpijup7
	 MgSv/DUAK9kjWrbODNYI5lVNdSH0eX7zRAmVnAQO3aEaCkmpoLG0w4bBpA0VHt7d4oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567830;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QTY10jsc8HInQD88pyGfvGZhFB2F4w1w+L6qqZ0TZ4s=;
	b=fCHWFZqTTCgRZMJoktIEk+LVu112qCElMcRvCT1Qk2z+KXayg9S0Iov+uBbwx9kcCgQD
	 1fnMcVw8VXwfr0Z6qECyWK7DVOqDwg+b8hjo9i1HvFIL6azCaGjLzsdgYnPzHq5gOWVDg
	 5eeEU1dnTBzD7PNGtoqkh/hLKatzAV4QYu6Bzc/E2Aop0HqutHZmDm7PFr3H2p9HF1brc
	 Bgwrt7ORjHzDXb9IXnSReT54QxWhuqtx2tRSVr0mN7/820WxN6km0f758igWY0KKPbkm1
	 gq+IzyVR02CeN8lOQB3CYIRDYXC0RdphCuQ5mVUp2Z6QIv1+aLcx47RvIfWndlzVwfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZwswAan9;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB57606A335
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 18:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB57606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=ZwswAan9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798567821; bh=K7lSWAckJ0l6mBjBXcFH9ZVyI6Nv9XQVUah3BbvxB2g=;
	h=From:To:Cc:Subject:Date:From;
	b=ZwswAan9ogvTqMhIjID9/vMHvay3linZ3Y0esJMdE64L93B2e0QbZhA4eefz9YD8w
	 QBXZBqB13upyOosOHHOlGhXEhH83s+H7QhgkgP8n0dYCsCA+VWM3A/GW+YQ9hJdace
	 MGvSWyV5pzmiNERB7Sb8umXHQdJnvz42tlaKbbnH6W7KZd4fZHgag0iENBAKXspywV
	 hCCauU1WJn8toKrA+tqP8ui0Sc7GrUOALe0G4Zidf85ChfqO3e7H4Dd/BQFU1Ha9e7
	 vGdhXOrRArE4nvjImxstPjxaN2gOFepdMqQGfwaW4nGn52tH34SbEV5KE2tJ8Rxkm0
	 N71NIlYZrgu4A==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id ED7E044C01EF;
	Tue, 29 Dec 2026 19:10:20 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jarod Wilson <jarod@redhat.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: drop a crypto offload packet on a device without its SA
Date: Tue, 29 Dec 2026 19:10:10 +0100
Message-ID: <20261229181011.3611142-1-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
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

validate_xmit_xfrm() returns a packet with XFRM_XMIT as it is on any
device. With a crypto offload SA on a bonding device, a TC redirect, a
queue_id override or a failover can give this packet to a device that
does not hold the SA. That device sends it without encryption or its
driver oops on the SA handle.

Drop the packet unless the device is xso.dev or xso.real_dev.

Sashiko review [1] of an mlx5 fix found the TC redirect case.

Reproduce with netdevsim as the bonding slave:
  modprobe netdevsim
  echo "1 1" > /sys/bus/netdevsim/new_device
  ip link add bond1 up type bond mode active-backup
  ip link set eni1np1 master bond1
  ip link add veth0 up type veth peer name veth1
  ip link set veth1 up
  ip addr add 192.0.2.1/24 dev bond1
  ip neigh add 192.0.2.2 lladdr 02:00:00:00:00:02 dev bond1
  ip xfrm state add src 192.0.2.1 dst 192.0.2.2 proto esp spi 0x1001 \
      reqid 1 mode transport aead 'rfc4106(gcm(aes))' \
      0x000102030405060708090a0b0c0d0e0f10111213 128 \
      offload crypto dev bond1 dir out
  ip xfrm policy add src 192.0.2.1 dst 192.0.2.2 dir out \
      tmpl src 192.0.2.1 dst 192.0.2.2 proto esp reqid 1 mode transport
  tc qdisc add dev eni1np1 clsact
  tc filter add dev eni1np1 egress matchall \
      action mirred egress redirect dev veth0
  tcpdump -tni veth1 -c1 -x esp &
  sleep 1
  ping -c1 -p a5 192.0.2.2

Following packet is observed on veth1:
  IP 192.0.2.1 > 192.0.2.2: ESP(spi=0x00001001,seq=0x1), length 100
    ...
    0x0040:  a5a5 a5a5 a5a5 a5a5 a5a5 a5a5 a5a5 a5a5
    ...

With mlx5 netdev as the target of the redirect:
  BUG: unable to handle page fault for address: 0000000080000120
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP
  CPU: 11 UID: 0 PID: 2715 Comm: ping Not tainted 7.4.0-rc7-c0vmfx+ #1 PREEMPT(full)
  RIP: 0010:mlx5e_ipsec_handle_tx_skb+0xe3/0x2e0 [mlx5_core]
  Call Trace:
   <TASK>
   mlx5e_xmit+0x689/0xd40 [mlx5_core]
   dev_hard_start_xmit+0x5e/0x1c0
   sch_direct_xmit+0x157/0x400
   __dev_queue_xmit+0xf7f/0x1100
   dev_queue_xmit+0xb/0x10
   tcf_dev_queue_xmit+0xd/0x20
   tcf_mirred_to_dev+0x29b/0x540
   tcf_mirred_act+0x150/0x740
   tcf_action_exec+0x7f/0x160
   mall_classify+0x3e/0x50
   tcf_classify+0x161/0x440
   tc_run+0x95/0xf0
   __dev_queue_xmit+0x2a3/0x1100
   bond_start_xmit+0x108/0x2d0

Fixes: 18cb261afd7b ("bonding: support hardware encryption offload to slaves")
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217212006.1833772-1-acassen%40corp.free.fr [1]
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
Tested on two ConnectX-7 ports with lockdep and KASAN. The packet is
dropped before the driver in the three cases. Packets of an SA that the
port holds are still encrypted by the NIC.

 net/xfrm/xfrm_device.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index 3bbb970cd337..b2358fb8c6fc 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -112,6 +112,14 @@ static inline bool xmit_xfrm_check_overflow(struct sk_buff *skb)
 	return false;
 }
 
+/* Only xso.dev and the bonding slave that holds the SA encrypt the packet */
+static bool xmit_xfrm_dev_ok(const struct xfrm_state *x,
+			     const struct net_device *dev)
+{
+	return dev == READ_ONCE(x->xso.dev) ||
+	       dev == READ_ONCE(x->xso.real_dev);
+}
+
 struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t features, bool *again)
 {
 	int err;
@@ -124,14 +132,23 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 	struct net_device *dev = skb->dev;
 	struct sec_path *sp;
 
-	if (!xo || (xo->flags & XFRM_XMIT))
+	if (!xo)
 		return skb;
 
+	sp = skb_sec_path(skb);
+	x = sp->xvec[sp->len - 1];
+	if (xo->flags & XFRM_XMIT) {
+		if (likely(xmit_xfrm_dev_ok(x, dev)))
+			return skb;
+
+		kfree_skb_list(skb);
+		dev_core_stats_tx_dropped_inc(dev);
+		return NULL;
+	}
+
 	if (!(features & NETIF_F_HW_ESP))
 		esp_features = features & ~(NETIF_F_SG | NETIF_F_CSUM_MASK);
 
-	sp = skb_sec_path(skb);
-	x = sp->xvec[sp->len - 1];
 	if (xo->flags & XFRM_GRO || x->xso.dir == XFRM_DEV_OFFLOAD_IN)
 		return skb;
 
-- 
2.43.0

