Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790589;
	b=RaYp5ZW2k14SD8EBY5X1fyMqiShs3+f/OBXmwj8I700rbrcrDDXbbB9gl2YcpdhCkHAL
	 C1i26/O/sPetdzijqkhkiUvHbRcb7pIYq7xEIWDSJeVk4Fq64s6jUsYof7FQcZsMOBeG8
	 ddLLp3RdmkhA/2ybcUbc16Ah9ZXHq3ny1gNEnx52pxCJj1wIDRE4+gsglPhpONSX391RB
	 Av0DA1KH39AgquH2Uhv9J7cHaeLYFusBCH3ajfpCVqyR4aEN7AdcczDoRdvQn26R6PSy5
	 Us4105NARAAvRg7FZUrdWWWAmr9yEw3GL83vNwOYiEOEbBABjquM/CFmszFMvX596RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
	b=ubpUx7cJ1VXuhRrdzrapbF95evf2Cg67nZWuxrjosKWRrCA6VKMHQQNsZJZBmhR+djY8
	 2+NjC8Wd8lKqDO69fgdK1dNEtTC/vpeBM5CdrhuetBe6DyOtvZWmdph+Rd/NHXI/DNIdg
	 TpeQvRsOemhNVB7HopGV07RpsM0UkyrTcuy/DadNMY97la3tJpwFOLcmNWfsBX1eefyP1
	 g46SCZL6WYnqRRrGI3QWA0/zxBTg024W/ZR/LShS+fTm/dl35rlKPjNFhe+X0XLf10yGY
	 Ffv3DNdrrwyYepVFCZVEn5LAH12+qpOemUBa3VqIA0IsEmPfQ0NtCrGZzcEQFEN587w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJd9PqfC;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77DC2606A684
	for <ipsec@lists.linux.dev>; Fri,  1 Jan 2027 08:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77DC2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJd9PqfC
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c5c9ca2d73so6301633e87.2
        for <ipsec@lists.linux.dev>; Fri, 01 Jan 2027 00:03:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790587; x=1799395387; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
        b=TJd9PqfCpM3Aw1BQXBRvIdWqfiUljonbn2prSyJ30NQiFNIIU6wSYwakStOfhcURu+
         xxtanjudr5F91X+KAHdrtiC7taTEoU73XGgmTc5291MgLi5fqXx4ukibjQIJxTpYj7LF
         9vf7lBr9uDk87hx9OJcbZGp+hdZkSMIojSCmpmT9nCzw79DTaSZuu5KLKr5uwEN1TU2e
         WeV9Up70hCA0LIFvgoiIBwo4kQ+Pqgn+gLhdX1xGLZh4Vt82z6/sg65mnDexwLKTovli
         KQPixPwTDO6raR07aBN2FQISdX3cH4xUyHHPFfUX0Zh9bmV2AfTStaqTDzkdswq5GOg7
         Sjpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790587; x=1799395387;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ZLVyjXLwKNpyddeZTXry8hwHhaBPCmAalAfvJFFQyI=;
        b=nXHdCO3KWotgcL/Gyp1cM3Y36vWpG0V7AgIDKj6C3YQXT3GAhBB1FUTuhhY7OxHu/e
         hP8p6z6vfgiDflCDLmkHcWqOYEA/SAdZCt7myW1lw8zazu1cFkSq/6RECiqt9oHnwYEN
         egi6esaCbAZ4o3Ad4x2sDpRmMzrGpiPHswl47heTnRgbob1uKTiL0tmRCfNvmBOiKplk
         kj0GeRJ6dq8Nv3QnL/shcAapjFuAvchfmNKj19GQJHHtyPZ++qnuoaR65OHWBJyWH1MB
         OKeSEirmb/sSa2/SECJ8JIPUn1kEUwnHEp/pDrQCzGn/U8b7IJGlS0RK+Cq2EsLnAlKE
         eC2g==
X-Forwarded-Encrypted: i=1; AL+hErFEom/E4ahWErL4lFmsBtC25iYet2lXj6obMAdaV5nWFhHu1XlhP8tP7Os/1SdlJ5IyhYM7xg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWWIWJJdvrqZLLUo+CQjVIxx5hk+Qpc/xuX9BbesZvpNdI6B/N
	98pFr6JLnRS5ANDE6sejjA/Uh+RCoCP4cRYR0vxHPw090GdeZC/W1/vU
X-Gm-Gg: AZFdTZe1+xjtZG6Wf8BhgdCfWvhY3zAxSJSyuIrfJ9j146Qu8Mf24yUvAnsIVe+MxBr
	oyvcfyA8Zp9EoEprksvqFgnbSZZxmRp7H81adGgYlkbo3msjx6OV24qXBvdS9T1whQqUAso+KMx
	2HDZD8YOVZ8+Wqsie4pkOHEFmURWxfjGTy0LqztkXW5juGjGHnldvhqEGPcIIv5sLOiV1OUePSV
	IiCjmGK39Ni/vkmIgIp4WxK+gRd671oNwaMv7wv0/GcOs5Ao5RIEB/bHUGDnQ73me5eq7wQoEJT
	w5m/ZAzy8mVHr+fcZN8nYKUMMKTJV8FrJv563IPbfuDS2PVPaUR3DmNxlxRJ4x9jRKPchOIY+w8
	9OOh55kcwjcpFUFyNxlgg2QZZhBMirTodG93R+0IEcMgCCzn9MVMU3Cu7bD40c+FXIDZNstYHgM
	5lXTf8BFHDDtJiWPhS5in3dI/IuszeZWNo3ooBunovbH2dqfZC+DYKTuzNw6f3XQFnINMEAZNOz
	PZ2hm9q4PtxdMH+vYrG0RNclvyl5rhIyEaO5dypvpqTmBVJE8nbghJjXE57D59bAAcbcEqVZZ7s
	PjR8zoizEEgYn8EYcPlJfSKJ2m++rTHBQ7uoM/4W1RJCUY2seMw=
X-Received: by 2002:a05:6512:3f0f:b0:5c7:48dd:81aa with SMTP id 2adb3069b0e04-5c748dd856fmr3288206e87.50.1798790587340;
        Fri, 01 Jan 2027 00:03:07 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:03:06 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	Jeremy.Jean@oss.cyber.gouv.fr,
	edumazet@kernel.org
Subject: [PATCH 6.12.y v2] inet: frags: prevent acceptance of partially authenticated reassembly
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.578-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

[ Upstream commit 6fb4e32f2ce3234ae0c416872e911706a3484430 ]

A reassembled skb retains the secpath from its first fragment, which
makes it possible for the final policy check to accept bytes that were
not covered by the transform recorded on the skb. This can affect IPsec
tunnel traffic, including AH and ESP, and allow a packet to be accepted
even though only part of its payload was authenticated.

Reject a fragment when its secpath differs from the fragments already
in the queue, and keep overlap statistics limited to actual overlaps.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
[ jiawen: Adapt the inet fragment API and IPv6 statistics for 6.12. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
v2:
  Resend through git send-email after v1 arrived with wrapped
  patch lines. The diff and commit-message body are unchanged.
v1: https://lore.kernel.org/r/nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com

Backport validation: A 6.12.123 QEMU queue probe accepted mixed secpaths
before the fix and rejected them after it. No end-to-end IPsec policy
bypass was tested.

 include/net/inet_frag.h  |  1 +
 include/net/xfrm.h       | 17 +++++++++++++++++
 net/ipv4/inet_fragment.c |  5 +++++
 net/ipv4/ip_fragment.c   |  3 ++-
 net/ipv6/reassembly.c    |  5 +++--
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index 6aea2d1ac376..c1fb419a9cf0 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -173,6 +173,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OK	0
 #define IPFRAG_DUP	1
 #define IPFRAG_OVERLAP	2
+#define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4
 
 /* Max sum of the truesize of fragments in a queue. This keeps the sums
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 1c5bef6de4c7..1329c3148063 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1129,6 +1129,23 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }
 
+static inline bool
+secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
+{
+	const struct sec_path *sp1 = skb_sec_path(skb1);
+	const struct sec_path *sp2 = skb_sec_path(skb2);
+	int i;
+
+	if (!sp1 || !sp2)
+		return sp1 == sp2;
+	if (sp1->len != sp2->len)
+		return false;
+	for (i = 0; i < sp1->len; i++)
+		if (sp1->xvec[i] != sp2->xvec[i])
+			return false;
+	return true;
+}
+
 static inline int
 xfrm_addr_any(const xfrm_address_t *addr, unsigned short family)
 {
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index 8ecd70b4f20f..bce0b95befcd 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -24,6 +24,7 @@
 #include <net/inet_ecn.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
+#include <net/xfrm.h>
 
 #include "../core/sock_destructor.h"
 
@@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue *q, struct sk_buff *skb,
 {
 	struct sk_buff *last = q->fragments_tail;
 
+	/* The reassembled skb keeps the first fragment's secpath. */
+	if (last && !secpath_equal(last, skb))
+		return IPFRAG_MIXED_SECPATH;
+
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;
 
diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index 62c8bcbce628..eb592c055434 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct sk_buff *skb, int *refs)
 		err = -EINVAL;
 		goto err;
 	}
+	if (err == IPFRAG_OVERLAP)
+		__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 	err = -EINVAL;
-	__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 discard_qp:
 	inet_frag_kill(&qp->q, refs);
 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
index 34031424c978..8206be907f17 100644
--- a/net/ipv6/reassembly.c
+++ b/net/ipv6/reassembly.c
@@ -236,9 +236,10 @@ static int ip6_frag_queue(struct net *net,
 		err = -EINVAL;
 		goto err;
 	}
+	if (err == IPFRAG_OVERLAP)
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_REASM_OVERLAPS);
 	err = -EINVAL;
-	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
-			IPSTATS_MIB_REASM_OVERLAPS);
 discard_fq:
 	inet_frag_kill(&fq->q, refs);
 	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),

