Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315664;
	b=5LlWpdTJEpl+p7hFPKZZJzvk54gW4/QpWWY/38HNaYhd/SQ536D0guszB0kvCSyfZKNV
	 Ipoh2KuxfeJpEJfkCUh3An0+xPdXKC234ln6utIDaMm6M8yeaaVievKuT5YWB776nVOeB
	 xFpjRNgE1cR4rAUyldTjVONxS2Gxm96CBT4BPRfebdVqWMS0aKrQn/cF+0I1HXStNW2TQ
	 IkNzW1OouzRjgcr2AKxRo9Kc2d9qMjTKSnLoeJeu2I4xG669Kg+fbpKIImggqknZIk7g8
	 8uHFM4yqFysKVH6u3EoAbBrBOE4sq58rUEw1Vsff2VDFKiZVMdaFlYN7/dmCSVJttxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
	b=FD7EESqcwQETBtm8b3NQGW7U1fiD7d8noC/ncS5q9dKjyYqB6xbG0BkoaQgpH6MQWYHb
	 chQbIA0tNJN8RmNIHch48faECmS011pX3c659JyLmfbrmqI/jH/t0mKM1SU/IWGynOs+1
	 7A/4q+fXTiZqetrHZvkxDzs19K6pZW/EsofbyiUNqX6pGAjFsZIkyRlFY+ORy46tJxWyF
	 YrgNIW1S7mzJneGxWorMgO9i3mnoofLpD151rwa9ECHAhGkqBi6sJANY4S7GIZyFsO6Bb
	 I5v2Ga1MteuaFCm72yCA72pkwxyOj5S4P7TKbHNo88kXbOTKP9WQ0H7H9QVDdOFpsFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZTGffyx;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255B3606A33B
	for <ipsec@lists.linux.dev>; Thu,  3 Dec 2026 16:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255B3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZTGffyx
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so8188927c88.0
        for <ipsec@lists.linux.dev>; Thu, 03 Dec 2026 08:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315663; x=1796920463; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=UZTGffyxRkH+rc0CjFBM/V8iHj1/gPGUaXSZFtW4MJmIEvwfUSG8FCJ9guDq/irksn
         NkX5n2tO0wx1DWBuxQtzAo1gp5wj8R/UsMLt5r4iLoenX9FhjFpWOr8m8w6o22uqPxsA
         8yxE9nz8zOC3hRMRv8lKQ/73DcvoFblUpO9v6ll7JrDRbZFQGU7dSU5J7LLblCFdtU9U
         rijeKDwSollJR055eqLNzVzbOBDZho/RIryqmEgvGZpIrQA6hJ8ehdMMDHqfxPDtzCbN
         LJ4n+uyFT2mH4Jp7T0KCwM/wmBInItwXnaDeXzHxpBZ91F1l96C2B3GBHHScthw97myY
         Q5UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315663; x=1796920463;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wwAODsDURU+FN90EVQmnVxDxRKNYtI+JlpzShAfxaxQ=;
        b=b6e0+WNbvGODXYv4ETtSJpz0YeKzu8sfVgyw9CgLoJzznrO5nM8rKztjDn4rgJ93JH
         HUBFD1HyZVAVL9UyfLhXcCjx8s7/1dxv6XZfyaQkJXzm5qa9vcDyTdHbeUfX0/PkmQe0
         w6DaLlVE6VhHGANX6zhxlvYN8OFh71tWYEgFgGPGWcCTMkwvjykTy9ogx5jeKWlsxD06
         MYGOiowskJfVTQWQrEK+z1db8OlSsaVEYWYu27stEUGhNu/itP9JruOsAq5UFqncKdCI
         4fyzHY6XJGunMcFC92NxbGzRdSiiL/2xwnbWTHi2eo9j/iwGoYfRfxR5kUY8XAvhxqUz
         d6Mg==
X-Forwarded-Encrypted: i=1; AL+hErF73AqKl051YMhI63ck/PVeR7iFH7yCfOqTkRr0Kyukm9Dt8XWsco9ETMet3z/k+bwYTw8+Xw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Ox67UER3mGybv3DAMdoeq29zf4uAhxY/qz1czboAFfi266Mh2
	hiNAUE2Mv+zmwA3yFiWXqDAY+W7/vil8OxSc2ZtRwhXdW023oBZDFspP
X-Gm-Gg: AZFdTZcWu6wP+efpOqulBotg70m5UhMZqzz1hITMzcJQKLsdy/mz75za+KBoTH2CrfI
	P8189o4/g/mPN5S2ToaxJl3bRjNKvLA0p8Ae5q9W4WycscgtNaFXn5ZUQd9FHmM9M8xatYKwi7s
	q0QaAC/8PAvZyIu3u/cbKURdzUHUpCtXeJEkXtEsWllDPPaHMkK/Qz8uaXC99uYhUIgRYaUgs93
	SXWduBJA4u/mF91E1BvXCEkiIGI3WqUAT2vhvo3h3xeeGQ5e/Bt3Xtn+P1oiIbe9Fpst/fc8gaA
	XRqPzSPTmeaFpJ/zsIzmBD9OEuwEqCgnjnAzEHLJcNou0cAp2RulO0km8oCdo5YZRUnslaB/e50
	Ee0IVVzZ40R/NEj8qLTg5Vjgnng/Pv7ItjslQnOyD0f0SUQJzmDFsibRCi2423xROERAMi4gZwe
	Pfz4rrmrQlE3rbIwBbmMvdV4y4nnsyCJ20++paz+I50akwPZPjiO1GpHuQk0osniUkHusHODOJc
	G/PXWMEAUJJRtBZjsUELCKm4Mqu4KdYfOoaOzSOregcsYb0+offGiDyyuP3lo9+HpYD2YgsTJOn
	1DA49zg75rR5qWiN
X-Received: by 2002:a05:7022:3a8c:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b55691e0camr42514959c88.34.1796315663131;
        Thu, 03 Dec 2026 08:34:23 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55ff0e4e6sm95469607c88.11.2026.12.03.08.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:34:22 -0800 (PST)
Date: Thu, 03 Dec 2026 08:34:22 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Rustam Mustafin <rmustafin@cloudlinux.com>
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Christian Hopps <chopps@labn.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report the too big error to the
 frame's own socket
In-Reply-To: <20261127142550.66326-1-rmustafin@cloudlinux.com>
References: <20261127142550.66326-1-rmustafin@cloudlinux.com>
Message-ID: <179607493115.673138.3309220324418518327@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 27, 2026 at 09:25:50PM +0700, Rustam Mustafin wrote:
> iptfs_is_too_big() calls xfrm_local_error() when its sk argument is set,
> but xfrm_local_error() reports to skb->sk and dereferences it.

I hit the same oops independently and sent it to Steffen and Herbert
privately on 2026-11-18, with a patch that checked skb->sk in
xfrm_local_error() instead. My reproducer, an unowned skb on an IP-TFS
SA with dont-frag, oopses in xfrm_local_error() on v7.4-rc5 and runs
clean with this patch, so please take this one rather than mine.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>
