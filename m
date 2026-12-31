Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731414;
	b=dqRw/jzLBy2iIqTsgprZX3mgRvlv4aW5qxagURAo8rGaqN6tCpmGvZplDkhGeB/eUwSQ
	 R9D7OmpnSepypjOartL+aLm30Zyux/mBOkzL0XXtCW2d35MNhxGGrDnDBWMySYsV9UtJA
	 lqx1fvnaNtJgX15q/PiFTDl5H44Q6zFLgAieEfe3emQp9400M/BPrReE/lZ6bn27n80qn
	 avxmd/qiPiVgQZOAlvGrEVDKRwYryMDLJMw9tlus70bo4GNl92DyKoXblnMHPXjDzd9ej
	 OCJI0kMvNCjgoCUFWJj3fuK1KaQSurrxPRpVEClcT0Y5NvJGZOSM7CUDmi4rEfYNuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
	b=B/BFWGRqP6T1KX8wPVMXFAbEwIFzYVv6koLCi4AMyxYASenjEgx1Ub+AAxwWfFK8QQkA
	 HMefuv1MjHneNKxriSGwulAqJ/M9gwhRICNvY1CTtJ/v5Jhp9DM/4pVRF8sWSkeB9fE1u
	 Zf68kD/QBax41ESsmao2AyKLyVAKRy1ZtqBDbn8vop7BNUrsy4gGv27/W8yE5C2Uv3h1a
	 YDuAAc/yboPe4xKHJzu8g1+gZkPNEbvReCiFBNCQqQCTWfWVR7KsWOrtNY4MUmOQeL01A
	 XotpsxTVwX4XL+YRdZ1pllebQmfUflzhXZSAV7V2dnQdYxbI5OXG12oAR7a/Sri1THw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyhPxNv7;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD83606A683
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 15:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD83606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MyhPxNv7
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-926854129c9so29180656d6.0
        for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 07:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798731412; x=1799336212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
        b=MyhPxNv74ImpUgnE8PUsyTT83qR1vRRuX+vFQhLBbKJwgzAPZUs9N9R0a3M7cVXq7w
         dquF+X7V89cvWTCYLYtbEW/njeQ1cQfDOadm5OS+BXu8Q4ieRZOndYEqpacQN7tK/WD6
         QaBKeScqIcJvOMGYWTDhwPvQGSplGlnXl2mt1h5MdZoWtCzct5ai3Vg71Mgz8YRUOU8A
         OtzCD6t3SBAMwMPFaa6cnavR8s7BwZm14/vkGAlnZDTU7gUDpQrlWZw9zK2SXaAAFX04
         z0F6KShMOqTv4DMagu9/cUeuGczPXDVTD354yuyimBvzxC9BcXVR7NYX618NVk2BE9nI
         zCxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798731412; x=1799336212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUi8k1sRaeCFstTzBP78BcKbSIXRpxOGRTaUnAAVkOw=;
        b=AFcQnIFUBRYQ78SJsQ+TNgFpWQRFvv/imIKSYIVI5zIGMIm1UgCmFR+8/U0k4YZG4L
         x1aFwievFRKavWqZfvyYz+p9Y69niL5ART7Kw3Jd0hFhVTbAKt5JzF24+RQxla3Ua/2g
         Tsi2yG6TEDlX77kKgh1SF6fO/W9TEozIXtRyqkI6EZvVaoxXsqZc5+3VArSc+QNunx5y
         DEfO5DQbkAsGltwlMOGGEHNtph5msmWKMujU3Q1ylzvxNO8uuNAMAOQyum1JOOzpbbbR
         2fb8gRJSWHChRRdAy+Awl9Nyswsfj3mvY4FqyvOB7+/DRdjPxI+eQejb9v3SJ9meDaHb
         moEw==
X-Forwarded-Encrypted: i=1; AL+hErHKspUpNBXH29vm8vf3f9XWWLHP9UFzZXY1jilNNPKBS3y3lSlJiyQ//6mLS7T8WFCPRGNVXw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGZ2Y/5XaZoGuZlypdwDmzNJXNDSFE9iL4z3oiK989O6CbbI73J
	vD4DW8M9n3Rnc1M/US0Rxqa/SF1jyAm0E7rjSrsQodlg/pe9Mb6nCtI5
X-Gm-Gg: AZFdTZdE9zaWyQUHW8o7gSNuOFvyLoWXOUTEY7X1UHxKGC56M4LomQqQDJxxAD0vLX5
	0OyXxgQ8tEXxve9NOYFnOXWgD0xbBJDQMUX5vPMCM8RquJKq1MCqeUhON1RL1WEDiFnYpPSSfbA
	youdbK7SrasJCsrMKb1pxxwkQflde9SGJ2EEbNQGKaplSZ8vMiBYwwvTYZJlLw3LwRj7jblo12D
	lfDBu3VBx9qS5HatEM5MU/Ad2yQwC7HAU/7J9RSp0/mqyDo4+6qLbFhsFyXRpCIEr8q1WhrKfP/
	+thrEfSgKTIsSENKdHOiIFEz4Z0i6YM6EhmLSoWnhlzKSHFnTtbzBjbX599FvW2DUuPLVmdHxWB
	8PADIhs7s6U7niKwHHnSpPCdNLDFiACJpcb/w1CxbR3Za0X/qi19145mCCGaXvZHhy2W1xqD/7T
	XgKsaGRTjrfcpKw1MX/ftAJ10S5LD6ViiS0/x1wNTsJ6C7soVmc9U42a/qWmC0dqg9kBGLd12+E
	mPew/KojVAo84dcS1iKKHffI1xH1tOonDjZPg0VjInielLeY/l/Y2uVuGi1uH/05OS38DGgQEAz
	nTr9l4IUKcpioZtymIfIoZy0P7hXfUHGFY5GBURQLtHtkxXrzyIQlg==
X-Received: by 2002:a05:6214:19cb:b0:924:954b:a0a8 with SMTP id 6a1803df08f44-9249fd058f8mr556094886d6.47.1798731412071;
        Thu, 31 Dec 2026 07:36:52 -0800 (PST)
Received: from mac.lan ([154.22.168.166])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm234758486d6.31.2026.12.31.07.36.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 07:36:51 -0800 (PST)
From: Isaac Gounton <igounton@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH ipsec] xfrm: keep only per cpu states in the input state cache
Date: Thu, 31 Dec 2026 10:36:27 -0500
Message-ID: <20261231153627.53601-1-igounton@gmail.com>
X-Mailer: git-send-email 2.56.0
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

xfrm_input_state_lookup() walks a per cpu list of cached states before
it looks into the hash table. The list was added for per cpu SAs, but
every state that receives a packet is put on it and stays there until
it is deleted. With many SAs in use, each received packet walks a list
of all the states that its cpu has seen.

A Wi-Fi calling gateway (ePDG) under a load test with 9000 simulated
phones, six SAs each, and 3000 calls lost 3.5% of the voice packets on
7.4.0-rc4, before they reached the stack. Two of 16 cpus were at 100%
in softirq, the others were not. On a 7.0 distribution kernel, which
fails the same way, perf shows about 90% of the time of these two in
xfrm_input_state_lookup(). The same load on 6.1 lost nothing.

To reproduce, add N transport mode SAs from 127.0.0.1 to 127.0.0.1 and
time a raw socket that sends one ESP packet to each SPI in turn. The
packets fail the ICV check, after the lookup. Time for each packet on
7.4.0-rc4, x86, median of 3 to 5 runs:

      SAs      before       after
        1     1465 ns     1469 ns
      100     1545 ns     1549 ns
     1000     4017 ns     2152 ns
    10000   173229 ns     1645 ns
    50000   912791 ns     1875 ns

Only cache states that are bound to a cpu. All others go straight to
the hash table, as they did before the cache was added, and no longer
take xfrm_state_lock when their packets move to another cpu. A host
with many per cpu SAs still walks a long list.

Found in a load test and confirmed with the test above, both on an
unmodified kernel. With this patch the load test loses nothing, in 18000
call records, and iperf3 over a single SA is
unchanged, at 4.2 to 4.4 Gbit/s. A single SA with pcpu-num set still
works. selftests/net/xfrm_policy.sh passes.

An AI assistant (Claude) analysed the problem, wrote the patch and this
text, and ran the tests.

Fixes: 81a331a0e72d ("xfrm: Add an inbound percpu state cache.")
Cc: stable@vger.kernel.org
Signed-off-by: Isaac Gounton <igounton@gmail.com>
---
 net/xfrm/xfrm_state.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32..7b271aebd 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -1274,7 +1274,11 @@ struct xfrm_state *xfrm_input_state_lookup(struct net *net, u32 mark,
 	xfrm_hash_ptrs_get(net, &state_ptrs);
 
 	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
-	if (x) {
+	/*
+	 * The cache is a plain list: keep it to per cpu states. All others
+	 * are found faster in the hash table once there are many.
+	 */
+	if (x && x->pcpu_num != UINT_MAX) {
 		spin_lock(&net->xfrm.xfrm_state_lock);
 		if (x->km.state != XFRM_STATE_VALID) {
 			/*

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.43.0

