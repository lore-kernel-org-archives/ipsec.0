Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729643;
	b=vmFUbQ9E+kOk86fDbRb+GMD18sIf5aQ0xiR22xe/WKkbWnn4c+anj/vvdMfbe2/7cNf1
	 DSemrGaDIu35ymAFHZo4dOGmfftzt905rueQPsSRcPrvu8ufN6zoL/D/h9HfhqlXggRIs
	 0RvxRvnxIr/bjayZkREkEhJ0049Mt811E1U9QuL9AN+Po21k9k1K3XGPG7ST0yH9mD0TI
	 Q9FWPIz+scnrTDBwCWUJ5+i2CXW85LzsIIniEkjw57e3k6a07MtSMGDMkPSARhsPfEC7k
	 TNgGT+p8h9BijTVwTzzgBFfzCNhJFJAwHtFAJ9P58/oAuDZCKhKMSYxAtRsF4FFWOhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
	b=LXeWD/T4xK5HreGQoOwAbokd+AZ5ySBCj4KfUtQEld2mnCX6xDm9GNo8YVg1GJwxZS1v
	 kdf03v7gtda0o1PkntalyL9FxKN3+v/rkFCkM8mWY8IZhVltgj3AXCz53TQ1tkrjbPmeU
	 gVSuuKffU9erwivto7coiYiC3pwNuHz9c6tZ8hGF4OTjx7ZbTNcRgfhnMnT9WDRK993xv
	 +Xi2H5e9BDNkFcjioVS3grRtMnZj9bSJoVk1Vz6DQrMQqy4XCSExwgZfh8muY/fJQpY4h
	 5rL6yQvIFYo6tQF9icMdsGE0rGtEjmjnoFW2bUaw9SDHQ4u0Z8TyrJSoPmtSbAtg0pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDLALuGe;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7859606A332
	for <ipsec@lists.linux.dev>; Sun, 20 Dec 2026 01:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7859606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDLALuGe
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7869612eec.0
        for <ipsec@lists.linux.dev>; Sat, 19 Dec 2026 17:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797729642; x=1798334442; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=DDLALuGeT7WxGhXfPiRDGGKsJ8x5IRfLMwXM0yyNsyHQxAnORCkzZW3ravyPmKlo3C
         csXwa5CerylMp6ccWjrc89GO5XFrFiEUBX/4+aIcMDrsGvATSmC7sjAKVahl5p4/p/Nm
         fFsi357mg23WVvelpgmw2WZnf1C1nDVBHVz2Jh/Se8kCpsl4jjN9pLjudCYooHv1jGQm
         xrTbg1jFReoTjU08lx/u36iTTWx2PCi4gxgK8nvFgOU+7ja0VKzx0RZnRMfRevyohAc2
         TMB1SD7+KF7z0xQHKuD2BcZE1YwbDemXa1FLluDOa3JDb9sF+ksXUqWZCuvaJYMllCmc
         bGag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797729642; x=1798334442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3469XUjhd2pRLQjXq9tkDUXZvHEtIadPNlVXR9kFJSQ=;
        b=p/xMv2Z8rWX/im+PvIp8hzp7joHXIGFCJMjaj6g+8gv1GAfuXFXbyRdTkY5v5Qz699
         HPhPoGjEtiXrYrkhZPwKkCOJpM3YIKHYQ4HyYChqxXYFA1bmaxQiCGWwWoOirr7I63/v
         G3HtJSMnQJyVPLPec0zR2OE9JEjajAYZueA8vnIVCGC/JUBKfek5l2DzNiJrsYDhaWvC
         DNTYX7aUddX/yL/oh1byYJH7cN1DKnTqPc84SrKdJ0U633BKoPnlSpdCN2NouNfDgF9Z
         bja/eJJvKVtCqhzOs0X9VKJuYx7D46xiNRb5L1NSzDU25oFFjb6gHkqnVGvPSnWR7lvn
         ardw==
X-Forwarded-Encrypted: i=1; AL+hErF/uInoNZ5rYY79P2fTemwz1DdbHnYmD7R53oEbo4+ThFNWOWVtX7MFohq5D+wM1fAeOuY9BA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEWcocLb1r2v/JRBbpYaErBNjfSc+dFjHMfHnOuw+h/0XB/wNhg
	QxhhEfYsd6QPdssrjJy84agR1MkC9w2jYYuu25t8Hd3ulWeZdNZKlLWS
X-Gm-Gg: AZFdTZe+5Ui7imm2XdIiL3YXt5Z9FMweqGh9Nxm2HASeW/1qqybrX+l+pEp7COSNXAg
	woR6ilOPRui0JPMjZmkZnjDd2fcSI4BA+duEOKDxepuqm7aLufZivQJJcZBN+LfIvjK3KuvqTh9
	MossR7Cuuc435DjUCb+SVeqryDHLd8K16Qqjh5gKxQsCMPeIK0j0eG7Mk8SVCxNqyNsfX+Yt+zY
	4I05PBZ5FxzXjzk/Qfh4jCItOTU+W6ITaaeW5gEYss/zdwVRPuDMxMmijcU3qjq6he+qtDTyoj1
	JLyDHbv4o9pQPH/sFJfVHl8BpvK8z7Es6Nxi5L22cG6PTqG3T5gpGcsNszteq/yqo1irD4zhbZU
	NP6w9U2ZErnGGFb+ExdFRga9tG2lzhEIZdvTTRZh13vXljnBdtfhnuLh0CfLz36qJ5+idDE0oAe
	oPgC5MHS+MRBpWlTU0YEyEGJkJqav4xXK4auXbTvbHHG52Lyr47anS8La86x4XTaVbBPhagLB0p
	4oRWMEc9CFUvpsXZavAaiTT9tPiesrDAHqovbUbsqlSQUgFgEcZ1OtnSNdG2jIfzi+fRtXIYD/V
	swD/9Jx9apoqk0QgqmA88CCUwTFr8qemHfzuIkk6NH4pjKBFXvTRaKnzIXtj1v+7ETn96xcL0+/
	JR6AI2I0M3Oxw
X-Received: by 2002:a05:7300:3b1f:b0:386:da66:671f with SMTP id 5a478bee46e88-38a9cfd5802mr4212336eec.28.1797729641803;
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm11042697eec.9.2026.12.19.17.20.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:20:41 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	Jiri Benc <jbenc@redhat.com>,
	Edward Cree <ecree@solarflare.com>,
	Edward Cree <ecree.xilinx@gmail.com>,
	Jesse Gross <jesse@kernel.org>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	David Lebrun <david.lebrun@uclouvain.be>,
	Alexander Aring <alex.aring@gmail.com>,
	Nick Hudson <nhudson@akamai.com>,
	Max Tottenham <mtottenh@akamai.com>,
	Anna Glasgall <aglasgal@akamai.com>,
	Mathieu Xhonneux <m.xhonneux@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: [PATCH net v4 4/6] bpf: clear encapsulation metadata after decapsulation
Date: Sun, 20 Dec 2026 10:20:02 +0900
Message-ID: <eea346c34c2c544303b1b0c0a06c7fa39b5476d3.1797722463.git.kyuwoncho18@gmail.com>
In-Reply-To: <cover.1797722463.git.kyuwoncho18@gmail.com>
References: <cover.1797722463.git.kyuwoncho18@gmail.com>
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

BPF skb room decapsulation clears skb->encapsulation after removing the
tunnel layer named by the BPF_F_ADJ_ROOM_DECAP_L4_* or _IPXIP* flags,
but leaves the inner protocol and checksum metadata behind.  The End.DT6
action likewise clears only the bit after pulling the outer IPv6 and SRH
headers.  Use skb_clear_encap() in both places.

Fixes: ec20dee2f2c4 ("bpf: Clear decap state on skb_adjust_room shrink path")
Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179680550482.3148.3977482052125443948@kernel.org/
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
 net/core/filter.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 4e1e1b71049c..7cf8d9d81346 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -3789,7 +3789,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
 	thoff = max(skb->inner_transport_header, skb->transport_header) -
 		skb_headroom(skb);
 	skb_set_transport_header(skb, max_t(int, thoff, off));
-	skb->encapsulation = 0;
+	skb_clear_encap(skb);
 }
 
 static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
@@ -7177,7 +7177,7 @@ BPF_CALL_4(bpf_lwt_seg6_action, struct sk_buff *, skb,
 		skb_postpull_rcsum(skb, skb_network_header(skb), hdroff);
 		skb_reset_network_header(skb);
 		skb_reset_transport_header(skb);
-		skb->encapsulation = 0;
+		skb_clear_encap(skb);
 
 		bpf_compute_data_pointers(skb);
 		bpf_update_srh_state(skb);
-- 
2.43.0

