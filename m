Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573157;
	b=FefbxRgewII5WWtZ6KMiRaWbeKEbhI1nlCDb8kgCfyKf5ePaC1kTztublDa7wz1wC1/d
	 DhsvcixKMUKeqYNZTAV/gBC0CnxUpfiy+0QXPmORZuTdJFQc23ldp+EKWCylDqoU/VtKH
	 Dv49ensvT93fjPbx/HYx+mbnAQxHbtWfjaOvifMT9USihkepQToqDP4ucAvWOjuLWFmxx
	 te+ISXEOO/z5cNBeuHPxP0xGBsrSY47Qo5JBX/xCwYFrrTUu4PKxyj0qoKGJ0yy8B8eRB
	 TnTLz3PzWmfFT2wfLbRF+e5EiTO6+vSRoIdwKk0267ZWdMuf33TxPfYw6Fsx8VLZj2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
	b=JSs+susLHaE1EBmB4jnANV85ibD/FoTwBJHJMPCkbf7qfe4Uc0bcBm/3Sv2XgW07mQnS
	 DvKsbTw8uXWuscCTc/a/tkU4LCcDdmZVrydlS5gT0Ko6AUkgJt6oxmlXIkHqXP/9Mxx9U
	 1ZIE+pxNjL6wLcJEhNa+UQ0PxoGhu6qJ2l/wAknIJfw5ETPfbg2ks7xBfDPI3cQ+KTrHn
	 Qp13UP02PpehDsjkQvmVKJa9s8D07/dnN8i5hxghf4yfy18xkK2FlgczDq7rT4G6VlLL0
	 DGpV457yaWkSyiDZW090mD+CqjGNdwkEAVUo1N5AmaMU3Z0uUlMoT6BgWRZmid+Zktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=NWuQkUco;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3B1606A68C
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 19:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A3B1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=NWuQkUco
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92106d5371dso90654756d6.1
        for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 11:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573155; x=1799177955; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=NWuQkUcoki3yZl48+RJbQGWmuGEPTtJfMP812L3CnwHCWhk/HQSheiFgEsjY3Mi/dK
         c2CH0XIgQzFUfOG5WVSLX6mLD3VRjMyYvjP2kqluByZiAKBGUDA6LsDv6jC8hCg1DVTA
         sm45tJsyGYDAyjeKPos963JIU/Fm5vvez6aJjvhT7NZSO+aKNo8f+GCaMrd1hI9eJ1Ri
         M+CxJrJD6Hl2YaUOkvNlcIh156ziZNhzjTLNKID5V1pUXoU2C/RYVCTaNTkm+M5MNYP9
         UikYwm7CJEKvCnmhBeZ0xOgYlHUMfYKJTtbUNsnwykrBqsbeMxBFOfhD7F5pieo8qz0h
         Estw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573155; x=1799177955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soQUniZ7SnswCLOFKdMKXppL7ED0R73bcEB8gmpja58=;
        b=jZ9udqxpdT+DF3EKh+smgQ4L69Gx545+eQwcazk4VLfv29QoeFkaKDIl6g0vuukT/m
         rfg/ZlP7KYmgSMl1MuRvyK8JcRMMBNfalw0Ul7jSur4t61+Tchg4fQ8TGwYq+355im1I
         FpN4M9ikV5s+/WMKG84wryE1h9uGRCvg3D7CfMKPPnHyfO0hdupVys0yTP8mfVe8fZx/
         hLlYA7GWAUrDML4uj/Q6pcONvpSDn8Ht+PMUosgVgSR+MSW72vt2bpM2lrbByXZ3VIvh
         deXMlZhtx0nyK85c4/LWRgKuZa208FwgaN6j93oldWwyPZ/g3GdSQiuTS26v7vV43ILI
         pW0Q==
X-Forwarded-Encrypted: i=1; AL+hErF7JMnU4FwfUFMHpCK6LAmHEivMI5fQ4Lk1uZlLe0NoNoafSo9yZjIysPj8n1tVBa0kjrn30A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXo9jcKU7bjusOYGWb3I/LzHpX4Gs1afYFkdz8J8KDXSs0s4g+
	fJivoBlR69h6LeDC5v6O4Nz9cVs+AR+WwqkZ2B+1ilEtuMhAWUZl0RAerSrLm8tug7s=
X-Gm-Gg: AZFdTZexhvPss9bdB4Ddt+rR+AgXK9CPfe6e/hjdDg+jnKwPAiB5g0t7Yz/4Y3jiTNO
	yoaS8sQrstFT3QnvV4Hx9enSmuUgBpKTKpwcDlFb1a00Q1wLcg8D8HCSjT5lGR+m9qwKBmLnHpd
	J7qRO9N7kBMNg+SA0lMYIMennUQxwzF8pYDoDXnV9ZpKMkBiC0Bb8J8vS6lvIZgO+NeXznUAURR
	qD7XjL1o7lMjlvVSMvPqtOiFn6pyreO5IDb45v3pmvGL6IEqOZ7v2mqX9wf4uyQSpEDQkOhWWId
	QOiiqmMD7fNI4DWjfOHu8NKSdLpaigV0bdK3hdDnR+s9j/BCP7urvuyJ5wJJlUerMRLoqmu2V/K
	di5n55bzEp9a4BTbTehsNCD/Z2HYNQEGTgC+S01C7AWkQoghbU81hOWCg+003ROI2iRPur1nEIW
	2WufRNU+W0iKKAPvW+UpfWwiu4Hfi7wabONFnGPb5mMBzLIIF+Yj7fU3S1Cd2+wdlV5WzbLpgjU
	5DLVK7zqLXswSaoFSnpnlRGQF0sw/g7kLaSbgttMMUJ3FtqxaFS79Qdx7c6XBa96Iead9szND3y
	lCvEEe45e6HzkM9PIqSittdLNwOU4mvtUa1EMxBMRjUlMT+h39DS2Rn6nLPTdBjBeNy6/c3KIOq
	G1793IRVOY9H1/RA27OGdJM5OLQngv+2C/KlpDdszVRxb9Q==
X-Received: by 2002:a05:6214:20ef:b0:924:7d82:f1a2 with SMTP id 6a1803df08f44-9249fe0246fmr421480556d6.19.1798573155065;
        Tue, 29 Dec 2026 11:39:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm261883366d6.40.2026.12.29.11.39.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:14 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec] xfrm: espintcp: avoid blocking when flushing pending IKE data
Date: Tue, 29 Dec 2026 14:39:13 -0500
Message-ID: <20261229193913.71776-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

espintcp_push_skb() flushes a pending IKE message with flags 0 while the
TCP socket spinlock is held. If the send buffer is full,
sk_stream_wait_memory() calls release_sock() and deadlocks on that lock.
Pass MSG_DONTWAIT to that flush. If the message still can't be sent, the
ESP packet is dropped with -ENOBUFS.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline a79543c10b20, arm64 QEMU, KASAN, DEBUG_ATOMIC_SLEEP,
SO_SNDBUF=65536: a stalled peer gave an RCU stall, none with this patch.
A reproducer is available on request.

 net/xfrm/espintcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/espintcp.c b/net/xfrm/espintcp.c
index 8412dc8eeed7..ab1c4a733d8e 100644
--- a/net/xfrm/espintcp.c
+++ b/net/xfrm/espintcp.c
@@ -292,7 +292,7 @@ int espintcp_push_skb(struct sock *sk, struct sk_buff *skb)
 	offset = skb_transport_offset(skb);
 	len = skb->len - offset;
 
-	espintcp_push_msgs(sk, 0);
+	espintcp_push_msgs(sk, MSG_DONTWAIT);
 
 	if (emsg->len) {
 		kfree_skb(skb);
-- 
2.53.0

