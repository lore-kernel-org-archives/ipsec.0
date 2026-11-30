Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045610;
	b=3P4XvEtntuHt3/dFJ8ydf0CMZKfFlHhGK0LUngixusudu8ZFBvzFeXzPe5xdQVs+CUTW
	 SkceXOYsgrZkQY2CyNm4Xll+6DpZN1dORi39I93ddtHOMZxJWPlB3xcpt5FvjyF2SMPbk
	 IWhoxlYkoPNDGy+Q/nVmSs5ez3fwO/j7x0ASygRPReqctDEtiHrhBG1rX2GTLv5mNjvqK
	 4BW7NQmcvEAoyKUedg2NgLppIoJjPmEXRMzCYdCrBaXqF1aNvC0/g6soJMPmHQz3FjVRF
	 ZYeOdY0bV2LvepQxWTyY3PIkR39spF0JXPn6dLV083zTKXEcevHHcinvt3laPZYacxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
	b=g97YAO9IKQjbPmflITXidtwdG29EcuDe1bRlULOFQyoUeMd/4JdYmLRdi29XKgR0oe6D
	 yomxilw5z5sP7lHSOERqnIISk3gtY1oTnwL+pWNOSab4jgrqeJcd4c8sodULB7KD475ow
	 PmkeMLi3Rf4CkhJg+3vvZMDhDJcuUSGqss1n/s/Ru8HNPz2SC3roryLRPHmU5268oiRu8
	 c7nzoZ+hoag+jH2FPYek/Ar12V0B5xeTpWFrE4auCKrIW+qc8Xn0C6K0nCyINgbOaM+dg
	 yLmZ5QKtyIBuDADwAM7maZUOpczOHlw6wx8kG8SjPhYnChZ9qr4N17Bltr1UQ5aNypQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=G05D1rQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B374606A32E
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 13:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B374606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=G05D1rQk
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1552955066b.3
        for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 05:33:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796045608; cv=none;
        d=google.com; s=arc-20260327;
        b=A37cx/CowTtDfDW6EhYLCu3Xhk4X7Uip3POXkuIvuDOQwj8Jm1XQYa3PPw7D3hbL9z
         2WPq2iHwusHFkZXz/KQZ7+vflSmebh/PWE2aUKQWTuslzuM1KClSWKb/JanQndyC2P4U
         BfCGW5xl+WxEtvH0NuQ47OoIs2RqoXoKXm8jEd7lLI5xsXcWV4RlYnaV9QJM2T3IQAt+
         w2SJFR+nC2Q8DgrrjjDOBFxPu6rR0JrX9hIAFbBIkTTQ0OJVKH8cA4yeAGpWYk2e7ge9
         MEZ5gvBN4GlqesumHQqoMuuzsaMaJC3TSVKitvIkkKx6cbG/kI3b8TvZVbI06J07GsJ2
         RRyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        fh=RhkM72ra96iFjGQJg5hc2Y0HUvpDSfL6+bHKE4Fuu14=;
        b=EnXEhCEsPZPQXGidIC16xrgl/j3eV4TrBVdpelodWDf0KRyzMx9i/cEHtcGZ93nwZe
         aI620WxnLZ7BqPmd4Ok4720DxGZod1TDUFt9WZJWU5xlPo9JEWQIdYm7CovhORY8Mgg8
         EoiY42eOb3bnp/zJoqajLNC8//h4QH8BLfUSD+q3fH/lByzltMq1l3bY1WC63XfY8c8K
         XpHI6GBkeZeJ1vYUCfBs4l89wQFa8FcYtb107zMW9juY40Kc9r84zgvOq3QP7gy7TWC4
         GQbKjTo7AVewBXaR1qQLFAiUqRWeCCOexRs34DCW8Z4bF4Vw69lC55tsnfsExd9+ZNON
         n6KA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796045608; x=1796650408; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=G05D1rQkmva8lBuW/tCK6dNrK01xgklWKR6/+0Krj+PgkJ5vRbVjb1r/MjnjtfRTzk
         53jqp9IEBwMIR3tzLc7deEEl47VVzpT7lMkNs8TYaTxdE6KJAycAepBhIGxSzgxbQ5s7
         WD0kBE51kLvb541rNk3Sljduj1AkPFQcIgkx9TYPmp+Am9xauPmMgLt5VdsF1wLQII28
         l9bvRQFnMhpPztsxT5K/QBBjLE11BUtaPRdG5ps1AHK2VtP5A3N0BLwNEhUDgCYfs//S
         Ul06r5EOapOaaMbbYMKrG30+dEu70r2Uw1Bn8o6y2egX7QJkA8nyLEGXUy7deWOK1JZZ
         Dxpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045608; x=1796650408;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CBQDuzfrWXPZrdL1wcel2KmCxJRh9OOViil+D1albTI=;
        b=Lq4lkTn92EUkuZKFHn2v82P0ZJbYi/aP3N1r08iDDE0jYbo6hcSrJT7pXYOiVm95sp
         vnSV8SRbpiCKd92raBv9Lne//o419b4rI8cj4tBkzrSToU/seOXz7IrNKsHP0cMrRiPA
         dhungFql/XVt+5BpS7o7k9ZWwDICApWrfy0uDuWBFcBm8tSVupzSzgPFowrjR5aoL6iY
         U0d5Xuj1N3Saa5x3DIKTnDPHGKZnw6IWFsP033EkWiSGDjjcxth1RR7DKNXM4Nhhxk03
         i69uxSqZj9YNPtrViLyqAsXzBPp4PXlU8HQg7ZpQ3LRtg0+Vqlhy9iGYQYiL/RRRzhwr
         C5Xw==
X-Forwarded-Encrypted: i=1; AL+hErFvVHDAwsAjB57Vu/Ck6a9Sm/C4PhwIUzhrWI97q3jJxwzBeIX26vCGBPzCf+xTEJBCxq+AwA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/sqa4nvYbRjUfI6celYLzKtyu2Q9pYse/O2AAxV1rNsdfzjz8t
	RwzMW9xQx6Bvs5pIbvTFmRLTecdM82RdacVYUtIrnjORjD8QptB9aOuLgIedCTt38I5cDdjWitM
	PkmFITliI0gV9G5FUfkH6X4BAPqeD+q6cF5lfTs+pAA==
X-Gm-Gg: AZFdTZeJQnvlaFoh7QS7hLZ9yrfuRS+ii5yCpDw/UwEr7WJrVcBYV8VwOYpO7g6WZ5C
	wUuUucG+4kFALALeE5jl6VptaRGLujazb6tFQO9EhmKHr5h4i9nNvwP47u57lujW07YeuMehY5b
	O4tV6olU6vddarCzNLlch+OJ14MMkfhNpsxX0LlRYy0oq+cavHbiA+QNgivPTOBOSPZlnqKCGJV
	G4GiSrYxFElsAUggdIDvyeiA43NZuqiyp7TBqKvIDUGZqfd2aClH/uLP7D4Ty0+racOwexRWDWv
	CuPvd45Ack6DA0KXJINcTolm/0zdWOghNDbzo6HVh5l+HwWJjlk9GgKgswklh/v5Rm6spUc1cVf
	AoNIZb0bc9PIjZRep5LwuhtYo7ZlD5wr5GtM8zE8F
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id
 a640c23a62f3a-c518f06aa3dmr1652696266b.25.1796045607827; Mon, 30 Nov 2026
 05:33:27 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127142550.66326-1-rmustafin@cloudlinux.com> <179587778754.3135.634434342885030903@kernel.org>
In-Reply-To: <179587778754.3135.634434342885030903@kernel.org>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 30 Nov 2026 20:33:18 +0700
X-Gm-Features: Aa3M54rlFEIjMRRyTihH3aojSExmxFfChG0_R0uIqWVbhsDFw2OFKs5KOAGCOVo
Message-ID: <CAG6=z5vmGYE3qziF+0o5KVJESDZsqzSrGpiTyfuLNDsfMghx4w@mail.gmail.com>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
To: netdev-bot+sashiko@kernel.org
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, chopps@labn.net, netdev@vger.kernel.org, 
	ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Nov 28, 2026 at 9:56 PM <netdev-bot+sashiko@kernel.org> wrote:
> > @@ -1832,7 +1832,7 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
> > -     if (sk)
> > +     if (skb_to_full_sk(skb))
> >               xfrm_local_error(skb, pmtu);
>
> This fixes the IP-TFS caller. Is the same NULL dereference still
> reachable through __xfrm6_output() when the SA is a plain IPv6
> tunnel-mode ESP SA rather than IP-TFS?

[ ... ]

> Since this is tagged for stable, could __xfrm6_output() also check
> skb_to_full_sk(skb)?

__xfrm6_output() is fixed by the earlier patch, which this one follows
up:
https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/

> > -             if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
> > +             if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
>
> This isn't a bug introduced by this patch, but can this deadlock on
> x->lock?

It is pre-existing and this patch does not change the locking. Whether
it can really deadlock needs a separate look.

Br,
Rustam
