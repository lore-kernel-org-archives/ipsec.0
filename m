Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013905;
	b=Isg18JqreJjas9QqIPKhjYBXxbatl9HL/AsgclTIb5zNcitP3WsXFDLX5q9FGNgMDurd
	 nsTKUy895TEv396kIpPangw0zL1JQiUBgo9dgbAbR4OTQwtTGVVh/9Ej7KOfZOeMYw3sT
	 lN5+7hm1Ftgaxq6vqYD/sqiEZgPKOtNZPF1wV3N4Q4A0JhuZWNANPXN97ybQAxu4ToveU
	 4dLjzJjq9lLR5cSNDbhb5YZai4PxYQiuSSWDvRTEFXhmnqab1fJ/UcWFADr/wgHijd1Je
	 4NmybhwDLTB2gGTHUvR5JDCwQFKwSGBPTCsnyXY+AFPG8I2GkKe1U9CkHiV+Mvx3qgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
	b=MVZS55UoWX7ef4dZrvK/s9ZQg9DBitql3nhQucNXxCUQyfqaysJDCWw3xO4vnn/AMG2D
	 R18KQLi4O74E5oUXRa1m31AOh/lPe/AdUB7hE0wq7R0LR7Cr5VfHxW4lP6ln5pFbIPVYd
	 7+MCzFGgH9jQeLA4hTzUTgt/daVnRr98w45DX8/9I1W9JVuKIcsJShVfoYnutdUQLeNoh
	 iJCyEo8FS0NV7Asq7Nhjfd+R/OxfxDK+lrrV3/QI5v+uEHuSI+jSetclbZPmkPJFQGmxl
	 Q3l6lqxq5+ZW63oI8l9MzhuYwzHvYmw8O9LZd06UKN7jNsaPt6JcuepJe7iFdKJdPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/j26V7I";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC579606A333
	for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 08:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC579606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/j26V7I
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1178752a91.0
        for <ipsec@lists.linux.dev>; Wed, 23 Dec 2026 00:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013904; x=1798618704; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
        b=l/j26V7I+kdRRAinEYumuDXr7+o4xImVazFb9ZVQ/xGaOy17+DMzXUsnMcXzCuziMR
         bm2FfMHTNsMgc77PD5deHQzPTZdmwf6n6zLGM9nzWIIW1BmsDYLFtmOBnGgTSq2YwY1Q
         O3wC9j6lM5nTrDJ7JC58ESLODQ5mBQ50TfosQF5Nxk+xTroUMP5H/DjzlFKIYpfZ/WDc
         S3x6qJKPx84J9eEt2g4dxbb1us5UOfe5r9X5lGY8zW67e7cQct6KuwKn6LPXzNBDas2h
         /Ue2Rc9ViL4/LWnydIPGr3nhLb4kAMet0lVOpIBMkGwj50nRRa971ZyOAjFW5/JHj/C5
         TJbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013904; x=1798618704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Cp08EF8eOlLXJ9lgiphDJXY9PFEiDSXzH5wAIhzO8k=;
        b=Gkoc8tV0hNr24fxnSiKcc5QJWLBxQBwBtNQqRVw65aIiNuxzVeUg+yRLB2YQYsvTwW
         K7hJk5zQXt/hryn5+A+iw0lZtSx9+tPsfK+g9c69IXfImRS4bFdPSlSVbyCOwCmzmmid
         9+QSVCXWLX4IRRe7DN3YGQNlm9L0wCCjTNqQrkfOOn+o21+pyvYmWDhHKhn/j3f0aOKH
         RoPPLHRAG7+kKMXxanjpQf6snCvXr6ypQXjwvQWBfXCRuCOEgGkhQOIpS2DAIDPR/hfd
         YP4HMKox0txX6vFgt9ZejHybP7JoxUNO88vlbg6SDY+b4b7HndKhOxNtLcrCo0hG/1Xi
         aW4g==
X-Forwarded-Encrypted: i=1; AL+hErFOL5n3wq24xE94wYvMNOcnJ9yVtMxePOkeXdRES9Ry4pPDELdXuBLzMWqt8FzXP7bo+PU7Ug==@lists.linux.dev
X-Gm-Message-State: AB4q+uGP5kxyjIJkeb1Ha0Xw3ciA8ksHMbSf3RvpkOWFsxSnV495HJGK
	/EdQA4a4V7m538OHkDCXDCHjOkb28bfoyOY8btUtVEXf2OJdVFt+CCmp
X-Gm-Gg: AZFdTZdVhWg61LhSPaL1vteDKRefSVqF5vtezGLCJUczelujlidu1LEP+otnl0htRae
	WL5EC+WjKfc26IUOJSR/3Au82qR+AXvpog/ghRJ6pUEeo3RUfTqMhcP+2KsjYGOpGw4LjGYUUOx
	NuY5WcXDdqTZtXPLPpH6rhXv/7oQRB38Oou2SwQCGKlZ2vAaIKo+gW4Khcl5xJFAX7kj4uDdZhZ
	oWhy92CcVpPlZv52fg9yAQd2W7z1CpIWStR0Bk7CM/wDFXB7X/TLANzRKDGIuMNbdW/6DtvvMEd
	4MfqJl7ODqA6hGT4+K6/A6q+PtiRX67kRwGsIQI/78dI6+odQEXY1sqhFRoDUT38LoRRyH0fJDD
	Rc/CManUCkik0RskG9yZ1ueNFYJXkfWtRih6aVRzjkZUV8sLm6XlO4fEMnCfM1TwYr/RSnjt6D8
	fkWepriJ+CjSsCe9Yc/r94w3KvVLNa62UiR/3ERqWIyyGI2CD1Vbq1EXeRWKHbN3K237j+dOLdi
	NAhTjiCUlqDi9i/HgFRViaWs/XtFu/VFEV2NVIi1VVkgGbfHzLjtrq/p+xAOyM1/YZFwzSjjGrN
	9GlMmS5FC153j08zvbQ2s2y9CNWAK6SlcM/T5rISWu46ChNMtyP2Vn0wnudIFlnenGcmT6mjxk+
	lDfR9V5Oa6KGRviVOTqSPQVaDqcpNvqFPTNc=
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr2723066a91.6.1798013903637;
        Wed, 23 Dec 2026 00:18:23 -0800 (PST)
Received: from JUNVYYANG-MC1.tencent.com ([43.132.141.20])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm17381615a91.17.2026.12.23.00.18.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:18:23 -0800 (PST)
From: Jun Yang <juny24602@gmail.com>
To: netdev@vger.kernel.org
Cc: Jun Yang <junvyyang@tencent.com>,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Eyal Birger <eyal.birger@gmail.com>,
	Benedict Wong <benedictwong@google.com>,
	Shannon Nelson <sln@onemain.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: do not keep a route of another netns in tunnel device bundles
Date: Wed, 23 Dec 2026 16:18:10 +0800
Message-ID: <20261223081813.93584-1-juny24602@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Jun Yang <junvyyang@tencent.com>

xfrmi_xmit2(), vti6_xmit() and vti_xmit() do the xfrm lookup in the
netns the device was created in, but hand it the route of the skb, which
belongs to the netns the device was moved to. xfrm_bundle_create() keeps
that route in xdst->route.

A packet queued below the device holds the bundle, and so the route. If
the netns of the device is dismantled in the meantime, releasing the
packet makes dst_destroy() read the IPv6 dst_ops of a freed struct net:

  BUG: KASAN: slab-use-after-free in dst_destroy (net/core/dst.c:113)
  Read of size 8 at addr ffff8881068ea130 by task swapper/2/0
  Call Trace:
   dst_destroy (net/core/dst.c:113)
   rcu_core (kernel/rcu/tree.c:2650 kernel/rcu/tree.c:2919)
   handle_softirqs (kernel/softirq.c:669)

The trace is from v7.4 (87b69755cfd3).

xdst->route is only used to compute and revalidate the mtu of the
bundle. When the device is in another netns, replace it with the path of
the bundle once the mtu checks of the device are done.

Fixes: 895de9a3488a ("vti4: Enable namespace changing")
Fixes: 61220ab34948 ("vti6: Enable namespace changing")
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Jun Yang <junvyyang@tencent.com>
---
A KASAN reproducer for this issue is available if requested. This bug was found using hy4 and corvus ai.

 include/net/xfrm.h             | 22 ++++++++++++++++++++++
 net/ipv4/ip_vti.c              |  2 ++
 net/ipv6/ip6_vti.c             |  2 ++
 net/xfrm/xfrm_interface_core.c |  2 ++
 4 files changed, 28 insertions(+)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1cb..698d27f38e2d 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1133,6 +1133,28 @@ static inline void xfrm_dst_destroy(struct xfrm_dst *xdst)
 	if (likely(xdst->u.dst.xfrm))
 		xfrm_state_put(xdst->u.dst.xfrm);
 }
+
+/* Replace the route of another netns in a new, unshared bundle by its path. */
+static inline void xfrm_dst_drop_foreign_route(struct dst_entry *dst,
+					       struct dst_entry *orig)
+{
+	struct xfrm_dst *first = (struct xfrm_dst *)dst;
+
+	if (!orig || first->path == orig)
+		return;
+
+	for (; dst && dst->xfrm; dst = ((struct xfrm_dst *)dst)->child) {
+		struct xfrm_dst *xdst = (struct xfrm_dst *)dst;
+
+		if (xdst->route != orig)
+			continue;
+
+		dst_hold(first->path);
+		xdst->route = first->path;
+		xdst->route_cookie = first->path_cookie;
+		dst_release(orig);
+	}
+}
 #endif
 
 void xfrm_dst_ifdown(struct dst_entry *dst, struct net_device *dev);
diff --git a/net/ipv4/ip_vti.c b/net/ipv4/ip_vti.c
index c4f14d42df24..800f95cac545 100644
--- a/net/ipv4/ip_vti.c
+++ b/net/ipv4/ip_vti.c
@@ -257,6 +257,8 @@ static netdev_tx_t vti_xmit(struct sk_buff *skb, struct net_device *dev,
 	}
 
 xmit:
+	if (!net_eq(tunnel->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	skb_scrub_packet(skb, !net_eq(tunnel->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = skb_dst_dev(skb);
diff --git a/net/ipv6/ip6_vti.c b/net/ipv6/ip6_vti.c
index c79027839151..10bc0d8eed1d 100644
--- a/net/ipv6/ip6_vti.c
+++ b/net/ipv6/ip6_vti.c
@@ -529,6 +529,8 @@ vti6_xmit(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
 	}
 
 xmit:
+	if (!net_eq(t->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	skb_scrub_packet(skb, !net_eq(t->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = dst_dev(dst);
diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..c6c025bd2199 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -503,6 +503,8 @@ xfrmi_xmit2(struct sk_buff *skb, struct net_device *dev, struct flowi *fl)
 	}
 
 xmit:
+	if (!net_eq(xi->net, dev_net(dev)))
+		xfrm_dst_drop_foreign_route(dst, skb_dst(skb));
 	xfrmi_scrub_packet(skb, !net_eq(xi->net, dev_net(dev)));
 	skb_dst_set(skb, dst);
 	skb->dev = tdev;

base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.43.7

