Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144355;
	b=GDiJ3W1rE06077i/hqxg3bcC9I/BV4wXx80Pvw9SkFudUTQr8CF+L5JHVf/90CqEqC+i
	 ot/KSQKFjRrMxbaUczAOWgUlI7ayg+nc+KwhC3R8K/QsVHppQ506xudlmN69mh58rlcZ+
	 zyAGII5/LnrcUf1FiCRu4Ths5Qxm+9tPAzDxzD/86x/Rk9nvkJe9PVfkMeK1JcHZ/4JFK
	 u65zptFZ2uO05ZVAOzmSc1VTkcRVgwWt9Q0xgBUaz/4Zz9QXaamVtVoJPU//XdCxRzGAD
	 W7yRVp34IQf6x3SxJ/xQL8xdWqOGRC8+NdMb39kUERK9SMGO+o09HF18uPVPAo74l4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
	b=FShmXkQxGPn9d2pUhbtdWYnHJhm5xxHXDBDEyymjKzvWtjXWZD6XcfvYOrCuyhD6j4Sk
	 tOYe4YmXq6zRPLXW8lAEq5UwoGG60jWR5Jy42+36x9WHlzUpTvesgQrdIU0IrdfmaGg9E
	 bkDbifOvXIughDkPhhiDQ55jd7i3egPCBQLh7KlQ1O7xiqG4saBM8APWluOvbCi8Kqort
	 xg8kwN6WpEp/ppJClBA4ZYpPQ184LTpfb8ebtxr6AvaKUpfHqkW04AqMvsA9FkSuGuZLk
	 k4B4cbab4l1JzGTAAh+esKyCi9naLKF6vrvm9oMQuHD42l7GgSvn0FMmV7mW/6FVrkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=TFvwdRnY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C25606A322
	for <ipsec@lists.linux.dev>; Tue,  1 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C25606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=TFvwdRnY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a56e05568aso27506915e9.1
        for <ipsec@lists.linux.dev>; Tue, 01 Dec 2026 08:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796144353; x=1796749153; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=TFvwdRnYwGR5zKW/ZlxICqP/gBQZe7RgsYPaoBqlFBC1qakaK1bbmO0hrN1LH9OqFV
         ZrYzktQGSyFCIMdFgq9ef511FRqOk37v2WJodoj6brvpRcnupIVkq65Xk9TEWdR3JhDv
         f+vRpvtwk3mzTHXl7cTEu3Boy1c1yUtTU8cP43/pQbV+eOUBK8SgAFFBmvlbX04HqIaq
         SgxVE0sjb/3XLk0/qm9owgj4J/cRlxCXbTjy2OCGbN5jkVVnUoNE0jECA7uvx7i3GEVV
         y23ETDLQCqDSqRppV3lbMoH5ZpkWu/888PrKiuYq6DMc6FWvzqIQcyswh6sLUI+2zv1+
         /OrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144353; x=1796749153;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CAkuYcKriMdxTBEfT5dlhckZxWJ6Fd5R+bPaLSyZQhQ=;
        b=pwIFf7dmiEmvNkQdduxb9SNMW6VGWuBCXJqe9mlYb424sWJlGPcTA+cjp/HgirGQVf
         E28P5yZX7zao+0IvBlUZqKR0YqakxjrDBgxWwOdTDooh6tOiZgABhV4epqg+BwqO1xqo
         xX+S1REQBcEIj4V3mIasQcrSZuo598ltJ/v1oNYIve8Ee/3YeExzw3/HFNVmFMti7Nfs
         I3XZ58YBfN2zGnCU7u+IZEBoaj0dE/ppE++BQSZyvh4TBJWff81ayquug0iV9NC0SsYZ
         2zdE8xIju8Oe7H6lNZEYsUutY9+j6/J4xt3ps9LDQQ0GXs7qRa7lAdOViV9kO9DobzIk
         /6VQ==
X-Forwarded-Encrypted: i=1; AL+hErFBUTu3hwNMG0B3fJlGoxdqiBuioFBtIx+f+oSKjvw9BvQGV+H8EhShOT/PbM1y1j2/tAZlCg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9YFxr0n/GKLS+aYeOut4YQUGCM94IpObJCyxnz2E0oJKesdVbA
	gVc1W+1172AplgaeHIUAuNXEI+rBLxhcTJbWFeusCFJ9KrmrILm+8Dd+p4ckOMJsRMk=
X-Gm-Gg: AZFdTZfrq525TrvJSPTIPeWH5LLfz9pAFPX4tRnsT+rzAb/pIl/Z4o2AfWs4uoCqVtr
	CQUlX0JwbK1snwMFpASFKVNKsmAMU4C4U8jiFF/hdZqkIdeDjTRFot7etWF2zlS6kSyInoqZUFx
	IuQIgWRrCKPcVttbyBH7dHP1abNxaS7IlA4MQ2bPCgVKQgiRqCXecuX+XP+JHINvs5UH1x4iJKx
	XJ7h0DpYSN6ojCMkXdY3jKtFXo8I77jXXXZJqo1l8Io7zmcuvI4J4lcF1kgEww73Qfr707SlPqT
	c+s1qh6TSz4R0/Kk7HjAEykblzZNqFRWfNPR1nfHtXXI2W7FCHssqMqxRiHloTeTmvI6SsYYDH8
	JnnXBFLM7PgH9B2gQny7My494L/r2QIq/tPgaR/G2qX+9iLN2vw9TYwD+D+l/tI555xl5HiwDqM
	jO6bJVYfS++qnfeKl39XYXSmerySOHAUrpX0UNRxmOG44kpMw2KfVocrf61rknAZqb92L3qnHe0
	P6QHzqXSLIO1Vr6Oyd4k3biy2/WGWjA+vxva6ERWAWBf0zlwsqkyls1E6O2DFJfL619MOD4V9JZ
	iM0xeTMP8M7G9YIHBD9vUbIUts7yLzhO5iJe6+FLmL57mve9cRkKWPzbyjP8is8F5sJUZ5F7FEa
	RJ6Gx
X-Received: by 2002:a05:600c:34c5:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bbbf7ee3c5mr203063165e9.2.1796144352845;
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1080082225e9.14.2026.12.01.08.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:59:12 -0800 (PST)
Message-ID: <8fbd5150-50cb-4092-b28a-3647dba61d11@6wind.com>
Date: Tue, 1 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH ipsec v2 1/2] xfrm: advance the route generation when
 policies are removed
To: Ralf Lici <ralf@mandelbit.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1795797791.git.ralf@mandelbit.com>
 <3c91d1fc49e074fea1e87a7fdb8d4157fc42b342.1795797791.git.ralf@mandelbit.com>
 <2027ff78-c342-4ab2-a289-c343f0c4a457@6wind.com>
 <20261130165103.526794-1-ralf@mandelbit.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261130165103.526794-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 30/11/2026 à 17:51, Ralf Lici a écrit :[snip]

> - xfrm_policy_delete also runs from the policy timer, in softirq
>   context, and for IPv6 the bump is fib6_flush_trees, a walk of every
>   route. Policies that expire together would walk the FIB once each in a
>   single softirq, and both policies and routes only need CAP_NET_ADMIN
>   in the netns. [2] turns the IPv6 bump into a counter increment, but
>   that is net-next.
> 
> For the last one I see three options for net:
> 
> a) defer the bump in xfrm_policy_delete to a per-netns work item, like
>    policy_hash_work, so that expiries coalesce into one walk in process
>    context;
> b) keep the bump synchronous, as in this version; or
> c) leave expiry out of this fix.
> 
> The first option seems the right fix to me but let me know if you prefer
> a more "minimalistic" approach for a bugfix commit.
Ok, let's try this option.
