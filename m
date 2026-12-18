Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589376;
	b=rDAJcjZE747k84CBguIOt2hHtdzvLpQv9bfdC+bBr6rwCTyyHqsayjXsMWiusB/ytmTR
	 Lwp0kUctwol6wF+D0qcbSIfX3Xi3dB/bl+vuNAscSbtbwXmyk0VcXVg2UCvvmbwZMI/Z6
	 C9p2nggyOBS8RgwmQTqclWdVvmtFHWFvklmmvHyL++PQ8ugq2/d2sHi5c8q1/X9TuDnrs
	 vskmhWqxOx9gA+i3hSLT1R/y5cHx1/I/iRf+QqZBCFVaLOqxo5GLutSt6yOi4WZi2TXe9
	 PRJfUV0LcLroLqjMVqJEvbvZk/ti7Zr6rJeRXnw+3AR31RBl9SWpr2pfZMpDaY2CQSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
	b=hKERlnDdvHWXIlHlm5L4nAqDdquMivdBwcItzIVaUu84NKJ7/MpkXvQXiIW0zZxraQiv
	 zByA9gN1gaoNk0lL1WvVb78lyQnF8PNPwHpVymMqHc/fBdAzpY6tvIVznnyqttHxFdfgf
	 5NCt1nx3M63VQfIRtjwkXdXyjAVrD13FsJtfaTnb1bs/CEiPv9pcE9mOtnZEJ1CnsTOOe
	 sb0yclaWHe0ykzeeBXP+MizgIe6QAVnwTGCzd06ssqo7pSvBfuwPBDQVHmRiXo6CgsKZN
	 yMTFXeDO+Lb2RPJACfpEg5RGHgib+0pbX0CJ64zhp6J6aJibJmrz3moZpDG1FGCG+4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BsF+pSBV;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C493960A2619
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 10:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C493960A2619
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=BsF+pSBV
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1990875a12.0
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 02:22:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589374; x=1798194174; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=BsF+pSBVr/MOj+ukofse0ZaWxeCmgSVeqdmJI128Fis5Lcbyc5Lgt9xwG1GmlvQIim
         /tjXvcEpSwgJ7oTHXPCt00a03WnZ96YUK49y7PSiZ/rJezb7PfblvU6djIi1Wg6mqINZ
         o/xwZRvUOEhrLnZvwiDIDy6vtHq5MAOnHL0L2quXmX29KfxHxCDKZvwqTulmcxTgJ08P
         sqS64gxI/wTbVpte+SElEYbIxBsVr2kfsxu8q6yBod802f1vpSoZv052NFSagNnWDvhj
         8cxNYwfbSlGUooaHZ6nwxpnQ2Yn1kVlorsUF9zq7Cz/E+8osQyb6B4HUmXqb7BE2U5W4
         vN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589374; x=1798194174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hp0ajXeblIsqwQdYKVLxvNAX0J3tkevHU984uCa+0=;
        b=omW+rM0k81/wYkkCX9D88YvvXfC5qiGCR1yml/U498oDXCZvZVV0kfFPagUop9h/EE
         NaU5lA9Mh+Oo1/oR1Q84xRxz1x3nUP2hn1dRO/DYQog+jkFCp2W0UlFXAyG4S4csu120
         CdO1yw++nPGRMtnmYE+kD3npC9s9Pdyymg8ODhItW7nl+EjsO/t1C4j+E5wlzx8VGCm/
         RyVulUQFPILqipQolprVvMYWDxEnVkwao+g5CqNOQQSnX9ntKAXo2JAvVTHBj+w9cgta
         owaGP9lWwxIqUF3UWrDyMVsJbb6xcMNvNwQ5hhet6INui4hKnceaMrl45KcY8kiDr8v6
         tSZg==
X-Forwarded-Encrypted: i=1; AL+hErFlo+I2KBydfGO4xgiwM+WZavF8fpL9n++QLFzxxGCk62I5yrOtF9rUWX3zF1SJ+jWl0O4F+g==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1a4/tOxM1vE3OAoQnQ4vX8KLjHMWE3KcmTaclcE/3y4U0Ldrn
	cbcMhOaYIoKHGUOaqnNs+lktj+EUY1tZi1xnIWxUgOaw2uEfbpk6sMvHSwB8zFaxwldmx66eUy8
	QZdJ9+C6i
X-Gm-Gg: AZFdTZeZYWP4alVDQrCA3uu0ljvdk3G3lWT9kUhOml9XFhySr655onmy/IdZUDFMGON
	53/UDxNdAp+n8V/uU2S2jwZ8ZJSy8v4OKs23ySISPkHrksQiONETtRpQP9sso9YBuLhOyQvCmhW
	GPxbl8sm+sEviCz21eTrjWTNrstQJB7KiSlKHq+jZ6jxvOB28WhwwU64KI2lFnrZ3UEfyvojpvB
	yJz56IHA51ZFA7ik9J8MyAopk+lUiWPnbEQBaEPxPPWQCemZvQcRJW7N5nrlQBmE8rLDGPwUU3r
	OfD8Lj8VSTBz2daA586IRjaY6in6dO6q1Q+XL4AtmrrJ+RkCkDT4wCuo9lgdId7IL4AXc7Rddnf
	WlaDEIkkzBkqONStgznVA7ZXYNF2LZiAOZAzXlbO1OLpuWAoJ3UlZnsxvogv89ZkaEQcErBjGuK
	MBboqKnzxVqZ9HkGeS/HYMmqAREYXzaEjTjKVqg2LUM3WZ9ziTmpriWeghqnZNfDOH7fXz3v5fI
	0aQI5r8vUerXQNgI+WWatXcV9NyaIs9mqNDWJKQyVBmDp4+Mz428/X6LPcdEwgVC+/GvksP2obR
	eQ5SDZuWeq1Kf+pnmHXPK7378CyY8j2JKDHnVEs4IIAGgGnpftZoF+5mnFBUJizlXGm8wrTtJj2
	uQx6y75ubl5bDfqFaFvO30rLGD+4qqSofmgQ0YYJb8/vRUYchh5PHFrFb3687sy8HnE4Ph7Pe47
	nRI/GIg2s+uRJ8tzLyzRpJz5XSiiGk0WyoMS7qxNJ7WMIJUGCZ28MQZ0AF9vUqG8DCweFEVMLWI
	plQzpfTU+TR6a/SwDbgv1CDX0DF9l0o1TRUsMIfDm/Y3UCKoYOMhkazbUhZ4d3bG6oXEJbr05gv
	T2PQ/sqYA9Sj/ih7fJW/2Hx+yX6DNsU4OmACSddpbYvbkef8tsT3KX24
X-Received: by 2002:a05:6402:1e92:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6cb348bdfaamr2611748a12.9.1797589374004;
        Fri, 18 Dec 2026 02:22:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3891592a12.21.2026.12.18.02.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Ilan Tayari <ilant@mellanox.com>,
	Antony Antony <antony@phenome.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH ipsec-next v3 1/2] xfrm: set the inner transport header in BEET mode
Date: Fri, 18 Dec 2026 11:22:51 +0100
Message-ID: <b0cc9172db1d419494c8d6e0577af085ef3aa6c8.1797588978.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797588978.git.julius@bairaktaris.de>
References: <cover.1797588978.git.julius@bairaktaris.de>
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

xfrm_output() marks a GSO skb as encapsulated whenever
xfrm_dev_offload_ok() accepts the state. That covers a state bound to
an offload device and also every ESP state without one once the ESP
offload type for its family is registered (esp4_offload/esp6_offload
built in or loaded): xfrm_set_type_offload() sets x->type_offload for
every new state, and xfrm_dev_offload_ok() returns true when no device
is set, so the packet takes the ESP GSO path in software.

Transport and tunnel mode save the inner transport header for it since
commit f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB
is not encrypted"). The BEET encap functions do not, so
inner_transport_header keeps whatever the skb had. For a forwarded TCP
packet that was never encapsulated it is unset, and
qdisc_pkt_len_segs_init() gets a negative inner transport offset. Since
commit 7fb4c1967011 ("net: pull headers in qdisc_pkt_len_segs_init()")
that drops every such GSO packet as SKB_DROP_REASON_SKB_BAD_GSO, with or
without crypto offload; before, the header lookup failed and only
qdisc_pkt_len() was wrong.

Save the inner transport header in xfrm4_beet_encap_add() and
xfrm6_beet_encap_add() as transport mode does, unless a tunnel layer
already saved it.

Fixes: f1bd7d659ef0 ("xfrm: Add encapsulation header offsets while SKB is not encrypted")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: Fixes: f1bd7d659ef0 back: forwarded BEET TCP GSO worked until
7fb4c1967011 (Sashiko).
v2: ipsec-next instead of ipsec, Fixes: tag dropped; name 7fb4c1967011
as the commit since which the packets are dropped (Sashiko).
v2: https://lore.kernel.org/all/7408c42aa63ab4a777222cc3126034ef815b3a45.1797092914.git.julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index f1f612cd7b438..b77c2dbf30e02 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -230,6 +230,10 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct iphdr *top_iph;
 	int hdrlen, optlen;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdrlen = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
@@ -364,6 +368,10 @@ static int xfrm6_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 	struct ip_beet_phdr *ph;
 	int optlen, hdr_len;
 
+	if (!skb->inner_protocol)
+		skb_set_inner_transport_header(skb,
+					       skb_transport_offset(skb));
+
 	hdr_len = 0;
 	optlen = XFRM_MODE_SKB_CB(skb)->optlen;
 	if (unlikely(optlen))
-- 
2.53.0

