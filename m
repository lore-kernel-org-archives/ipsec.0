Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748948;
	b=VNy9vcg/01H7wyW+VYFZWmt16wQHxS8gKQ5aFijhm0O5rlUGBRqiAgD2FNA21V+PHnhR
	 E27dwg2MdHskTXrvtwAHapxlnv3aBs5vSR+Pbq0OJbpFQKLJYrHV3i59A3IZaEfWdD34P
	 6dpzJ/iCOX8/95umdgF1ajC8tggNU9cDLHpjY5SbxXajFPwniRFhL9PDfri9MFR9PMa1Q
	 bDQoQFfdRJMlyX3wjVgpRCQv3I+0n8US2sGsw1Umauj+nEFcmT7sb8bT97lzO5UvmNfbT
	 hlMugHy5vcqRlOelrX7H7jsptJWNrRBK6ujqhUc73MoRhTMC4F6Bo6n8AMFRZPqmkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
	b=fajQLyC3oykr7OcROhjnFu2iUxoo5FH7m6eeWNK1hlQIfiAhLxgLCJfRFquzzlAmH65b
	 DgD3YHokhUdXSH1Ea3IiTOM14IgL3/FCcpFS5bgtVO8sRZIxNUgoej+WV4ySJQX7StWNe
	 j2gzJaGrYqpCGACegXaAMQi+mg2+N9B8exfu8kLTAXae7cZoprWqf206aRZhwAbCqrAYz
	 2QPCAY89S37rKfAgKK4NSLDWBSU+pt9p7RJDfFCYM6GH2Uc8s4U4NDNZN1XtCYU5ibdCy
	 IYcRpGg5e8IeS/pMR9adura5kJTm8uIP50ld4n45GX381UgaRY7JesvVI8uKxU2mVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQkn8GV;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209F9606A683
	for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 20:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaQkn8GV
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so9890423eec.1
        for <ipsec@lists.linux.dev>; Thu, 31 Dec 2026 12:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748946; x=1799353746; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=QaQkn8GVKF6DR5N1VYVHUNQiwZt8FyqtIN4X6IO4LYR7xUU4PPrx3BQKGcMt4ikb0y
         6JZvosUHNB13avoqtzMP3z/sueUyzdandZzKIMxKNsGepA81Q0VoDUSVNOLhjYP1P6qq
         66SVUnK3vVv5qfJDqCDFXbB/QZUk7zmzf9HbNdB0eBA+4c+5uSM8DfX32B5nvdDkPDFl
         +ZGi7EJF0e98/oqP/sqAu2ikeHweLr6DT7mZZpqFWqodVJe8N6h+nSc6khKMWhA2td9H
         g32RZDjkULExxOv41p6SI5LIc/rKj+DyyAmXqJTRn3iTFEFbUGEVTLzZlpCFTW+a8jjp
         EuUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748946; x=1799353746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+ZdcIqugwlH+spcY4wPgxX763IZ1ESZdM2SZi88bdg=;
        b=aFh55EDH2J57KgVrgZD/iFT/pRy8GmcwIqkXuIsvU9QXg5XB85iuiNoGX2XMvkp9z4
         DsWYQY7lglDZgpWR8bE40WAA8NNK7gWXv83iw8gYou4dFnkCKdRRo7VB7rZAP0H1sxNG
         PdkK8eJx0MZ1LVruzkIx7t2H2Ow3fy3zeiYbLHn3Z5jmmoVLjRtxZbNuRzK8i0M/dnPc
         Ku77ST7fDG38EQEVu6pKOgY5ylg6E8zQr118pkWVIBMnNaKFJER0E5cziGt12+8XPukb
         5Ix+19xlStRVS7OXNF7cPwTDp+LQsIu8jgXBWdpSqtzUnlrrg7kJVAQskbvx4GbR5J/4
         wqhw==
X-Forwarded-Encrypted: i=1; AL+hErHd3q0yL9zfofqVlvL24P64bH+18SNphAR2QH1In0rWX2YkNODoWM7qaKrRsk+avCOmQOox+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGxUqC+eiRxb6DtMpPkA76TocMtmchF8k1MVzEhUhV+KCX493e
	dnTSf2WVLk1CYbg2EvJBRoZnjIklwdD9eXfvIndWhqI/TO6BLR7FH/iI
X-Gm-Gg: AZFdTZf2Ex04FNhmqfn9kcfUqG1QHSdOJCltVDQwMRdNfL2dqh9F8dLIHl6aH3U0bxQ
	BaQdEK9U9fZ7haBPuJD4X6p4shmJ2OCjMG1x5TXf6lu6N3BESk/KtZhE43erLG+5uWL3/9sGTCJ
	jckRttwksdx2/jy7mM92KARPJ5bU7eOMEkKc8+W9iTTIqoxbpUlCX1qLYARuqMKU2Plz6fAmqKT
	g+Qa+WNpiDdG+NKA6iCr644m1GOXFpDSpDHDM+47BtOjm0Mf1l2aBVEoI6OBTlFVFGSMhICzvaL
	xebXHyRJiozVxg6aoEM3ST+Qhq8sWcnxMHphpkyXGQqz9gE96teYuRashaTUAxdU6B6NRcDwyFc
	7ke2ypthRgNV+wkWPPvt7HOmBhUTvmFx862VYq7S7Eq5aPkPYNQW00yeE3GrahzasSAhwmQ1Eby
	3scqS+UNIwRyc+rjdlhg8BgwTb893mmy3GYbxiD7G7mxa0dkQ6CV0OslvO42WJCKefTlUPvgLIM
	Aw7McGa4s8+sY1LgtOOqJaqmGyhXB4GUDXNk53KfTIHF+dUHAV1ght10+3TeMe2b5EM0MuGR+PA
	1GxmvKoGHFiR+fgENVhwrM9ECiEDb145ubc=
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr43145420eec.28.1798748946046;
        Thu, 31 Dec 2026 12:29:06 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm67556246eec.26.2026.12.31.12.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:05 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] xfrm: policy: keep held skb alive across xfrm_lookup()
Date: Fri,  1 Jan 2027 04:28:59 +0800
Message-ID: <20261231202859.3225436-1-0xbeac@gmail.com>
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

xfrm_policy_queue_process() peeks the first skb from the policy hold queue,
takes its dst and socket, drops the queue lock and passes the socket to
xfrm_lookup().  A concurrent policy deletion calls xfrm_policy_kill(),
which uses asynchronous timer_delete() and purges the hold queue, freeing
the skb and its socket before xfrm_lookup() uses the socket.

Take a reference on the held skb before dropping the queue lock and drop
it after xfrm_lookup() returns.  This keeps both dst and skb->sk alive for
the duration of the lookup.

Fixes: a0073fe18e71 ("xfrm: Add a state resolution packet queue")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 net/xfrm/xfrm_policy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index d2e938d..fc2389f 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -2915,6 +2915,11 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 		spin_unlock(&pq->hold_queue.lock);
 		goto out;
 	}
+	/* Keep the skb (and thus dst and skb->sk) alive across the unlocked
+	 * xfrm_lookup() call in case the policy is killed and its hold_queue
+	 * purged concurrently.
+	 */
+	skb_get(skb);
 	dst = skb_dst(skb);
 	sk = skb->sk;
 
@@ -2927,6 +2932,7 @@ static void xfrm_policy_queue_process(struct timer_list *t)
 
 	dst_hold(xfrm_dst_path(dst));
 	dst = xfrm_lookup(net, xfrm_dst_path(dst), &fl, sk, XFRM_LOOKUP_QUEUE);
+	kfree_skb(skb);
 	if (IS_ERR(dst))
 		goto purge_queue;
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

