Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796424373;
	b=Tyu5VVoJ4XLkwHJKv97BfnRET7OppLwIT7IAhOLE7MLneP2j9LjzM3sDORva9KCHzDRK
	 K1ZFvF57ZoD0dcVB81080Pry6KoASsSeyloZ0xep/VahCPjAVLuRwb5G1wDBPnWph7sPO
	 kNRfY36pcDOmcno5wvKEUToe5VD3VcAWKU7ZCNESHOnybRHr0ePkirctxwBGfxr0nOd+H
	 4sQEEYDhmEcF5Qtu+WqDcIqlbdYvhS0Mr4QLvvHU+S6PoafXwdJJdjfP+xKfEHNsKDI2S
	 CPgvCr51agme4svqbYJhhTBDfr84O59eIH9Z5ttS3f3OJ/hSqRAGOLePqtSElu/j1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
	b=ktNqjctDHeFLYi7opLw1Wuo8PrBV9vKEushZSUeqqR2UXdJn1PtxuDOq29ulyjUEMNP5
	 lOkhQMfw95G8PbmcvMATd8tnI6xEBUTa0HjFaT1KsEwypjrIEZqKxVuNsLXWbqpKFtCad
	 7yFXlodLp90mtByDM2I4wrNXvcNr4huC6voGs8MlVDO1owt37b3SjTPuT/+S5Udg2yLgq
	 583NNIYrNI2qGF08FMWlEhrAKKUZJY6cnUOmYjyn77xp7T4kTaFOP6D/3D5LHggMDAi1A
	 a0jHuLSd/kKwnQndNQrDIVYWN5bUFy7ueHtNXxnyvXvt3C5mneisFfb1sEKlyp7kTGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wEzNc+Rv;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2420A606A32C
	for <ipsec@lists.linux.dev>; Fri,  4 Dec 2026 22:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2420A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wEzNc+Rv
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so1551221a12.3
        for <ipsec@lists.linux.dev>; Fri, 04 Dec 2026 14:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796424372; x=1797029172; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=wEzNc+RvfEqcMgpCROdANHyuCmVRldk3ooS4ER44V6cF3h+dUTdZl7jbg6/Cen8MYn
         7mus4poMWqsaTPxAyCuTmoXZMTEc+WVRJVUT1RMtCPqIBhAFLvXf6Amfusfu/ucNUjTk
         PX+XS3DRh2aKmjkxhOyeRYQgo7QG1f2AX+NATZgKzzix32z8caEWkoTgS0xOUqK8pSBE
         i+WEYuOC9lif7DhD1z3ZirwfZ4rcMJv91sZRLOoUmw8Ee3UNoQUe8hoz9l3qNEDqdW5Y
         GsL8ZGAGa4ztXBGXKqvdaAJX64PJP6DNVIlgPXinXo1FsAVmntCcsxxopsHHBBJs6FuL
         7P0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424372; x=1797029172;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rA8UdUXEIciHXgpIrl8DllfqzSCEylXM0DEkznNoF8o=;
        b=hx8Db9ftTRXhxuS1CHmmxqWJ6ox1Ltanm5yWh4kyCB56KcgZ2SNHZNTCo6Qahc2K1K
         5RweU/iHMWnX1YKS3cB9EIUDaZFgnnfqIpwZXFlDn2Cc3rBODZnsJ/CA20xt1UUB6iQJ
         0FXYaf+LvDutujQ0Dwx7L4gSimfkBKK4kqGMUM7CaiEYI+DgPmrv469SEGiOAfJ4pgd0
         RZDkgTzOg08kufU32KanFnRcQNwPkOG6FhVzapHMjPtVPx4pTaVF3RWd9YYAO+v3vicw
         xjsFujIp/7VNb4suXdZ//qa+8GMAJLxfaqLTWyG4LUKRf5nk6Skf6WEdJ1wk2AdHUvE8
         4LRg==
X-Forwarded-Encrypted: i=1; AL+hErFgDpqVxt+vHmfSb1bfuVNI2lldeJlwnyZ1pGwblEcvRH4B5D5m3w7ZwOTd68XCRuQ6YMg9sw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF9VibBGF+2FL0Yx9LfwaULlz2LPtS1XKNjY2+QTqzHsiA6SZKI
	2CiU61gfvmW1UD6xOwygIUZG9nX7WwPS0Z/H2XlBFAgZomMd95pZ6ApUbB+iNM+ggA==
X-Gm-Gg: AZFdTZfpOE2w2G0ppM60uIGzuWf+pUZrkJjFHphhRX1nlc1b1G0XlCut7uP6DGyUMJb
	OXjprLSjSFHgsNRAqvVg+eruT3XGvBmON75f9BcoqzHd4V9ph61MH7kZuMhY/bJYHBvfjHdZYxf
	ZVlAWhr50HtTjGGXiy0kCKVCE3pelfmWcylohh64N5+0xqrrJfUbNiPw57aG+P0WDfXp/PrpDB6
	vMewjoQnCyOpCPy7Zuwz1/j1NAqw72ALyVVkX4C/9sQTDP/EurL7wnQHxheqTxe3WcX1F1GaA3L
	FYLPZqjYp21mFeKtwT+EWkR8W92K8vDrCvTPn6sVumEuQ6JAV2EJeK4DH3s2gvWuuk+6/AhujWq
	cJAkbZpGi6TPpcA6M+biaRIBoq7xbDs+QaWGD0PHHdruDngQgNce/yWmkJTEyN+fs2eoKMlfZYH
	noNks6CBuq0p2E2ptdcmhG4FE68I6sPSD4MbkDQhlJzsrtBqc1Q6YbU7h0AevKcqW212VDTy05a
	CWLEVqp9YheH+xD33/F7Mc5rPcQFQzTKbyiqj+2vmeho71FksTyWRyi9eHBbhYRcvTya4iHZjH8
	EXbAAaGgUzUKThfV2SaysvCVA3FqrokwdQZbfdztoAiw+KHPwKCBqXaPACmZTL8f89YJoP9F+Nq
	0f7fNuku0e0JYRa/p3qpGVzp7r3fi4Ifdh1p9hSW16JJ5NO1iCYpbL1/Vf8HT0IOSG7sc448Six
	W466euz9etsYyQD9KeG8W2jQ16rMinEgSggxKYxV2yn4HkVJf8aggnzRIjBQRgvq4oaSGN7JGd9
	mlMDehnoqd6189/7oYRYPsmaEsaDayAoJJqQhmov5G2MQQMr7YeJ7S5s6DP10c5a1CcORXtGdgO
	6ZYICKblZptgQ5OGkBFW8q7SNCBG9c9iD8iWkqyFsFw=
X-Received: by 2002:a05:6402:c746:b0:6bc:3179:8ed4 with SMTP id 4fb4d7f45d1cf-6bcc192da07mr2111854a12.17.1796424371566;
        Fri, 04 Dec 2026 14:46:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513dea.dip0.t-ipconnect.de. [217.81.61.234])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfcd34csm1311998a12.17.2026.12.04.14.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:46:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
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
Subject: Re: [PATCH net-next v4 1/2] net: keep the TCP fixed-ID flags on the header they describe
Date: Fri,  4 Dec 2026 23:46:10 +0100
Message-ID: <20261204224610.237968-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.26a81c70aad48@google.com>
References: <cover.1795869698.git.julius@bairaktaris.de> <c9ec995833aac63f552441e4a60bf420a0a52275.1795869698.git.julius@bairaktaris.de> <willemb.26a81c70aad48@google.com>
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

Willem de Bruijn wrote:
> When !encap and a stale skb->inner_protocol remains from an earlier tunnel
> decapsulation, does skipping xfrm_output_gso() without clearing
> skb->inner_protocol cause xfrm4_tunnel_encap_add() and
> xfrm6_tunnel_encap_add() to skip saving the inner header offsets?

Yes. A tunnel that decapsulates clears skb->encapsulation but leaves
inner_protocol set, and the xfrm tunnel and transport mode outputs take
a set inner_protocol to mean that the inner headers are recorded.

[...]
> qdisc_pkt_len_segs_init() then sees a negative or invalid
> skb_inner_transport_offset(skb) on the offloaded SKB_GSO_ESP packet and
> drops it with SKB_DROP_REASON_SKB_BAD_GSO.

It does: after fraglist GRO inner_transport_header was never set. v5
clears inner_protocol in the crypto offload path of xfrm_output() when
the packet was not encapsulated on entry, so both modes record the
packet's own offsets. The selftest now forwards a decapsulated VXLAN
stream with rx-gro-list on into offloaded tunnel and transport mode
SAs; both cases lose every segment on v4, transport mode also on
net-next, and pass on v5:
https://lore.kernel.org/netdev/cover.1796423662.git.julius@bairaktaris.de/

Julius
