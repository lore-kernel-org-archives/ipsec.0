Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890368;
	b=P+85tlV/HiMowF7wD6Dbd+CGuV6tAo+BFten8EIwtCHjQGlr/NwJUKtwsvGtvQIn0Bu8
	 VHbTCeMpIdgqIRI+qfErFvV1q6Znn4PeoSk2sqoBkNnNpUqgIAZfPfLtAQayMMLSeUo3t
	 j5qSVia5JDzx8pEOZ4TDsY2La0jlmfndA+BvEriTpz1eoJuNaFuvbLAOUF7Z+cN2kxN+V
	 xttp06MNKIdc/OYjLuR6IRcU1bH2dJtFkgtNabUeVQS6pudyfWKkxWlMzzrNaUBzhFC2j
	 4221jN7CzCBFBrPjdAfoQXSuInQXcYJRUNwJslxPWxbVAF9sE1URcBsy2QFdHqte3gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
	b=Bb+L0vv06fIFyLXLI6JkJjucrKgDsS4V88Tm5jSP5cvomDBoGC4Ax/X1Qoskm6//kuA0
	 4sRgaY9S3Z4xZczGD25CZ9E2Z8eubv+DUfnPJdKB3beElw9NvWvNGX2VetktLn18Q5l8w
	 zLLC1v0hAjClUl46HvCeIAfP2gghkOFviGfBHMUsedgPnBV8i7itJ4ykI1OmGsKU8VxO3
	 rGCKBqQGtR6exaCZfnPYrQuDetrqFvvwRFKSM1LGW0XzGrOoPIdR5X0z9mKd2QuiCUiU5
	 LoT97wYcOb/W1H6Hmy/G/IP18KpVZJ7gGnGTCp4BHAKhFoX22HYSRJBd7VzdHQSXn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+xUfwxR;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB5E606A327
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 08:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U+xUfwxR
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b0d126f631so3068157b3.2
        for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890367; x=1797495167; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=U+xUfwxR0HtHPMDocGnV6j9K7gs1i+F4DdTJFmJ+ynydzyFTzxGI9mQgJstXq5ZgF/
         x3yfj9lEWUz1gBekknXj1EfjUev5NARtiwo1CXj8azKQujQSkh6jdpp6MenBZP8TSMuy
         1eoAo01Nn6Qrft266xAmRhrH+uWaEgIG/cwtEtxZ+4O3X9z07ULHX7YoHV1VmWAWMwoe
         vo2SzdFIR/xJfsbEAcZPygY4ubXwoFzvYv5Odo+hJH9MjPelTN5MDdXTjjPzMD5TI1+D
         Z9tjX5gP5mZTbVNp1/6Kr+nBE0/qr4t62hx+vnZwhvL/oAu8bPxLsrsBJT62BK+LfLrC
         594w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890367; x=1797495167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjsTLW6OtnuF6ayw97WeH72acL6Z6lp0K9JfUMdjc9U=;
        b=UZjXUDvHdxmQ3053aEzRw/1RU06TqVkWremZwBQaQGoxqAPtd/s0IpLuD0tG995AeE
         i0JBmX2dQj7gz3t05B8ypf1/n1JvaCDlq1NLVfC/2O/PbyRMXyuhlabU7H0UTyiNBmDR
         JLXSUMaBF0NO8pzLDj5lndxxIVS1o0XrSD8mTCInMDLkSMmgu6cpID1iG6op9qmndQop
         q3VfXwhqO6xf6F6jwhpn+CvmF3oJolU+lDmQyAgNnc1V09YZwtg5sdCzFBXCuJAcTHm2
         dIOObz5Fe02qj4b1u+u3R41RokAl1k7FssSJu/3PE0mSauLC6aR3R4OIPsSJH1Z29S2/
         fy8A==
X-Forwarded-Encrypted: i=1; AL+hErHIvSPpYLtxIYJbZw3uJoBNGwIGz8cnyFdnIUFQOvQs3ZAOwq5YblnN6xGDHz6fbSzVTwy36g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/ptSN76ExA/XQCMHz3paal/sAu8V4sCX3WYV+VM6yYl7AfBVsW
	GNqScbzv3jRlVEKpGdf40t9nx3j1sNL9zZ+mMWW9Q7i/UXEAV9sqaPPQ
X-Gm-Gg: AZFdTZfd3Wg9D8McefqIz57sH++LhS/bo8Hv8w5oxwWejftySuY/mWYPpcXgWmL68v9
	it5rEtkkGyHLIzmhV6awW6dUiX+Vh6iLa56wCgM7wmY9+RQj5CVPinSQgMVMwO5PhaIY8O4jAy1
	aKf3EcmZXNKxG9OovFn39bDcNG/e0Z4QobprPEykTPjiQtpFUadQQ8Tz8psSCfsQtiz/4Vb/i3Z
	y5/sAwUKfQjFV8ERBcjBzeSho/lKVWuXFPik5j29N9abTBMchlcvsxgF5jt+H5xOn4WoC6b3j2B
	GdYB2h/7n/5yHKFxsBEctsI2rWMVNNrIt0syUBRcGSNxk4BiSuBr5QEsLFuZjKEbMhvnvZu+9ok
	0gcym3povdt3sYiFLSFre+qwpjrM+M+4ufHTLCsvjCl5obdBl/56224BuPTCybFL1XZBflTCG2n
	QbxkHauCT/03DRPeAF79P5kDGSUOFsulD0RnowCWrmxZt4l7QGquKiLxDqEivEWJ8RHeGALy76O
	GjSayMs0TrnMHxuTOqlkwtdYpjxmsqvel56hGzRi66Gu9rTDY/c5dI0vvJGWnU/JNX+qdWAD8M5
	XCNS9Qf9gcyePgARV3YchR0GUFGXVdi7+X1X/7riFxmr3us9i4Kqn3jdW4zEP8N5w01ADQ/lzte
	5zO2hsNy8rYUlhKtRzd5FUnUfsbL3fAdB0+OKVcUGaypkEPqMVTmC1up8TBjT3RVqCRoh+yqA+P
	IhcFF3Q3xBBQ6Xca3a/WxpBHuiPp5JGULKk+oyrji/V38Q1f4PyLfEm2Q5mdMae2o2EXVniVRax
	MA1SMXBQJZKtBPPq7YdA7TDLydrQtaqNJXDAA==
X-Received: by 2002:a05:690c:6991:b0:8b3:90df:3952 with SMTP id 00721157ae682-8b735af2540mr22984027b3.30.1796890367215;
        Thu, 10 Dec 2026 00:12:47 -0800 (PST)
Received: from tokyo ([2601:c2:b00:663::c746])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d889sm21281797b3.8.2026.12.10.00.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:12:46 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Thu, 10 Dec 2026 03:12:07 -0500
Message-ID: <20261210081220.971668-1-atharva.a.vartak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When ESP encryption completes asynchronously, esp_output_done()
calls xfrm_dev_resume() which accesses skb->dev to pick a TX
queue and transmit.  No reference is held on the device while the
packet waits in the crypto layer, so if the device is unregistered
and freed before the crypto completion fires, xfrm_dev_resume()
uses a freed net_device.

This is reachable from an unprivileged user+net namespace using
software ESP states with asynchronous crypto (cryptd).  No offload
hardware is involved.

Fix this by taking a device reference with dev_hold() in
validate_xmit_xfrm() before calling the offload xmit that may go
async, and releasing it with dev_put() in xfrm_dev_resume() once
the device is no longer needed.  On synchronous completion or
error in validate_xmit_xfrm(), the reference is released
immediately.  On the error path in esp_output_done() (both IPv4
and IPv6) that frees the skb without calling xfrm_dev_resume(),
the reference is released before kfree_skb().  When
xfrm_dev_resume() re-queues the packet to xfrm_backlog because
the TX queue is busy, the reference is kept until the backlog
retry successfully transmits.

The receive side already handles this correctly: xfrm_input()
takes dev_hold() before the async decrypt call.

Fixes: f53c723902d1 ("net: Add asynchronous callbacks for xfrm on layer 2.")
Fixes: 95bff4b580e7 ("xfrm: Allow to use the layer2 IPsec GSO codepath for software crypto.")
Cc: stable@vger.kernel.org
Signed-off-by: Atharva Vartak <atharva.a.vartak@gmail.com>
---
 net/ipv4/esp4.c        | 1 +
 net/ipv6/esp6.c        | 1 +
 net/xfrm/xfrm_device.c | 8 ++++++++
 3 files changed, 10 insertions(+)

diff --git a/net/ipv4/esp4.c b/net/ipv4/esp4.c
index ae701561d9f1..e3b1dc584b1f 100644
--- a/net/ipv4/esp4.c
+++ b/net/ipv4/esp4.c
@@ -229,6 +229,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/ipv6/esp6.c b/net/ipv6/esp6.c
index d654f0f44238..ea31eed136a2 100644
--- a/net/ipv6/esp6.c
+++ b/net/ipv6/esp6.c
@@ -266,6 +266,7 @@ static void esp_output_done(void *data, int err)
 	if (xo && (xo->flags & XFRM_DEV_RESUME)) {
 		if (err) {
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
+			dev_put(skb->dev);
 			kfree_skb(skb);
 			return;
 		}
diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index f153bf695b9d..bc33fdba7561 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -179,15 +179,18 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xo->flags |= XFRM_DEV_RESUME;
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb, esp_features);
 		if (err) {
 			if (err == -EINPROGRESS)
 				return ERR_PTR(-EINPROGRESS);
 
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			kfree_skb(skb);
 			return NULL;
 		}
+		dev_put(dev);
 
 		skb_push(skb, skb->data - skb_mac_header(skb));
 
@@ -203,10 +206,13 @@ struct sk_buff *validate_xmit_xfrm(struct sk_buff *skb, netdev_features_t featur
 
 		xfrm_outer_mode_prep(x, skb2);
 
+		dev_hold(dev);
 		err = x->type_offload->xmit(x, skb2, esp_features);
 		if (!err) {
+			dev_put(dev);
 			skb2->next = nskb;
 		} else if (err != -EINPROGRESS) {
+			dev_put(dev);
 			XFRM_INC_STATS(xs_net(x), LINUX_MIB_XFRMOUTSTATEPROTOERROR);
 			skb2->next = nskb;
 			kfree_skb_list(skb2);
@@ -495,6 +501,8 @@ void xfrm_dev_resume(struct sk_buff *skb)
 		skb_queue_tail(&sd->xfrm_backlog, skb);
 		raise_softirq_irqoff(NET_TX_SOFTIRQ);
 		local_irq_restore(flags);
+	} else {
+		dev_put(dev);
 	}
 	rcu_read_unlock();
 }
-- 
2.56.1

