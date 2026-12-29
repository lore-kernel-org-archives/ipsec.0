Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528836;
	b=JEORbhGgsoLeHGsMt0ci5qOIxBUoUQiHyEVp33VkI0/Vc1xnRtvN+y0uhY8TQA5Z8tNE
	 HW5Kaz6AJIH50GMSwejNDc8aykJwdAn7PfPyuE7BicfRrf54XAVXZFK9eeXgXhAaDGEAr
	 1Ptmc8yhCuiT48i761SUQKZ/r0K6qwa8UDo3lOCye/HU9aqsSlHIM1oO0W9dGCieINe7S
	 lD/dYrFIFl2BEWM51H9bPe6WYzs9JTGbi8LUZ9o52eGnOdjUH2BILr8g0R+SSn4nWGEFm
	 pZWu6rgaJQkcNtjF/G4Ca7A+Scf7tsYD0GvrMGaNctWsSkLr7LkvXw5lNXRm7PIMNdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
	b=ME7wuWYtSk+CMqIZtRvm77gKVAI8JEQm7qRU3NqTC4MkacDLh4pJf2wHLkT28ApygPkS
	 H7yBpflWCHjOBOUTpmZyNJp6g/RfsFHdk032PdQ3I/UR49w1OCtXC/CAT0AAW+JCXmicQ
	 M/hLdTCiWU0D7rXuGxFKrlN7XNIlMdVF8dmnub9GWGcEpvkDeBto+jd2czc7QBwCAHCJz
	 oTHA1/L2Ni311Msoy7Ddu3dBFu7nuIzDcQSvqzS0A7HlZuJXWPGZgOFrw+N0xvNtZyGfC
	 b6RqSQjx7X2l8rUwSw0YNkFVwB8N2bqwsZyYy0nbFKebXFXZ4rv4fSMypUnFjZqzZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P713Vk1W;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D89606A31F
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 07:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D89606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P713Vk1W
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso1828869a12.3
        for <ipsec@lists.linux.dev>; Mon, 28 Dec 2026 23:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528835; x=1799133635; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
        b=P713Vk1W9ge5H/RAUQxhKXpLz+t3Vu6D/9glOqVEmtfcNo0V/OhbLAsHN/IUHTWqMu
         SggA0Ltgayeb3FlOo+ceHp9TZVpF89llL/ZG8myZWGE5UNnSPuntP7XB77mrofi8Wrr+
         rVm1a7ZTErE7pyIRgGnMV6uXnW/zdJbgBXdjUx12fCqcQkAzeYOtCwfFdB+zPND/TSbw
         ikbOTwN/SCXtX2R4lkku8jzYj5rRIRAWAnXK2VMDd8N3iHj8YVcLErPm7432A2Jspv8v
         Hr3HfUX5F3LwLAhibaFUyflvrTRyDiMjHLxX5HXoPxJFBLL09nX2IsDvjmIfWWgbjZdy
         G13w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528835; x=1799133635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V4uDrOjduv4v9efBMplDImn5KHAnNPHaj8MAqDXXS8g=;
        b=vWFoYT84KDs52cZRhbciPXSdN3ktM2LwPfzv/+h0CwcD1d4ViZ+zMuMFsPmnG0r75b
         TP/FrF6IwLNE1Q/LMKqq8A7e/oolIauL2EGJX540plFlP6B+DgQsAeta0usSWr+44Lqt
         eM3MCc4IkZAiO75Z5WNzvBKSEvZuIDtJJIBu5dgMlS9qd6HjR+3EwcX3raHVr9p+UwGU
         uZ9l3FDYPecPKzG+fKOTOEjwFZzuawbmWM7WUFZB1GxX6AtNh6PJXdacaEE6bt+sqdrZ
         lajjpb2ef3gwHZ3CwcTMCVqYp+z5B9XCFFWIwjGYujGXx+OWeelmCgV/dxbMU6EHcEUl
         cRoQ==
X-Forwarded-Encrypted: i=1; AL+hErH0gi4E5Wa7zcsSKd52iF+fwEiLsdWZANt1S7BAxxvm2IZTmL1lHV4TP25C6BIg53ive7htkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFP9kADWmAdLFVJeh7M265f6pLlG1oHan+uQd0kK7iKMhmax/QO
	Whgjhz9VWBheKxCYlrwdJFUxLrKDTKNpZhBpaUrC1oVRmuPt8IlcNVrp
X-Gm-Gg: AZFdTZctvhIZOIMmtXiMT/0zFc83d/0Mt0/BNE66D4JUF9sA9Tg7bhD2tKLC+J3UarG
	J6km1FS7r1eVc+asWbwpjjDf65b4md5tF0+s39B+XJirDmK982e+htK1880qJFgUIr9230/5kdW
	S8Vb/rtk8FvSuLuiySZZh78Nu8UbPUmZrHxzb2ZcfG0miEcO6mF9Zd7ZjeVpSFeSF1j/sE+xfHp
	+wgooMoEOKoD6mpxMI7mZe75MfD2jlXMH8+p1Q83Rg/9uQJ6rVOBnysx/d7/2lTYel0lt8VRIAW
	bopgdzd45HUabzn9YYofUvxR9VaXasyK6l5BBceLuAtUEJKs4N/tI8O1hmmYafl70dv7aH4AnDA
	zhazSpnD+gtoCs8h7jC80jv2RRWfWeik9SjU4HG1HsAVMxTLwCfFXJV27UXE5RkWSqUvJfDug/O
	CHle0S1ySTy+mNngAETLF2WF7vnibYVlQSbpvue7W3DLE2EnFpVEeA9k77+mieGRFDujy2C6Yp/
	jQRH9XocBTOzvnEcD8DjIHaz89PuapaV0j0vAV1ZrD7WWuC5H6feyxddNxdjsPDNFZSXcYWF+SC
	1/rw3ponsqMIujIqc+xfmodHLGFgiR0W08fZzXuFmgSbNhV5mosBWe2U1IhB9z0yzQ==
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr18621442a91.41.1798528834727;
        Mon, 28 Dec 2026 23:20:34 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:34 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH ipsec 4/5] xfrm: hold the netns and the input device during async crypto on output
Date: Tue, 29 Dec 2026 16:20:12 +0900
Message-ID: <20261229072014.142-5-sbfmt06@gmail.com>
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

When the crypto layer completes an output packet asynchronously,
xfrm_output_resume() goes on with the netns of the state and with skb->dev,
the device that the packet came from. Nothing holds them in the meantime
for a packet without a socket, for example a forwarded one.

If the netns exits before the crypto is done, already the release of the
dst uses the freed netns, because the dst_ops of xfrm are part of it. ESP
and AH, IPv4 and IPv6 are all affected:

  BUG: KASAN: slab-use-after-free in percpu_counter_add_batch+0x148/0x1a0
  Read of size 8 at addr ff11000006b0dee0 by task kworker/0:1/11
   percpu_counter_add_batch+0x148/0x1a0
   dst_release+0x113/0x190
   skb_dst_pop+0x146/0x1f0
   xfrm_output_resume+0xf7/0x5b40
   cryptd_aead_crypt+0x326/0x6c0
   cryptd_queue_worker+0x109/0x1b0

If only the device is deleted, ip_output() passes the freed net_device to
the POSTROUTING hooks as the input device.

Take references to both before the request is submitted, and put them at
the end of the completion callback. Do this only if the algorithm is
asynchronous, so that nothing changes for synchronous crypto. If the netns
is already going away, drop the packet.

The input side got the same treatment in commit 8045c0df98d4 ("xfrm: Fix
dev use-after-free in xfrm async resumption") and commit c16f74dc1d75
("xfrm: input: hold netns during deferred transport reinjection").

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. The IPComp part was only compiled.

Fixes: d7c7544c3d5f ("netns xfrm: deal with dst entries in netns")
Fixes: 28f8bfd1ac94 ("netfilter: Support iif matches in POSTROUTING")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 include/net/xfrm.h     | 23 +++++++++++++++++++++++
 net/ipv4/ah4.c         | 25 ++++++++++++++++++++++++-
 net/ipv4/esp4.c        | 34 +++++++++++++++++++++++++++++++++-
 net/ipv6/ah6.c         | 25 ++++++++++++++++++++++++-
 net/ipv6/esp6.c        | 34 +++++++++++++++++++++++++++++++++-
 net/xfrm/xfrm_ipcomp.c | 16 ++++++++++++++++
 6 files changed, 153 insertions(+), 4 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 571907e7d51..b24d2922273 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1838,6 +1838,29 @@ int xfrm_trans_queue(struct sk_buff *skb,
 		     int (*finish)(struct net *, struct sock *,
 				   struct sk_buff *));
 int xfrm_output_resume(struct sock *sk, struct sk_buff *skb, int err);
+
+/* xfrm_output_resume() uses the netns and the device that the packet came from.
+ * Nothing else keeps them while async crypto has the packet: hold them before
+ * the request is submitted, and put them when the completion callback is done
+ * or if the request does not return -EINPROGRESS.
+ */
+static inline bool xfrm_output_crypto_hold(struct net *net,
+					   struct net_device *dev)
+{
+	if (!maybe_get_net(net))
+		return false;
+
+	dev_hold(dev);
+	return true;
+}
+
+static inline void xfrm_output_crypto_put(struct net *net,
+					  struct net_device *dev)
+{
+	dev_put(dev);
+	put_net(net);
+}
+
 int xfrm_output(struct sock *sk, struct sk_buff *skb);
 int xfrm4_tunnel_check_size(struct sk_buff *skb);
 #if IS_ENABLED(CONFIG_IPV6)
diff --git a/net/ipv4/ah4.c b/net/ipv4/ah4.c
index 6fd642d2278..35431be512c 100644
--- a/net/ipv4/ah4.c
+++ b/net/ipv4/ah4.c
@@ -120,6 +120,8 @@ static void ah_output_done(void *data, int err)
 	struct iphdr *iph;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct iphdr *top_iph = ip_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -144,6 +146,27 @@ static void ah_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			    struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -238,7 +261,7 @@ static int ah_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph;
 
-	err = crypto_ahash_digest(req);
+	err = ah_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index 111bea0bd26..1263b81d210 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -211,8 +211,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -237,6 +239,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -245,6 +249,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -501,6 +507,32 @@ int esp_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 }
 EXPORT_SYMBOL_GPL(esp_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -597,7 +629,7 @@ int esp_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/ipv6/ah6.c b/net/ipv6/ah6.c
index ec9aba2bc6e..c32aa08bcab 100644
--- a/net/ipv6/ah6.c
+++ b/net/ipv6/ah6.c
@@ -320,6 +320,8 @@ static void ah6_output_done(void *data, int err)
 	u8 *icv;
 	struct sk_buff *skb = data;
 	struct xfrm_state *x = skb_dst(skb)->xfrm;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct ah_data *ahp = x->data;
 	struct ipv6hdr *top_iph = ipv6_hdr(skb);
 	struct ip_auth_hdr *ah = ip_auth_hdr(skb);
@@ -345,6 +347,27 @@ static void ah6_output_done(void *data, int err)
 
 	kfree(AH_SKB_CB(skb)->tmp);
 	xfrm_output_resume(skb_to_full_sk(skb), skb, err);
+	xfrm_output_crypto_put(net, dev);
+}
+
+static int ah6_output_digest(struct xfrm_state *x, struct sk_buff *skb,
+			     struct ahash_request *req)
+{
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	if (!ahash_is_async(crypto_ahash_reqtfm(req)))
+		return crypto_ahash_digest(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_ahash_digest(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
 }
 
 static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
@@ -451,7 +474,7 @@ static int ah6_output(struct xfrm_state *x, struct sk_buff *skb)
 
 	AH_SKB_CB(skb)->tmp = iph_base;
 
-	err = crypto_ahash_digest(req);
+	err = ah6_output_digest(x, skb, req);
 	if (err) {
 		if (err == -EINPROGRESS)
 			goto out;
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index b287c807b01..64f14f011be 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -246,8 +246,10 @@ static void esp_output_done(void *data, int err)
 {
 	struct sk_buff *skb = data;
 	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
 	void *tmp;
 	struct xfrm_state *x;
+	struct net *net;
 
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		struct sec_path *sp = skb_sec_path(skb);
@@ -274,6 +276,8 @@ static void esp_output_done(void *data, int err)
 		secpath_reset(skb);
 		xfrm_dev_resume(skb);
 	} else {
+		net = xs_net(x);
+
 		if (!err &&
 		    x->encap && x->encap->encap_type == TCP_ENCAP_ESPINTCP) {
 			err = esp_output_tail_tcp(x, skb);
@@ -282,6 +286,8 @@ static void esp_output_done(void *data, int err)
 		} else {
 			xfrm_output_resume(skb_to_full_sk(skb), skb, err);
 		}
+
+		xfrm_output_crypto_put(net, dev);
 	}
 }
 
@@ -533,6 +539,32 @@ int esp6_output_head(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 }
 EXPORT_SYMBOL_GPL(esp6_output_head);
 
+static int esp_output_encrypt(struct xfrm_state *x, struct sk_buff *skb,
+			      struct aead_request *req)
+{
+	struct crypto_aead *aead = crypto_aead_reqtfm(req);
+	struct xfrm_offload *xo = xfrm_offload(skb);
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
+	int err;
+
+	/* esp_output_done() passes these packets to xfrm_dev_resume() */
+	if (xo && (xo->flags & XFRM_DEV_RESUME))
+		return crypto_aead_encrypt(req);
+
+	if (!crypto_tfm_is_async(crypto_aead_tfm(aead)))
+		return crypto_aead_encrypt(req);
+
+	if (!xfrm_output_crypto_hold(net, dev))
+		return -ENETDOWN;
+
+	err = crypto_aead_encrypt(req);
+	if (err != -EINPROGRESS)
+		xfrm_output_crypto_put(net, dev);
+
+	return err;
+}
+
 int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info *esp)
 {
 	u8 *iv;
@@ -629,7 +661,7 @@ int esp6_output_tail(struct xfrm_state *x, struct sk_buff *skb, struct esp_info
 	       min(ivlen, 8));
 
 	ESP_SKB_CB(skb)->tmp = tmp;
-	err = crypto_aead_encrypt(req);
+	err = esp_output_encrypt(x, skb, req);
 
 	switch (err) {
 	case -EINPROGRESS:
diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index c2cc88c8c36..c84d71a86f0 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -264,19 +264,26 @@ static void ipcomp_output_done(void *data, int err)
 {
 	struct ipcomp_req_extra *extra;
 	struct sk_buff *skb = data;
+	struct net_device *dev = skb->dev;
 	struct acomp_req *req;
+	struct net *net;
 
 	req = ipcomp_cb(skb)->req;
 	extra = acomp_request_extra(req);
+	net = xs_net(extra->x);
 
 	xfrm_output_resume(skb_to_full_sk(skb), skb,
 			   ipcomp_output_done2(extra->x, skb, err));
+	xfrm_output_crypto_put(net, dev);
 }
 
 static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 {
 	struct ip_comp_hdr *ipch __maybe_unused;
+	struct net_device *dev = skb->dev;
+	struct net *net = xs_net(x);
 	struct acomp_req *req;
+	bool async;
 	int err;
 
 	req = ipcomp_setup_req(x, skb, sizeof(*ipch),
@@ -286,9 +293,18 @@ static int ipcomp_compress(struct xfrm_state *x, struct sk_buff *skb)
 		goto out;
 
 	acomp_request_set_callback(req, 0, ipcomp_output_done, skb);
+
+	async = acomp_is_async(crypto_acomp_reqtfm(req));
+	if (async && !xfrm_output_crypto_hold(net, dev)) {
+		err = -ENETDOWN;
+		goto out;
+	}
+
 	err = crypto_acomp_compress(req);
 	if (err == -EINPROGRESS)
 		return err;
+	if (async)
+		xfrm_output_crypto_put(net, dev);
 
 out:
 	return ipcomp_output_done2(x, skb, err);
-- 
2.43.0

