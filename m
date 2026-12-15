Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349663;
	b=Bfyhf5ALkI4gc55nloLl5L6R0/M56SFN6EFz6hYE8ZULqkA8sXEO9KK8qFUigd3b/QYb
	 s460o23pXOdFTnc2IVB9vB4BkWka+di9805Qswdc1XdKtCqQNITZeVPdtK9+/a/0nVRUm
	 QRQ6D+jykVKw6sqZrwvyRn1UdWahs19xW9sJlPoBMY3+FDAZn8vQLoNRioJQddOaSbgws
	 E4pLCnVTA8btj7lO07xHr8NiXpEf08bnoWPo2dL2blaleTrkvSE0OqS37ghYy6r7/okc7
	 FFRkjtjb7E/+gFFU85RvAQq+uO2Wx7tnIJXDmslbcIuVEPJeL8rPH6C7TOMM+z8RnLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349663;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=h8x4f/2qKE3K5ioXub58Mm/d3HQ4jtU9IHCoVF6pkXM=;
	b=rIl2aA2enAoV9KDVOMPnDB+ZTTS0Of2Aa8sUxdaFepbg2mqeil13DEoeRYy07N8CseuD
	 j7TDZZMWg4/N04f8ApWi685ZydmJgsRjRsFGdwxAPI1WrwGc8yJ84B+hUscHLeaWCfG8K
	 S7nQyBii8EwLYzQV6jMcE986j11y/8U5fo6fRiH6zSjjBVWLCLKzht/arzo0Y9/iuF3oz
	 Z08wBta/KqObKFP6KUYzFbiVlvdlBY1Pt60uH/4a2302xTUrjW/4EBRXoZZEX9ENE1YdI
	 ybU0FMqzWgEYjNmdNjffHeuI5BuJPrwu0K/JBGUv1skkufubiDwF3tShW+Dd4IpKvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nerdworks.de;
	spf=pass smtp.mailfrom=nerdworks.de;
	dkim=pass header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=I99y5vao;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D4A606A32F
	for <ipsec@lists.linux.dev>; Tue, 15 Dec 2026 15:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nerdworks.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nerdworks.de header.i=@nerdworks.de header.a=rsa-sha256 header.s=MBO0001 header.b=I99y5vao
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jphJW462gzMlwy;
	Tue, 15 Dec 2026 16:47:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nerdworks.de;
	s=MBO0001; t=1797349659;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h8x4f/2qKE3K5ioXub58Mm/d3HQ4jtU9IHCoVF6pkXM=;
	b=I99y5vaoUnsgYMwXbR48pQMElwrPHZ3mCp38T9BfS6mFUOIqeeL+jglzGw1oiDq8FoOnRV
	YBqQEFrJMYjQOYYOto5/qLx1VZCoqFLuuNwhsiaJLqQUo2LJ1BN/J3eGlybraRW2ohkbNh
	wB9q3iVH9T64NMopjeAgw+Q3SNWLvhAX0FlCFUD4U5AsG9N8DlFbbChDaUn2xOiAE5njiZ
	MQ2bLUZT8ms5BEs3dO39g1x+mP8dQKfXsduXKz2RcQP9c5aOL3LSnknWXdA37LFxElat4F
	4qs8KL6X0Hvea3ihp1U0X3kstZ0zEafhuG30d0u3EP6YZb2Z4nsfYvJ+BICaWA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of enno@nerdworks.de designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=enno@nerdworks.de
From: Enno Richter <enno@nerdworks.de>
To: netdev@vger.kernel.org
Cc: ipsec@lists.linux.dev,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Enno Richter <enno@nerdworks.de>
Subject: [PATCH net 1/2] udp_tunnel: do not cache sport-dependent xfrm dst in dst_cache
Date: Tue, 15 Dec 2026 16:47:32 +0100
Message-ID: <20261215154733.45018-2-enno@nerdworks.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215154733.45018-1-enno@nerdworks.de>
References: <20261215154733.45018-1-enno@nerdworks.de>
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
X-Rspamd-Queue-Id: 4jphJW462gzMlwy

udp_tunnel_dst_lookup() and udp_tunnel6_dst_lookup() pass the per-flow
outer UDP source port in fl4.fl4_sport / fl6.fl6_sport to route/XFRM
lookup, then cache the returned dst_entry in the port-agnostic per-CPU
dst_cache.

When transport-mode IPsec policies use symmetric UDP port selectors (as
configured by OVS ovs-monitor-ipsec + Libreswan for Geneve UDP/6081, with
equal-priority 'sport 6081' and 'dport 6081' policies), a single packet
whose outer source port matches the 'sport' policy on a cold dst_cache
caches that xfrm_dst. Every subsequent packet on that CPU/megaflow with a
different outer source port then reuses the wrong directional SA and is
dropped on the receiver with XfrmInStateMismatch and UDP_MIB_INERRORS
until the dst_cache entry expires or is flushed.

Skip dst_cache_set_ip{4,6}() when any transform or matched policy in the
returned xfrm_dst bundle constrains sport_mask, keeping normal dport-only
IPsec tunnels on the cached fast path.

Fixes: 72fc68c6356b ("ipv4: add new arguments to udp_tunnel_dst_lookup()")
Fixes: 946fcfdbc5b9 ("ipv6: add new arguments to udp_tunnel6_dst_lookup()")
Signed-off-by: Enno Richter <enno@nerdworks.de>
---
 include/net/xfrm.h         | 22 ++++++++++++++++++++++
 net/ipv4/udp_tunnel_core.c |  3 ++-
 net/ipv6/ip6_udp_tunnel.c  |  3 ++-
 3 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea..4a87be552 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1120,6 +1120,28 @@ static inline struct dst_entry *xfrm_dst_child(const struct dst_entry *dst)
 	return NULL;
 }
 
+static inline bool xfrm_dst_has_sport_selector(const struct dst_entry *dst)
+{
+#ifdef CONFIG_XFRM
+	const struct dst_entry *iter;
+
+	for (iter = dst; iter && (iter->xfrm || (iter->flags & DST_XFRM_QUEUE));
+	     iter = xfrm_dst_child(iter)) {
+		const struct xfrm_dst *xdst = (const struct xfrm_dst *)iter;
+		int i;
+
+		if (iter->xfrm && iter->xfrm->sel.sport_mask)
+			return true;
+
+		for (i = 0; i < xdst->num_pols; i++) {
+			if (xdst->pols[i]->selector.sport_mask)
+				return true;
+		}
+	}
+#endif
+	return false;
+}
+
 #ifdef CONFIG_XFRM
 static inline void xfrm_dst_set_child(struct xfrm_dst *xdst, struct dst_entry *child)
 {
diff --git a/net/ipv4/udp_tunnel_core.c b/net/ipv4/udp_tunnel_core.c
index 29581c94f..88721c1db 100644
--- a/net/ipv4/udp_tunnel_core.c
+++ b/net/ipv4/udp_tunnel_core.c
@@ -8,6 +8,7 @@
 #include <net/udp.h>
 #include <net/udp_tunnel.h>
 #include <net/inet_dscp.h>
+#include <net/xfrm.h>
 
 int udp_sock_create4(struct net *net, struct udp_port_cfg *cfg,
 		     struct socket **sockp)
@@ -263,7 +264,7 @@ struct rtable *udp_tunnel_dst_lookup(struct sk_buff *skb,
 		return ERR_PTR(-ELOOP);
 	}
 #ifdef CONFIG_DST_CACHE
-	if (dst_cache)
+	if (dst_cache && !xfrm_dst_has_sport_selector(&rt->dst))
 		dst_cache_set_ip4(dst_cache, &rt->dst, fl4.saddr);
 #endif
 	*saddr = fl4.saddr;
diff --git a/net/ipv6/ip6_udp_tunnel.c b/net/ipv6/ip6_udp_tunnel.c
index 32525a051..41218bcba 100644
--- a/net/ipv6/ip6_udp_tunnel.c
+++ b/net/ipv6/ip6_udp_tunnel.c
@@ -13,6 +13,7 @@
 #include <net/netns/generic.h>
 #include <net/ip6_tunnel.h>
 #include <net/ip6_checksum.h>
+#include <net/xfrm.h>
 
 int udp_sock_create6(struct net *net, struct udp_port_cfg *cfg,
 		     struct socket **sockp)
@@ -173,7 +174,7 @@ struct dst_entry *udp_tunnel6_dst_lookup(struct sk_buff *skb,
 		return ERR_PTR(-ELOOP);
 	}
 #ifdef CONFIG_DST_CACHE
-	if (dst_cache)
+	if (dst_cache && !xfrm_dst_has_sport_selector(dst))
 		dst_cache_set_ip6(dst_cache, dst, &fl6.saddr);
 #endif
 	*saddr = fl6.saddr;
-- 
2.56.1

