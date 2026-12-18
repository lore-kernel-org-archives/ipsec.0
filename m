Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589367;
	b=1stqrotydRkeDEwbzxAGbwHz+q1KWDlNKaQ2Tmpm87G3JCRwP7Y+FuT0Z0yeNjtdXS4M
	 zzO2PuUIe58kJwtY7SObn8r+pW03GDO6J+5nXu83pid36rIAMNnIRFdGSkn8JY/lvVR5K
	 JOFC3abl4Iqzdb+ReiMWSKw4amuAAeDGIO97ciC3TrJoUIp9BB9fDqXzKzMAXlFZb6gHj
	 1nZhGb9hiZDi/wC+Y/hpmozh7IttBcTfR17TeJAJTFcbJ9FJFGVLla/3XD85kzJL/i5gQ
	 kRzZwXKYy9zxoTI4hxNyphRGZPJfN14qWKjjpAYfyaM7xyQUcxRmdw8+KXjh55wrEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
	b=rRh0FrpN4X9qm7TDrUVwm9HGqHpYwzbCvcGrMxJoBfobYqV7/YKDU3wHRyxkpU0mbQ3a
	 zqpCKwQVXAtG6gN2Rh8uSWX6un7aBC7ks6y7lajBjFAu//UxbUnP7VcBH0HioOSfn4W6I
	 sbEIWReVOiKAlgBzieLVj97peanGI8uLdW3tKf98f2jhwhZHYlqkZ/84IWCq0GpxeXIH5
	 1OWTxuoXPyXjERCl5sHM0LfbhYpYhdhIruu/QDFwu11XngWJdIGG5p8TtogcAT0oF45hE
	 V5cYiw6VGr0JKyMzmrboMwJIDDhBT0rziuc5XDYUVt3DwZVGbi7OcivKYCeODepjCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G2OP8VMK;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F79606A68A
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F79606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G2OP8VMK
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c93c3accdaso526873a12.0
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 02:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589365; x=1798194165; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=G2OP8VMKImDfUuFSmpmxyogu5ucdHZlsswhT7smDuS4gcW7q9eEK/0pcUv5neybvhl
         27qf8U8P6GkGBsvVz2lcClwgljJsLYquxrtcQZRJbmnvlnPx5QuP5FwdlD83yo40PV4d
         Na9ADce7ae/YfAcDIUjJP1732lINj6QCW+8viVNYIScKiOl34oBiHu9kCuCDqO54O6Eb
         Fb2l58qZwF8WC0DnQr3EnH0QFteAlhnFxY8Ts0xikOY8nqV4r2K+BHuNttSzmLSdOz1u
         y2o8jAKRWO0YuZ5PBOUAZB8BMrEWhNnXM5YgbLU8kBdhjQ1HC5bZAbJI1D8PIzBY8Y2S
         nSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589365; x=1798194165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=et3/5Qlcl6pa8+eVo5SYFi2d1Cesp+0HnsTZ2rR9AnI=;
        b=h0My4Qu4cQmObgiVWj48RtSvhYbcXDYMnkjHMm6KG5bvqEam1gGH0JLFlmFaz3B5yX
         PM50UeujFEZd2F2CmddjmjdGDXa+muYq6NdUELnPtTki2LFCjO1F6LAx/sGymO1NIRaM
         JdmRW8XfKgiyixzcPr1bwAfZlYplckHT4QJwjoSJ37COgyrDDBWCkJYaJ/sKNLidJ8Hw
         dvo2M/77IX+5+im0lUhd1DUUbSo8jLgBizLRGN/n4Fo/b3CucZGGO2pAgm4iglgu6fNd
         02U26LZYrJiOkGrEn5j0bls+sgMCX2+Xhgvk0f6vbf8i0QdLPx9DDgje2kqTmcKo69Td
         VsKA==
X-Forwarded-Encrypted: i=1; AL+hErEmLkzfc3n6HRty3LfV+7oJAnWtedhE5JIDNSfjvjG4yzxTcbgso/MzFX1Wi65q6kSLgYzFVQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEyi52nUrfyfeIwM1YmATqsw+QFrOvwUkIOPYfAHCTf4dTzsTTh
	EC+YOqw5nrwyqLCCIerZwAUauvXtFbX5hOoQCloYufUuXN6vBqUGxZVblb9YMcLesg==
X-Gm-Gg: AZFdTZfHA+KyWn6Ok2dgbZgc09LccbBDKA0b/yMAgSQyE98LHyJOX+GtXwy1ZcMRlCX
	6KKpRTEWTLozFFoZRBfHPT6TJko14TjfN3VOgi6ieytz6RY5tYplxXxzbyk3KbpYvNJnp06J9od
	XrbQOzEXVQu/rygmZAKSkwUTHqDIcVQuVcsK4nWr2vkSwfD8d3s3+8vkicHw8ky70IOxx92dnEH
	q3jx3epGo02cycoy4zlMmLpDh4udfQr8HYQGo21/p4+Q7302eNesg6QPVu4ct0RzNYJDWamjU5R
	xiouhj3wX7E9slxi82xMLxe+U69hzOyW3VmSj6fwnNYdc2dDB4YRwlbgeobmvkmvLmUaKBZPtSh
	LXEI8dJeOvXL37SXCfS8TSJHYx3yrvGzfab9CGixyT4LUssjfyTIqTSANupaHmifz4YDvyZ0dum
	WGGq130OUAKLTaDzSZw/SoZi53hImPJUFDMN+rTAqt3T+AYBJ3QMnLy3L/SbiQhilFcnI9p1jPo
	fyvbmqiRq4neXWnFomebA+838BQk3JiUPlDQjBFbEYsMyqdhb5+NJimNfvkLVsLTXCXqcgFfMzl
	W92g32hBhW9Ths5vRlyqaQhKIRtTB+Las8U+NXBds5EWLIRLbW+mi8xSeFsXe1GXUZ50cmTYq5d
	0YFe2g6ic1FbRNwX7+BtpDhtodpJXrbMLZT3fRJlfVhceup8p42a0JeyeoX/e7M7IWpVmhqcXzi
	KWQibkqC35W91pRleuYxB4egl34IINMgDsQjXCwDONcIk4M+P2AasurkWJSl+lAINandCyIgucW
	BPNukmxTH042NQ0FlLiVFc36zP4SxwSkQb3h4uUuF0ashdYo9IS2yNYgFtUP/aARY2mE0U1EXgl
	/yyppcKsvY/QD+D0Xp4AD/CNKrLfm7/YGVo=
X-Received: by 2002:a05:6402:13c7:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6cb352938fcmr2875544a12.10.1797589364949;
        Fri, 18 Dec 2026 02:22:44 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d8c37sm3810373a12.33.2026.12.18.02.22.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:43 -0800 (PST)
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
	ameryhung@gmail.com,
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
Subject: [PATCH net-next v8 1/3] xfrm: make the head private before the output path writes to it
Date: Fri, 18 Dec 2026 11:22:39 +0100
Message-ID: <20261218102241.3268842-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102241.3268842-1-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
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
every mode, family and transform of a bundle. Expand the head of the GSO
packet of the crypto offload path with xfrm_skb_check_space() before its
gso_type is changed, after the xfrm_output_gso() return, which segments
the packet and frees it; xfrm_output_one() then finds the room made and
does not expand the head a second time.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v8:
- Expand the head of the crypto offload GSO packet with
  xfrm_skb_check_space() instead of skb_header_unclone(), so that a
  header-cloned packet short of room is expanded once, not twice
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1d.
v7:
- Expand a header-cloned head in xfrm_skb_check_space(), before the mode
  and type outputs write to it; v6 uncloned only GSO packets of the
  crypto offload path, for their gso_type (Sashiko).
- Unclone that GSO packet after the xfrm_output_gso() return, not before
  it (Sashiko).
- Subject and message changed with the scope.
v6: https://lore.kernel.org/netdev/20261206165742.2696132-2-julius@bairaktaris.de/
v7: https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/
 net/xfrm/xfrm_output.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..fc3825b5500a4 100644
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
@@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
 
+			/*
+			 * The GSO type is in the shared info. Make the room
+			 * of the first transform as well, so that
+			 * xfrm_output_one() need not expand the head again.
+			 */
+			err = xfrm_skb_check_space(skb);
+			if (err)
+				goto error;
 			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
-- 
2.53.0

