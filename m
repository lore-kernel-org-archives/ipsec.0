Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092709;
	b=3kE2ltFmnrcG0ft2OhuMhuzHcYAfsK08axaXaEL2S6bIlun3IbA83O6rsM5uiat/BXx7
	 XfVb6zO8Qq3i2qbycdD7TpKuXqvVupZboFC7sh/1AvhkSXGlR9e7nmBmW7/CP33gNO1DU
	 kiC4N0Gk6XTh0wi++9xdGKTeUmFhlDyp+L/3tz+otlf+tnHm70+xtDaF2B5A1wEtOHx8N
	 X4IuJ8zhhGmp39sUVn2v9XqkJPFDb7+hqFkgL93ZuBu34SPlydlcua95aqfhwM+DHVS2Z
	 PDZh+XGjBsMvG0ZDsz+mDl7wWtJlR57e/31Lyv6d98aiCavX5xioTE2EykMQ1cpGXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
	b=eduKru+DOeHqxueGzTzEWcr+M+WEd/iOOHeG4yp+tkSdbzi0C3WbQfgahH/VjyMMzbCo
	 zdaP0K0NvWz+NtgLDKIjGzOrYTGjJyNyrorZgIusccBOe6n9CrNFhZp+JPo0DUUHQ+VZF
	 QmXxIbIEFMHjvCVn7/u/qzdF4ZcY1KTmc9fEPUZdLLIIY9lbV6okJIcwwrXx+tHBkYO3g
	 vzwF80sWBGFy5mKSMLOqthFxvKleWwO9a6+Bg2J1LO5rCTJ7Wq3BhvDVMFe7baDd8nwOo
	 j0wgPJ2Ynl+G1++SXoZEomQnKUYvhEWyrXjJDSrPhJiZXgdmmEhbLPgYQVAs+jyV8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Q7jPZfS5;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A8D1606A690
	for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 16:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A8D1606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Q7jPZfS5
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so2008293a12.0
        for <ipsec@lists.linux.dev>; Sat, 12 Dec 2026 08:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797092708; x=1797697508; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=Q7jPZfS5UzzpznuWJqJMkNbPoR/Ie5gRbreNg20YNmwTE/0LLTCObXFGhc+ZGnz3Is
         bYiQXQZ3ElkVFkyn4TbuzXKo17ZtFCBja7+xf8tVQhFR5fyo+vXfs2tvMwpYglQCfZSH
         i1ov7aOrCoSbTsDDVJYRKK3teF3V5l6WVvri6z/HvAXTnN/DA/plhPcfmOAFZQTX01xN
         NDnGj75V1srLdS5iN1I9LKaGSKLEkVHl1CurHbzMUxLzAH20DRP8QgpH9AiAVhJh6Fi9
         6bkYwhDesxRCNHczQVXXP+XVlEiMc2vlZ6mdzyPmQvYQjVN4zwbzgHUbZPD9NACMJGSs
         8WkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092708; x=1797697508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8vMVq7G1smSmEy+kl8cR1fIR2mE+iUabCmb+PfO60Y=;
        b=wv4BB98qh8ij74IDW6J3r8sak1Df92dKriTjv+oWmEFq3WYa81nCTuwoqHDTpKyKxi
         OVQfO+FJRhyvkF0MYBiouWTPN0aHKbzAqZlTD+HLtge77W6i9pliXS4c5fIT3JHP+vn7
         nKTBFeOTraN53MuQZ3VD+srJv9GUZSrKmjcF//QBLkF7wP7cNHmIdk69ySeILsKw0N5C
         nmf2F8EH0ABI0OcYxVErSVY/3PO0OXGeCxNQItE7425j1F0x02LDZIgCCXlvdAVCYmEc
         2zaKdntp/i2qdhI9D1nDLB8BWtvlQqvGChCTS9POX8hRSNoVc6eiS6YUHzpm9aTgj4TU
         U9Bg==
X-Forwarded-Encrypted: i=1; AL+hErFG3E58+icNaIcmzd9niI2qzSnVO9JVX395k3ONs5l0hyfX4ABrA7+1nwC0+Y3rpdWTg3+q3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0LKfiVPDMR0jYxrHaSXjqcDHorAIeEbqMpA0cKWLe5NildOSA
	jK9UOZZJU1zQaaZcWtth6jNsoI9YUIugIhKq2zAg/z7j1ZGpIMOsM7UgRqKAeBa+bQ==
X-Gm-Gg: AZFdTZdVvPu+46TZb+k+imv5W/SYP+toQ/mmXW2bre1hsn/R+YXdVJEYGhC+22U6mJ7
	NR/9HJ0hOE1LB7lkPx1jXlfsej2Zv7HDPOAdyDrjvjGlQiQTu6gdvoJZD3fltoK974nYBluY3Qg
	4XquSUKRBLWfmNMoR/8+htr/xH61xQwe2pUfvi4t4Ij7/2zWmZ0H/HF0El6Hy3ThLe+0ZWYXsJj
	8syzXXIWrV06aK80KsVelHx5rEKmPjy/PSawBChJUbA5v2O0zwXLQYxO+FeEOfgtb6U+GrPChif
	G7POw1PZR938/5tbx0utolddwH+90999fb+O6FJId3KauCDE027CIBQZ6dwoScSfZ+Ot/s7dRV1
	7vv/hZGIRJIIswqejJS/FOlrQVLOcvg99Wus/q0SvaMMOX3Ze6n++NRTBKnl6V7giBgNIluPnHf
	fx+FLXiV3r9FMQvrOj309OX7Guk12bfQWm76tJN/ZI86qS3n72G+va28ssznoo7p1rrdry0s/ft
	/Ve24pA+QeAEkXHs603p3aoCz20UHT2tWqUQTk8GJbxBajfqMSJg6WzQnSOLPgh+zH45dYBTks5
	aqWuASStsCwXA+dqY3oZb4z2C0yk5sPmrGTf1X/jr0+syjZckdypSSjgZ/JWO8Hk8DQKK83HS/k
	xaWRfPAB7LRt/R6t7RDdpeQ4ynURb87pCAvsMdjPZinlihPnp0DIMAxEFOOBSG/p93VVceA5uHa
	HSKvBmzUtfSH6nUfOoRDJzw08dwwoYrbV4ePpb1NoQS7hWCLBY66FfRblTgs+fXLKfhAL/RLK/l
	TapvEEGBxop520pigA3e4X4hCbvVboTAN8vCbPk+cDT5/AQ70VjJmLv3/vKjZX5EfIwDQc0B9Hq
	M3ElcA2oDms=
X-Received: by 2002:a05:6402:2792:b0:6bb:1309:f0b6 with SMTP id 4fb4d7f45d1cf-6c3c214d56cmr899889a12.1.1797092707514;
        Sat, 12 Dec 2026 08:25:07 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d883esm233190a12.37.2026.12.12.08.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:25:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	nhudson@akamai.com,
	mboone@akamai.com,
	izaiahsun@gmail.com,
	zirajs7@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v7 1/3] xfrm: make the head private before the output path writes to it
Date: Sat, 12 Dec 2026 17:24:59 +0100
Message-ID: <20261212162501.3576906-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212162501.3576906-1-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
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

xfrm_output_one() writes into the head of the packet it transforms: the
BEET mode output writes the new IP header over the start of the old one,
the transport mode output moves the IP header towards the head to make
room for ESP, and ESP writes its header behind it. xfrm_output() also
ORs SKB_GSO_ESP into the shared info of a GSO packet for crypto offload.
xfrm_skb_check_space() expands the head only when headroom or tailroom
is short, so a packet that arrives header-cloned is rewritten under its
clone.

An xfrm interface hands the packet it transmits to dst_output(), and a
packet socket on the interface has taken a clone of it in
dev_queue_xmit_nit() just before. A packet forwarded into the interface
keeps the headroom it arrived with, and when it is not CHECKSUM_PARTIAL
nothing unclones it on the way. With a BEET mode SA, a packet socket
without a ring then reads IPv4 and IPv6 headers that start with the
outer destination address and the ESP header.

Let xfrm_skb_check_space() expand a header-cloned head as well. It runs
before every mode output, type output and offload encapsulation, for
every mode, family and transform of a bundle. Unclone the GSO packet of
the crypto offload path before its gso_type is changed, after the
xfrm_output_gso() return, which segments the packet and frees it.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..318a4873bbe65 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 		- skb_headroom(skb);
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
-	if (nhead <= 0) {
-		if (ntail <= 0)
-			return 0;
+	if (nhead < 0)
 		nhead = 0;
-	} else if (ntail < 0)
+	if (ntail < 0)
 		ntail = 0;
+	/* The mode and type outputs write into the head: make it our own. */
+	if (!nhead && !ntail && !skb_header_cloned(skb))
+		return 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
 }
@@ -814,6 +815,10 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/* The GSO type is in the shared info */
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}

base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.53.0

