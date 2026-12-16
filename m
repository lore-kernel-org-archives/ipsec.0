Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431444;
	b=3riCPTxKiT8EB1UAMB1FloY3FkMe/ugBhxdntB753ituFkbSzdeKQpeZI9sKa3jWN0A8
	 DqDj5Dh+HTnpBC0vsWFBTHKmZh1p0k4jJwJjjgYb7XINwBwJ0wWbpuRpSnJ24h6NehgaN
	 b72PVIPnOCbbj4D+jNy65eNNVzTPo3/68cGSSN3f57gPQOODr/Q6Ym1huFQm4ppsocPfI
	 MsKc/8q/I0DzsVpBtkaIKjZH4faEO9VcBcdjbxoIsstkoMnZhMMU4pnyi3J+hGnh1jzC2
	 luXdoFZvCFYD8biwL1i0I5hbNcu0+yxbTvDN8ndmNGOiFRhs5IjzhVOOXFIvMO/GIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
	b=LDhUhIMUj/D/PzkvQGwDBqevuFFQEUZmRZZc+EhxXS+8my7LchqHMKFVYnPExXD6mYDc
	 T44WjWBDX3b3qTel9yh3RprAhdoBmLojU3UOsDvj5zdyZlukKqeHHjmKiiPvisXo3F/0Z
	 v/2dwxynwTeLDij0lrLUROOKKWKaexkSTHiVQBSuSoptr4QKdeFPcFVZ6gxDWNnoOCpQg
	 zsGeRZ/BRARg3SG4ImvlXSEe4/dqjuKbVK35U7WupR848q/ixHgweQcRNk89y7QMe0ZCD
	 68yrAycClUCWvOoUprIwztNKOCeoJzKUdXVvSFXzjPwzHvj61XWUVZjgOta1b99dC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=CQMpxnih;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D09606A324
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 14:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D09606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=CQMpxnih
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4e4b1b79cbcso120281f8f.3
        for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 06:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1797431442; x=1798036242; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=CQMpxnihRf3O3pM+xAtCEzBkQRNg7FRJ7XBKbyoom3K+XgZn6H0H0n7+b98qYEWlCE
         dg+klj+/USD/yECelyrhaBy0JGnVpW5PcjGpD31qbmElHZ1mncDz151khOEgIDqDC7/w
         78oVg+2Shlw1+O5xuxtJhA9VA0K1q/vtcG6goptaKT+i6VfyKCusByJ7MvbLQjdG0Zro
         QHJbZHA29UoV6AYTGD8wdBxpX4+1W+nFndXDoSJN4cHLTvoPtSg2dC1Pf3moiiq6f5KX
         1K5Jr9nsyUdtTYESa1MZNepdbysaKeb4NfkHuXqCqfrpiMZ+klkYIPcIQsqUQpkE5iLF
         bt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431442; x=1798036242;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wAhQwQkVgvy13vNvhm35smTsu8IY5QQEbsfpGdxSYYQ=;
        b=0j12TVpM5q8CqQY14oGJyZ9Yg6ETJly0uopom96Gl7ok2M9Ojav+hHfW3SlvM35OyN
         tFEaTuEyHLbQqkH8SLZr76r6pweGr/fqdo8xiO7p6Z6A0Y57RAXnEzwpUzxdD5jx8cnZ
         0zHni1NNE6PO9R1gZ3JiX7aoOHy7rHe4Gt6FP/0mP4wtWoYmD8608Wgho06xVEkKBfRq
         cVdgEHfENRWs7Ca89KjUunJG1AvNuRR51nQqqLE1lPOuCYFpNwEqfFP/i2XA/LTWrWXu
         /4eQ2I6g/quRfLsKLF/4gOg2xsq60XSmtk24qIXtlAqaMbDnixFCn9aceP3jUdV8qUF/
         okpw==
X-Forwarded-Encrypted: i=1; AL+hErHRDhJgmkGX/YDTDCCAoa28OFeSt+yD399cjCGWy1P5O4O/KiH0OWijQtOYUuFrQhJvv4qkPQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEesZW+bHErREi21dTOvjf8y+ZlYegaLfvcVibuAb0K1NybMRhu
	7fJjPrJGm02OZcCBHfTF/oWWoJRV8PyL6gXClaxABha9/B/yHaBptdXsBAjQPvhBMAc=
X-Gm-Gg: AZFdTZcgsFtaKj1YtiDSQhiPBTvCP9K5AkrnQw8DQi3voHg7JCMr8y0R7I2ZSoZKhdY
	2FFGR92Kb/77gbRzwj52MpE5dT6nbkx3XnQmozj8Kns2OCUYSXZ94LY46OiM+jKLwexF5tkgkpn
	uFBx5kUMy2MiaLiY0hzrFJEhQmpr0b4cNVUQwqwHEvtDgcOftPpDUgwhSMSJO6BJV1kaKwSfhZO
	mXvO72YUT8YjVk+BPzi/7Wkm/TWqKjiYPuzV6HFQebWDUAH/76imcgaaGnw2JnMbGkEKTXaQNjI
	p5zv3+HdL1cUrWDF7zYwczXDJ7dJoNwCmOpQF7n7iopVhBSy3ud9QZ1Fckivhl0T0ejjH08nI8G
	Y5I2BtPWoWFBdgST9vATRVnEM3CkoeoSiA+Gcu/VOVeL7LmuvHTIQvg8FImfB+bdP0KzfPInZ/M
	0doohXwRnw/JQgTYxFC6CUWSoNR4bFKQ8O0sPrT0neF3N7pe7Ed44phuU0Il3t22JzcG2IJfGjN
	+SpyOqROJliR4GUBPTyMbM9HwlpFMyAowuowswtIFR0EJ+2v0CBlKgQ3ur8yAcQ/kxODF60LnF+
	yWQYK4WCG4BNc1nwlGBvkSLIRNBzOL8NDqXVcVS19ygf/up3cHmfNeqpd95tGLJYnzRe4vkD+6O
	BI0FXOit/I0yO3LAYxZgATUUVLpk=
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr43224485e9.0.1797431442426;
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b546fsm169213565e9.12.2026.12.16.06.30.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:30:42 -0800 (PST)
Message-ID: <a0f49fc1-8d80-41ba-a6e5-4e998bfc541b@6wind.com>
Date: Wed, 16 Dec 2026 15:30:41 +0100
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
Subject: Re: [PATCH ipsec v4 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>, Sabrina Dubroca <sd@queasysnail.net>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, Antonio Quartulli <antonio@mandelbit.com>
References: <cover.1796810617.git.ralf@mandelbit.com>
 <6e2fa09f775662abfd36f301c1946fd8dba1ad61.1796810617.git.ralf@mandelbit.com>
 <ayFWqb2CbFa7azzv@krikkit> <20261215163012.1029849-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261215163012.1029849-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Le 15/12/2026 à 17:30, Ralf Lici a écrit :
> Hi Sabrina,
> 
> On Tue, 15 Dec 2026 16:03:05 +0100, Sabrina Dubroca <sd@queasysnail.net> wrote:
>> 2026-12-09, 11:37:52 +0100, Ralf Lici wrote:
>>> @@ -1695,6 +1711,7 @@ xfrm_policy_bysel_ctx(struct net *net, const struct xfrm_mark *mark, u32 if_id,
>>>  				return pol;
>>>  			}
>>>  			__xfrm_policy_unlink(pol, dir);
>>> +			xfrm_policy_bump_rt_genid(net, pol->family);
>>
>> Depending on developers to add this every time they unlink a policy is
>> pretty fragile. We can't simply move it inside __xfrm_policy_unlink
>> (at least not in its current form), but we at least need something to
>> prevent us from re-introducing the bug because "oops I forgot" (yeah,
>> sashiko would probably catch it, but ¯\_(ツ)_/¯).
> 
> Agreed, I tried to keep the patch contained initially (given this is a
> bugfix) but it grew with revisions and now the unlink+bump pattern is
> indeed a hidden contract and is also duplicated all around.
> 
>> It can be in a separate patch, but then there's a 50/50 chance that it
>> never gets done.
> 
> Sure, this also lets me address some of Sashiko's findings.
> 
> So for v5 my plan is: __xfrm_policy_unlink itself advances the
> generation when it unlinks an output policy, as only output policies
> decide which routes get cached. The IPv4 bump is a plain atomic
> increment, so it stays inline, and the IPv6 one always goes through the
> work item, which can be queued under the policy lock and from the timer.
> Insert does the same for the policy it links. The callers in process
> context then flush the work after dropping the lock, so that IPv6 routes
> are still invalidated by the time they return.
> 
> Nicolas, with that, there is nothing left for a caller to choose, so I'd
> rather not add the bool. A caller that forgets to flush the work only
> delays the invalidation until the work runs, as for the timer, instead
> of losing it. I'll state this in the __xfrm_policy_unlink's kdoc.
That seems good to me.

Thanks,
Nicolas
