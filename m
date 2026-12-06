Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576268;
	b=nYzG2Px6hmJpB5Hr12d4tl399hpSrxD6xBB7MXRpcdwzazRJ/+OJb2Utx2jEDgSnb6/j
	 GoCpjwEudO4Znx4S3vOD36esZs6epOfSCG8NpPICB5l2qAXaVOVIAAJfaVQO0bwQoOOJI
	 7Fi3Bqp7EibZ0cLAkPwujfCHj5iU1J8rUP9sbQR16/xQKPOz0Zu/3I7hSRR21lkfzR7Yn
	 O6KgeqYVon10dP1+/jwTQTjpL+YY5vq8Jxa5k9/bGg8UjAWXdFC7k2MdFV/I7C0pXDqma
	 EdXIJUCOi769ti3jkNLBLuLQUD3ubb28Z3b3KUff1/oXzCO3zkOHXsj/WBe3uRc93Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
	b=GWJKIMTRcIj18fmwMCVloRNqpAO4Ow/IV1ONN1kyYh0iDLnN204SrAPCFvY6f9sQsUh7
	 ZUYe7GDwODa2i2OXWBGTc8/hUu3Xf9G//X9tdSK+L4jxiLcwg7goAQ2PTTvdy/X7EPg79
	 VntiM2rRDNCKh8ND0jQ5tLF+25WWxX7E+xgeTBKxs2LyJwQ8t/TXNWjAUyTEO7RGAEr6J
	 sQrPyqHXS0NMDr287xHMIuEGk9dPIRFibw1mefXOqDUmDAjL0RMEmjjT+7lgv0ZhsJ++b
	 4TRQI2+CzZwh06tP6m7W2RHirGtO8o79bfVDuL/KP1W0SAcb41UlWN5E4kOuwI3nJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YdlFpQHP;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19738606A33E
	for <ipsec@lists.linux.dev>; Sun,  6 Dec 2026 16:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19738606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YdlFpQHP
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso3033491a12.2
        for <ipsec@lists.linux.dev>; Sun, 06 Dec 2026 08:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796576266; x=1797181066; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=YdlFpQHPuxGeCXGBmsFEr5DzdGNrSBTOugPSL83Ai87p9LV2FDJCakXTjMYgecmvH+
         VgvBpqIAcqMqqy9Ywa8j8nttTIA3Tt8wGzUN7dUnrZJ8phCPQfyLiYAYk1Lz0/iM2by4
         NSc8HNC19e8mTK2pqytPHHnpAsE39vtGmy8Par8pSu98bvigTQcwZWco9yP5aLzATuoO
         EPYnwV4tCHt0tZwWJ+kQQzJKFpiGXKOO06iY9ARntc5W01tFMKf2Paygw9DD8AVqrGlc
         5+yGy1rRdNpRxZ99fkgPkAhHqeQ28Uio6Ju+/ORfpRoIhBQJR9C+ikf7tnC45UEUQkc4
         qcnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576266; x=1797181066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vydGtmm4uRy0sHrSYQFv9N2q5w3wD/WWTojCgbf7CoI=;
        b=owulI53r9F4LHFsmuJ2BfgTvrUL6svBCsBSUc6AXQBsapGZRrJCLDhpeFck89PEama
         FsccmOwJ6JFlDmVD26ZCm5yE7Vcpb2WKzlUPoIhQqGWKP3rp5Hh3OcE6+qcUV38bqRr4
         oBFWkLpWE93nKgJ/8tQZTjJ72gWnbDfxCHn2slV6MtqokHfYdU4SNJAWg8rpqyT/XXgJ
         71vJBgk0pkX40XtHm7LxjWo/NW9cEd1uhSdLd+a4SYV0HtZvuihfgah6qpe/jbxgphRX
         y0LXC4BM5Vg6+5/GUcPk4NH3PbXKaB1UTJKIfjaw80Et5HlNojjnD6GF5X+SOgUOy3+I
         9vfQ==
X-Forwarded-Encrypted: i=1; AL+hErG9bz7i9gVxGCiQhmJ+oXtxc/wzTfetJp93EhoiuFDVKD4xoKbH/udbC7X3ZBMT4G79Sb+V5A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF7rxKapNqWZkHjrSeI+XAY1gyEl0Cml0cq2/SUPuFql6KIOKtM
	I39KE9eEGk+Y7fCAP5DVYkq7eULaacwtoSGUazK32ug4XS02aYNnPHlmgBDJqvaFZQ==
X-Gm-Gg: AZFdTZeIu0fG38Mvzo+4Az7PLJcG578YXLQj3mBBEFVxlVgw950JkISpR2wgX1PGJ5o
	YOE71SchMUjP2FjCpywv/rGlUKKJ1TztwjXd/O/qPr1rXrhUwfDvEP0wiCMlMRCT83khlUB7um7
	tRVt7mnVTyzwH4wfOALCOFV8w4UaQTDfFF+OlhDg63SQPkMlfrWAx2KzUykLrUU404JnNoU4IoP
	Yoir+XSAwHkIxbcT0QaPoConyf7gsbdDaCHB1x+bXK33LQdrjGZkC4p7y6WBoWfZNgHBoNmt4xc
	UZuIVje8rzqMyfRWRXfJ5lja01sAYLtL0YtIQeqiw5gXpqBxLDcDEEFaglfw9fjs09HhxMel2xf
	yg36WAK0jS+CIHbi96gY1iy+241flMzRFoOspnPDFK/8LJv2HtEIrArITj4ismpbCCn0/u4uEgk
	1KnV8GQ1jIItSo0d/VgnSRdtkWprcfhIHB/nENFdNeYGrLAt9/PYVS+zH/npe6+cDlslwhIa3NC
	LfSoXTcFODnWYGNngzhSkQUVNrmSBlxmk6CPxa+cnbS0hdO2qyNN1EFRB5ryCCYzLgGhODrYY23
	/LVYGtEtXNSA2kUB0zahGPIYEQsZrW6WnqnbxMoeILSPgOTvhn2ust0oxzVolDMRAVWWKr+q+po
	zoGBeyYAPCQRxSnOaONrSObnSOT53rFWEzXXa3Hwh3APAXmkBrGFjkogO9QCq19SY4GxcM5y/b6
	dXYl4hWK3YElVy5bK//2D/eiQa95+1rRaGf4t8yABH78FEPGuLZOSd7ojwCNrrRgIizbtdeGQkH
	37jRINsoP1vCsRXFOAw4clRjJnWlmIbpf7wtCZKReqDnc2fUWx9F0Vb4n3HL1MMayMMSFP8tUBF
	wgZISb6GxQc384Jc60f4a5njvaptyUhVJOq3HDHoExU=
X-Received: by 2002:a05:6402:4501:b0:6b3:baae:fd29 with SMTP id 4fb4d7f45d1cf-6bcc1837ac9mr5136795a12.23.1796576266447;
        Sun, 06 Dec 2026 08:57:46 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb3572sm2475166a12.2.2026.12.06.08.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:45 -0800 (PST)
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
Subject: [PATCH net-next v6 1/3] xfrm: unclone the header before the offload path sets SKB_GSO_ESP
Date: Sun,  6 Dec 2026 17:57:40 +0100
Message-ID: <20261206165742.2696132-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206165742.2696132-1-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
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

xfrm_output() ORs SKB_GSO_ESP into skb_shinfo(skb)->gso_type of a GSO
packet it hands to an ESP offload device, without making the shared
info its own first. A packet that reaches it header-cloned shares that
info with the clone: an xfrm interface advertises NETIF_F_GSO_SOFTWARE,
so a GSO packet routed into it is cloned by dev_queue_xmit_nit() for a
packet socket on the interface before xfrmi_xmit() passes it on to
xfrm_output(), and the clone queued on the socket then carries the ESP
flag of a header it does not have.

Unclone the header of a GSO packet first, as iptunnel_handle_offloads()
does before it changes gso_type. The write goes back to commit
d77e38e612a0 ("xfrm: Add an IPsec hardware offloading API").

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v6: new (Sashiko on v5 1/2).
 net/xfrm/xfrm_output.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 60ffe9549c094..f4419ff8dda03 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -796,6 +796,13 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 	if (xfrm_dev_offload_ok(skb, x)) {
 		struct sec_path *sp;
 
+		/* SKB_GSO_ESP goes into the shared info */
+		if (skb_is_gso(skb)) {
+			err = skb_header_unclone(skb, GFP_ATOMIC);
+			if (err)
+				goto error;
+		}
+
 		sp = secpath_set(skb);
 		if (!sp) {
 			XFRM_INC_STATS(net, LINUX_MIB_XFRMOUTERROR);
-- 
2.53.0

