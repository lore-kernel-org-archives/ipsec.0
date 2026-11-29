Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982298;
	b=fIIDQRxtwwejcf/K/jMCA/h2A+pwIjCQ6hXSJ3OoSFaPP3XIGGk9BHiGp4bTV2DoSleZ
	 4N8/P6EPR1YzdGGfN0wxHkZ/h1LFpVJ+hdqS0YmHQ1ys5aBqk4qwXy9LLkKAxOjwNdew5
	 qy1B+zlTN2ecQdEOh06YePUyasSA4ZvSljxaivet1Km8uqWzWz8j4ZwuvkeDZtu/HXM1U
	 UKirGh5jNvNjrt4IQDXaRHCkamOdAasQmvJVCYvAL3cwf0sEBBrN9Ytk2QAFsrnOQB4dY
	 pLmeOOyWctjZmKIee/PgZGcp4IIhw4ieGXAgeugOEiAojSzBWFCKQ8JIdK+0rQB6Xtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
	b=kLFTUwK+XrKFtOORoktrfFnbXEuR0P7tEw2WyrTE8GQz6+y8s5HvPRpLJdvKTZgcRi1y
	 nt20lB//uWYADNC97WgCrQpMpISIWyXsFq6T5jpUpGtebp87gXOnkhDo1wcnNWEI+9CyT
	 KHtDMWWZuczoPMYQ43GQwT2o6sqsbszZT1b5oX5ISWT42HBJjxTqMl7SGhXl0ah3Wvo+u
	 pE9XuowLo+dYsBEom3tMxp9+7QGjpTXJzDp7lt85KCygGrQq3/EKjCWAyEC8svx7aAJyN
	 Ke1iLPIESRoEyZ4so+A1Zzibt9FQyzeZ8A2HJx22R0zyHoedDhlIR2yuDTlP8hiwh4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mMM7PCHi;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8A8606A325
	for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 19:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=mMM7PCHi
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso1287846a91.2
        for <ipsec@lists.linux.dev>; Sun, 29 Nov 2026 11:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795982297; x=1796587097; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
        b=mMM7PCHiwssZfUnVt/adR3hFd8XRHaGkVUJdmsvQugPjWqPUsEJEDpqYcc0fiQ6CpH
         SIIYxPI18Fq8rwghprdMdmczIE6S8+/fd2bYCnZDlF+wqAHIW5jZghHEwZiLetwsRC+R
         VfO7Dr2Atuw5W6su1F2hC44jT+zFIzJB8DJQf1UrgoApjWlMvO7OCEFg1IcRfAz79Eof
         +ynYY7Jdp+E4wxauBCE7o23EDH3vaflbtb8Ce/eXre/nZt2mNzSpjTW2tNwZr2u7uPuD
         PavL6fuQCMKq638MQG14R+84yy2yGNU5mU6z+Uv1jklKhLEr7sJpbQFP6RbRawwTticS
         prcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982297; x=1796587097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3wswv2dLvuGmVJ0Zq/HLD40AdcZlI6QQFaKWTPZx34=;
        b=KhFHWAA3Sj4r5Q4pkWYQqOtSWVoMb8BD7J7GErspReWkAzCgr3N8VHKhSJpSgmTOtr
         GvHBEl1mySHBLEtaOvh/i0XnlXjC2F7EI4n8+DxpQz798rFz37KDF9U8vjMoakBtRM1k
         T05u+LRDXnFoDhWenHPqO3CMOjo4MShYEuaSSw09yb6YrIjJl00NQgftyZaPZcX/WBpW
         VCrVITkYw2N/GbyyMCY8VugkGzrW7xTB3gesD52J+bMVIWYUfZQzWarcZ4xb8Czp1/jt
         F7iFsRLyWJzBBQGCFZUusF3Np2cv/wPf+AZkiuR7xPM/951rVPX0CY1IS1/ORrUYktCP
         zSSg==
X-Forwarded-Encrypted: i=1; AL+hErEnfb2r7LRzOajadL/zwfmSNZLCXs4Dp0oxgyiUZ6kHyvXCJucc5j2sv4QgI/cLPoWNAvAG9w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8cz4Mjn9DSFHJiMlphfTY/Uq4oo/r9k8Pa0QE1stLG1+XwNChv
	a69NgUaYcdY25auB9W6rCh5J3Is5PeSf64lWuc39sgK6ij6OuqB75eiRzi6YkgZXdWyqIlX+q8E
	HIITgSRuRGIHuKbqEuiiMtCkWiPOw3a+BxhQmfBAVF18yos2SL7+J
X-Gm-Gg: AZFdTZcJ/RQwSzkMQUnRNBBk4rjGhMRUFI0dcIcYxWLVC4KLng4grMTeS1Qu+PvHuzs
	hyuNy85EMbDPLiyLGLrfsptjZzgobY9z2hWUnSjJgGWjvqXcjdmvIIS0z7uar+dbEzGWKr3diMu
	eXbtgQLxZIZi6jZuCO77Xv+hjEE7ZOfpl9lt5Kv6v2z8SeziMdAG1S/+6u6ROeFW/VaqN+SA7IM
	2V8CEfkVffQH+ui5OVFkveKD5f3sLGtLYVM65DHkSa0+2q1gFvKMCkrhiR7YstlPk9kop5IdUU9
	v4s030pw6w38teB6Z44HmDrkndBzn606guipEqIZBmvHKBD/ee4P9RMaqeVu7UxediYPkvbs4JK
	R8fJGhY1CNa6hVir9WywMgrTAdLY=
X-Received: by 2002:a17:90b:268c:b0:3b5:32db:11c with SMTP id 98e67ed59e1d1-3b532db0430mr10421626a91.12.1795982297108;
        Sun, 29 Nov 2026 11:58:17 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ab582a3sm20654853a91.0.2026.11.29.11.58.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 11:58:17 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: give a runt-started inner packet a MAC header
Date: Sun, 29 Nov 2026 12:58:14 -0700
Message-ID: <4de11468-7743-409e-83a6-d7c839df56d7@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net>
References: <e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e@mid.andrii.net>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Both AI reviews [1][2] raise the same issue with this patch, which
another of my patches fixes, plus two older issues outside it. Neither
review was mailed to the list, so I am answering here.

Sashiko (netdev AI review) wrote:
> Can this write past the end of the newskb buffer when skb->mac_len is
> larger than the headroom of newskb?
>
> newskb comes from iptfs_alloc_skb(skb, ipremain, false). That call reserves
> a fixed amount of headroom and ignores tpl->mac_len:
[...]
> The note below the --- line says "this copy relies on C1 ... for long MAC
> headers". That patch is not in this tree. git am also drops the note, and
> the Cc: stable tag lists no prerequisite.
>
> Would it be safer to check skb->mac_len against skb_headroom(newskb), or to
> call skb_cow_head(), before the copy? Another option is to send this with
> C1 as one ordered series.
>
> __input_process_payload() already has the same unchecked pattern:
[...]
> So a fix would need to cover both places.

Sashiko (sashiko.dev) raised the same point.

Yes. "xfrm: iptfs: reserve room for the outer MAC header in new inner
skbs" [3] fixes it in iptfs_alloc_skb(), which both places allocate
from: it reserves at least tpl->mac_len, rounded up to a cache line.
Without it, this patch adds a second place with the overflow that
__input_process_payload() already has, so it has to be applied after
[3], and stable needs both, in that order.

Steffen, could you take [3] first? If you would rather have them as one
series, I will resend both as a v2, with the order spelled out for
stable.

Sashiko (sashiko.dev) wrote:
> Also, if skb->mac_len is non-zero but smaller than ETH_HLEN, writing
> eth_hdr(newskb)->h_proto writes past the end of the skb->mac_len-byte MAC
> header into the IP header at newskb->data.

That is true of every h_proto store on the xfrm receive path: the
reuse branch of __input_process_payload() and
xfrm4_remove_tunnel_encap() and xfrm6_remove_tunnel_encap() guard with
"if (skb->mac_len)" too. This patch follows them. I don't know of a
device that hands ESP up with a MAC header shorter than ETH_HLEN, so I
have left it as is.

Sashiko (netdev AI review) wrote:
> This issue was not introduced by this patch. The new comment names
> __input_process_payload() as its model, but the allocate path in that
> function does not have this mac_len guard:
[...]
> Should that store also be guarded with if (first_skb->mac_len)?

Sashiko (sashiko.dev) raised the same point.

Yes. Over IPIP, point-to-point GRE, ip6ip6 and ip6gre, only one inner
packet per outer packet survives it. I have a fix ready that adds that
guard, and will post it separately, with other IP-TFS receive fixes.

Sashiko (sashiko.dev) wrote:
> This problem wasn't introduced by this patch, but earlier in
> iptfs_reassem_cont() the blkoff == 0 handling triggers [...] an
> out-of-bounds read when skb is completely non-linear:
[...]
> Direct dereference of *skb->data neither checks that linear data is present
> nor reads from the sequential state st at offset data, so it reads past the
> empty linear buffer on a fully non-linear skb and otherwise inspects the
> outer IP-TFS header subtype byte instead of the inner padding byte.

Yes, that check reads the IP-TFS header instead of the data block. The
fix, which reads the first octet of the data block with
skb_copy_bits(), is in the same receive series.

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e%40mid.andrii.net
[2] https://sashiko.dev/#/patchset/e7d0ab12-61be-4ba7-9a2d-4a71ca73dc4e%40mid.andrii.net
[3] https://lore.kernel.org/all/a502a95c-de83-4f8d-986e-80f804ebe76c@mid.andrii.net/

Andrii Tereshchenko
