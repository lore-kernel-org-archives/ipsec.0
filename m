Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528839;
	b=gexC6b0beJmqYv/f8tlxh6nl+Pm+KBBIzEG0aqbCawMV6+Kw0zd5NMBlDAgP4F/4hVog
	 3YPxlFGxoZy23uvz2jDDduGS7ZXd0uTBiCMMW8qppgPoWUUSFRq58HI0rQAwaomh8GATX
	 bljBN52epJvmXDZEOXPBZeJM82AwfgJ9P9v8Jjxwi6ZrfuwLSiby+DH3/qDum1DAZVAsC
	 AY+hvhfRTlw9vL805Y3hmxD5tDJBhxZOJdLsOQIhHl1Gy0P5zzcz/c9tcfEWmXkNOXDNv
	 ESxixv8F/86LFri3fBIbEZ4/67DrVEmAdak5afnmS8oEs0hrlz5v3kvZyt/7julD67w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
	b=mXJWTsYk8ntYErWq+5/f70h0MGKYv8IYfFm0MPVizkKRsoZrjTBw8mJmfR1Qy6lY5P+N
	 FSUfIEgcgvuLPf0zF/xIHObBinLoLz+NDtYU6IKTtOevSa/onooK5/MkwcM3Tg1l45uQG
	 5VWl+Tz0ptkS4wovwXfOuTHr3SmQNESJMDro2LUmg7Lo9Di3vned2MVQ7xW6y2oZv93qM
	 //OKCV+VhqEEQ96UMUOogpbvzKnLtsxZcLSz4DmIRohfWVFZ86Vq8sJZTQWkL9h+/FJXN
	 I5HMYZtFxOfmrPMZbDn6btiDYDArOFMjEytzscYEiVFXC0zZF//LVr8WdcPDxyOA0Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKS4xjdi;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F1A606A31F
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKS4xjdi
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso3155327a12.0
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528838; x=1799133638; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
        b=TKS4xjdibQ9/XSqVoV/GUznyFH8oprHyf1nKxN3M0DPVE736QSgS1z4FLTk3VARjxz
         Nb003KehSZjzo0muQvRgBjyR8f9O+MtZEiM+S4P68J6ZeC4zFn9/2x2R+ZvMX35i8bbe
         Cuqa4BgGwl8OS8g1/mf6B1cqLlmvGz7xM/s3rpE4fkj1vhWAUqbN9bpved0FhdlTiryt
         KYIakgCCyWxy8yj6KgCkiEQRXh9bC4+irfIgTNg+jrR7UpvyO1/Im+DWULzqUJxehJ2c
         AA38RL0/v1parcv6Rqd3Vegk9IisxddYuA1OGjktzEM9r6l6W18NkIsiOlls3WJgbjWO
         9/2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528838; x=1799133638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fWrBHAs3iFrxfmmvu7Hgrg6ed43hP2yxpxrlrxSy4Q=;
        b=mgd3Nxx/7cKdNXP1pmkCVWSvkBMa+6I6ffTOvKlP8tj7IIMIl/7Yic3zlnUtz68msn
         Vd14QiVko0Wbt6Yn9LMX4dIoAYSr/EhAy7vcNTmBxPaW9tpKIEbyUvL+ZXPKE/bUlAtf
         T/Y/akQTI9Tjx4YaUmF8wc/ZZdYjrFTYU80RH5w47bK+aJ0NvdelzckedxmvQzlLtsqo
         ctJlKv8s3rDxhdXX8iP15V2h85lP6XGrCwBa1Nj6IasIVOSlVPitn3ZWLqFE0b89/emt
         AqR2xbK5Wb4rtZyWZIcy/zWsKqU3GmwZ9ipKfB1loIB+ORIRfjTmvPvSonMlNVkIcgKf
         1klw==
X-Forwarded-Encrypted: i=1; AL+hErHSGUZgTuZ4UwW/IH0tughT+SevVhc5FaXZqgMyQ9pUG8jnfHj7a2ylTPBCrCaAK0L6QI95+g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHbAOLyiWgXhWYdsXxejHPBR3GAAe0EwuQ2zVX8G01/4cuMTfx8
	bLqNcvVi6DD4SqH5JN0Yrn61G9X9qGuka1d0YvBY9IlNgV4ohLEojDYT
X-Gm-Gg: AZFdTZfvlw8xTnsaFizIV0VSKM8jyXOiDI/IUXn/vjaaB2WkMFOriu9YafmU9fIzVff
	8yGSnw6TBK2hoxg3kWBE3i+t20AlhKZtYtguRmJk4mpaw7uBGEyeLB2iXBdrA+03/dm0dRh+Tf2
	N1YawfW6rctM6+fI6OtDhMVPcOtPfGHwjdHWNmTJZ8hZY8PbU75hB1gImAxS3YKYXQ2bUtmCe/o
	9i5j8PMsT3AJ7IP23uvjQf0RatklJNZXGq2s8Gks6vtVqAIGGvOJdZ/mauDnvNT4w1QSNumckTX
	WF1VHLPQr06Mf8MiUpsTXf/U3Q7qdN8l5in9m6EBeImEvH6xg+vIbrc4TOBqwVPy3Fq/d6iunVr
	HLYcQbaUyPYaZWCiboTkB1LiXiQPBdWT2pZj26mejosMVj5VIqPHvaB1c4McXcYcV6YVFc1aw80
	XdLqb7SmksE2DEYvvD26vN8lMxdfmBZXC4MyzVW0e5XTBnx+fWqCUCrQkaOvsLzD6sSrL4I3BK5
	JbPAnZE7iIcaxST6Rn+REIn7XXunVIXpMraGTT1ZHMYkmlB6mEfNkOT8bc8WLQEL3WNuXMQgAak
	lT8guU8TLzusa8qwWX534T5Z1oTeSE3ExAtYZ+P5psYkQatSPhYAl3sbBe/jKv//Hg==
X-Received: by 2002:a17:90b:3ecd:b0:3bb:82b8:4225 with SMTP id 98e67ed59e1d1-3bbbb7e09f2mr16541794a91.50.1798528838270;
        Mon, 28 Dec 2026 23:20:38 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:37 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	Zhenghang Xiao <kipreyyy@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 5/5] xfrm: hold the VTI device during async crypto on input
Date: Tue, 29 Dec 2026 16:20:13 +0900
Message-ID: <20261229072014.142-6-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

VTI input stores a plain pointer to its tunnel in skb->cb. If the crypto
layer completes the packet asynchronously, the VTI device can be deleted
before xfrm_input_resume() calls vti_rcv_cb(), which then uses the freed
tunnel. The packets do not have to be valid, because the callback also
counts errors on the device:

  BUG: KASAN: slab-use-after-free in vti_rcv_cb+0x5f2/0x6a0
  Read of size 8 at addr ff11000006f249d8 by task kworker/2:1/45
   vti_rcv_cb+0x5f2/0x6a0
   xfrm4_rcv_cb+0x8c/0xd0
   xfrm_rcv_cb+0xa4/0x100
   xfrm_input+0x50f/0x6950
   cryptd_aead_crypt+0x326/0x6c0
   cryptd_queue_worker+0x109/0x1b0

Zhenghang Xiao reported this in May, with a patch that takes a reference in
vti_input() and puts it in vti_rcv_cb(). The review found that this can
leak the reference or put it twice, because xfrm_input() may drop a packet
without calling vti_rcv_cb(), and may call it a second time if it fails.

Take and put the reference in xfrm_input() instead, in the same places as
the one to skb->dev. In the drop path, put both only after the callback.

The fix and changelog were written, and the bug was reproduced, with the
help of an AI assistant (Claude). It was tested in QEMU on x86-64, on
mainline and 6.18.71. For IPv6, only traffic was tested.

Reported-by: Zhenghang Xiao <kipreyyy@gmail.com>
Closes: https://ratatoskr.run/netdev/2026/05/17030428/t
Fixes: df3893c176e9 ("vti: Update the ipv4 side to use it's own receive hook.")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_input.c | 49 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/net/xfrm/xfrm_input.c b/net/xfrm/xfrm_input.c
index 5ed87d51392..6021a518c47 100644
--- a/net/xfrm/xfrm_input.c
+++ b/net/xfrm/xfrm_input.c
@@ -459,6 +459,23 @@ static int xfrm_inner_mode_input(struct xfrm_state *x,
 	return -EOPNOTSUPP;
 }
 
+/* The VTI device that the packet belongs to, skb->cb points to its tunnel */
+static struct net_device *xfrm_input_tunnel_dev(const struct sk_buff *skb,
+						unsigned int family)
+{
+	switch (family) {
+	case AF_INET:
+		if (XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip4)
+			return XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip4->dev;
+		break;
+	case AF_INET6:
+		if (XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip6)
+			return XFRM_TUNNEL_SKB_CB(skb)->tunnel.ip6->dev;
+		break;
+	}
+	return NULL;
+}
+
 /* NOTE: encap_type - In addition to the normal (non-negative) values for
  * encap_type, a negative value of -1 or -2 can be used to resume/restart this
  * function after a previous invocation early terminated for async operation.
@@ -468,6 +485,7 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 	const struct xfrm_state_afinfo *afinfo;
 	struct net *net = dev_net(skb->dev);
 	struct net_device *dev = skb->dev;
+	struct net_device *tdev = NULL;
 	int err;
 	__be32 seq;
 	__be32 seq_hi;
@@ -487,6 +505,8 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 				      encap_type == UDP_ENCAP_ESPINUDP))) {
 		x = xfrm_input_state(skb);
 		xfrm_proto = x->type ? x->type->proto : nexthdr;
+		if (encap_type == -1)
+			tdev = xfrm_input_tunnel_dev(skb, x->props.family);
 
 		if (unlikely(x->km.state != XFRM_STATE_VALID)) {
 			if (x->km.state == XFRM_STATE_ACQ)
@@ -495,8 +515,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 				XFRM_INC_STATS(net,
 					       LINUX_MIB_XFRMINSTATEINVALID);
 
-			if (encap_type == -1)
+			if (encap_type == -1) {
+				dev_put(tdev);
 				dev_put(dev);
+			}
 			goto drop;
 		}
 
@@ -661,15 +683,20 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 
 		if (!crypto_done) {
 			spin_unlock(&x->lock);
+			tdev = xfrm_input_tunnel_dev(skb, family);
 			dev_hold(dev);
+			dev_hold(tdev);
 
 			nexthdr = x->type->input(x, skb);
 			if (nexthdr == -EINPROGRESS) {
-				if (async)
+				if (async) {
+					dev_put(tdev);
 					dev_put(dev);
+				}
 				return 0;
 			}
 
+			dev_put(tdev);
 			dev_put(dev);
 			spin_lock(&x->lock);
 		}
@@ -704,8 +731,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 
 		err = xfrm_inner_mode_input(x, skb);
 		if (err == -EINPROGRESS) {
-			if (async)
+			if (async) {
+				dev_put(tdev);
 				dev_put(dev);
+			}
 			return 0;
 		} else if (err) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMINSTATEMODEERROR);
@@ -747,8 +776,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			sp->olen = 0;
 		if (skb_valid_dst(skb))
 			skb_dst_drop(skb);
-		if (async)
+		if (async) {
+			dev_put(tdev);
 			dev_put(dev);
+		}
 		gro_cells_receive(&gro_cells, skb);
 		rcu_read_unlock();
 		return 0;
@@ -770,8 +801,10 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 			gro_cells_receive(&gro_cells, skb);
 		}
 
-		if (async)
+		if (async) {
+			dev_put(tdev);
 			dev_put(dev);
+		}
 		rcu_read_unlock();
 		return err;
 	}
@@ -779,10 +812,12 @@ int xfrm_input(struct sk_buff *skb, int nexthdr, __be32 spi, int encap_type)
 drop_unlock:
 	spin_unlock(&x->lock);
 drop:
-	if (async)
-		dev_put(dev);
 	xfrm_rcv_cb(skb, family, xfrm_proto, -1);
 	kfree_skb(skb);
+	if (async) {
+		dev_put(tdev);
+		dev_put(dev);
+	}
 	return 0;
 }
 EXPORT_SYMBOL(xfrm_input);
-- 
2.43.0

