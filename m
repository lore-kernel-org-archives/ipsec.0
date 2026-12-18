Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586760;
	b=jYLWBEDX/QQ34Ph5qBPXkpcAsX2KQ6JbRfVGM+fi6ZTvMQSvQel243z/Vj80g1IGzQFW
	 GD7be58WtOnsUJ5w4HIsceonOolqvWmyqcSQXUSrUZOEFQQqfERjZB7Ak9Ij6FXE6DOvU
	 RHisvTZ7dtaRk2MQ+pkc7Y4TSMV3vvkex+ci5/SeIW/od86Q3UCT9fqVyp7LCq3j2ulF3
	 +RSjQ0p0O9zLoS57lH5plJ/ovwmztXnxC/NJdecM3WW9qC8PWsArPtzlwdW2wv4bsaGvT
	 uFvWdPR0mhoQkgJV2ka222JRhvO5xTxxTuUDPP3dH9q8UjQQJNz+aLlTv2x+VSaqNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
	b=qT7Kj/B7KuAkI5I0bWPVoAsFqea96XLq7F7uSNarQvvpbtnNBZGl8DDNpUJbFZUcSMJu
	 JC9sYDX8ph54EaRqFq0mit32sZj3usM4MWDBMUA6q3dulTMA0I/s+0kFYwL7+MTCb4tXA
	 37i0dSiyLEY+SkNKd7DZCJqa2uys7FtoKoB73PwFeYuHOn7yC0Edzi6UTHBWfFd+ayaPR
	 EdKALNmBEehsoPuaHImijlORC2TOyQFN5rAoK70QvW6588Xv+ZjCX3k4Wx5jEAo163GFs
	 oHVD8SSq6w2KcjTLRYbZlvTtEQCeeNaZUOr41N+gDA3oqD3DBUdNJ8rQZc5z6iikcnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=YxSGMWY3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8DF606A331
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 09:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8DF606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=YxSGMWY3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed0a2d5196so109057f8f.0
        for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 01:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797586758; x=1798191558; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=YxSGMWY3uWqBtYHGXErTgeUeQKxoPd5F4a67+mL1H1vC+ukICzur7o9lUBhvyD43V7
         tgg+t++HJyncrRNOq3O5LC5DEi3eqGE+l9vvnBEQ3rm6VOFcbffG3sogF1ZbDcvd/wrq
         ALXZFVXTS3S96hKW90+j/nS55voG6a0pCy4+qA4Mfjgv/oTHweG52z+2PhBugMg/zBo6
         vO79h7rRPQHC9cYCfGvE2RGKVJ0HuPLHRjo0c9cKa6KK9AC2xARPzz897/LhPjRYjAhS
         +0qbDii9KVokTP+e7pZLKxo5+N+QQctpmrfe63UGZncfdoxpcYFAUdMk/KweDF1Sa+P2
         yDxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586758; x=1798191558;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Id2MjY0UA/vNNX8EHFahRS+n+Ie+WWgdthJAcgq6FJY=;
        b=hEWn0oLTcgqgDQBHsIuYiNovA5hhb4Gm6poLZ6D0qVr3Dnl6j79Hf7bfXWLoTDgfpi
         M5WLXPjX0km1BbSWJ+wNsQpT7Mr8XoczVvD7LqOZw8X6Yc7pP9/Jikwt1WGVw/OYnhbn
         0O6vg7MNCQaeyvEe4tfa9dr76XsS6ajbJcRCZRI7/4nPmuzA4FdfaxHiRnN9e0D2BzIQ
         htkggssGUEXl2n7GNEEZARp48bpFptCYrwSNruzy6veB0A/GQb4uTvnpGlpseqh+2apA
         zcWIgGv+hZED7tqp5UWduWZX5RFadlOMtjdse5khOQQ4EJAuPp7RSYvyjfk47kqp6aoR
         oAHQ==
X-Forwarded-Encrypted: i=1; AL+hErG+tCqL6BKB/q/ki8gYfXOep0PV36QC7XSj0HIzfWzeTCwQTCfvJHQ+4siq78jQE+XLDJomZA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHE41YdFt/qMIbwkQw4T65GP6pP19NZlWmB34nizHmldJD4dBYk
	dYimwXzrR2vGn9bQoaH++EgmRbwaN1RsVNieD/uJNG08UIUH2UJAb0Vx8DJ7oAUpGD0=
X-Gm-Gg: AZFdTZeNklVxE8iwNVRJkUJlU7tv6RsEO5c9HYtwai7SdTMImK3L3B30oxIp55keP0s
	XBJA0duO9Hh6hP3i+y7TyBQDYhLOJFraNfaUOTViJUBTcdNo5C2X9K6no2zEIQ1YC8BaXTMH8em
	2t6GVJ4CO9bocUdjW9cr6gEG9E9wlEAOUYQoF2X7MkHf8GtkCGIddPVl2Q4MuLJdqVHdhVW4lts
	AxpyN30WbfbsoCFoWtiDslqXjMcS/RwwTC3yMEHiMmBh52ru2UVDnqUyuHkcf6bMGBArSwjEoox
	Ct62/cN86Lou8O3Pg/rnsD281vlIhjTc0IhnKy479n1ehouojc6QpRaFzLFjU1JqGqeQ8sTVnoT
	RVveyMuWLCXLJUOQSwluKNcalafLwOMI6IeBn3mKnfLoH22M6qw7fHsVnJS5YSDfmKn6PE3ZRH/
	1hqro8/3fy7FSaYEnXbEd1XX06aODTaK+Y4ZuFyIB4mHIM0Dm4GTWRwAJReUEUq+ESzGlqyqUwe
	L015GWjQQewxZGf6BCiRYbi+S/w/+1F0f/Y1O6hA4m2Pdm+EV8DhDYtbXVfDLatMPaD4hD/2nzG
	TUYN+iYWLk2XlDi36dWxC0B8oYMku5KiqIuB9QT8rfO2I30MG73OHUGpjeW0nO9q+8Rs++kKw8h
	YmG5uSxyT34gwzp9z7J5C2AWlqrg=
X-Received: by 2002:adf:e18d:0:b0:4ed:43d3:56e2 with SMTP id ffacd0b85a97d-4ed43d358e2mr3072046f8f.5.1797586758312;
        Fri, 18 Dec 2026 01:39:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm7054853f8f.48.2026.12.18.01.39.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:39:17 -0800 (PST)
Message-ID: <87617749-314f-4d2a-842d-41dbae65a24e@6wind.com>
Date: Fri, 18 Dec 2026 10:39:17 +0100
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH ipsec v5] xfrm: advance the route generation when policies
 are removed
To: Ralf Lici <ralf@mandelbit.com>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Sabrina Dubroca <sd@queasysnail.net>,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, linux-kernel@vger.kernel.org,
 Antonio Quartulli <antonio@mandelbit.com>
References: <20261217094054.175616-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261217094054.175616-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 17/12/2026 à 10:40, Ralf Lici a écrit :> Inserting a policy advances the
route generation, but deleting, flushing
> or expiring one does not. This is problematic because routes cached by
> sockets are checked against that generation, and the following scenario
> can happen:
> - a socket caches a plain route while an allow policy matches its flow;
> - the allow policy is removed;
> - the socket keeps sending in plaintext even though a policy requiring
>   IPsec now matches.
> 
> Advance the generation in __xfrm_policy_unlink, so that no removal path
> can miss it. Only global output policies affect cached routes, so skip
> input, forward and socket policies on both insertion and removal.
> 
> For IPv4, advancing the generation is a simple atomic increment done
> inline (ordered after the policy change). For IPv6, it walks the FIB,
> which should not happen under xfrm_policy_lock, repeatedly during a
> flush, or from the policy timer in softirq context. Always defer the
> IPv6 update to a work item instead, and have sleepable callers flush it
> after dropping the lock so routes are invalidated before they return.
> The policy timer cannot sleep, so when a policy expires via its timer,
> IPv6 routes are only invalidated once the work item runs.
> 
> Also, xfrm_policy_insert previously advanced the generation before
> unlinking the policy it replaces, which could still match until then.
> Advance it after the unlink instead.
> 
> Fixes: ee8372dd1989 ("xfrm: invalidate dst on policy insertion/deletion")
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
