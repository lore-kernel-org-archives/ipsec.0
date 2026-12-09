Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801502;
	b=RXt4BLfEXVo5AmIHqW+JtKbkdTLG+1OFXYxOCTI1sJOal1ZQAFL9HFpNXjC518BybapL
	 HA5fH1FgncZ46U2MhhrXUVtCj2D9JshRkT306rAFi6seh7o7B/d3Vrohj+ZM4qXS0Xxbj
	 iQUl1DbZx0PzQOsoUjRNIMdloXIzVPkT1eYs/EW6tM2to1zpF9euDFUv5teEXBi5PDn1z
	 YKisaEkzJPviLyQeK53Yru4tVdX+IsFFUrNsvD8rNnJz16HzQY+roiKWB2KhlXVYG/obs
	 PFtI83ZqdNoKyGfVBK/DKogLi/j4gLKAiF6ecmPNNoT8tj1JHMZ6vTSx9Z+NFlJpB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801502;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=4dvqkMn7qwkw4J9sHg2dmBilpfzGs3bS9vYX7s1ykKg=;
	b=QI0Ndsn071aKL5CsYkcljc37ARz4hVo/fkwTLcY8itW3kxu1yvTCc4V5h8sEE+zY2v8O
	 yD4UV9DyoDIINV9gv2jCffcxem3fyG7FBfLxo1I5KY2IaW5TJnn7Q6TUMkuhlRCfS22BE
	 rT4yQL3lJQ7IFZQBZXphAXRDHovT5W4bPesWNoemyqxRvXqwBKQ+yhcWigJRV65KtIQeF
	 ComCYXFT4DJ2ss8M6B5Cs80cpBYVa8RsznDiLGoaxnDvY6fQrZKMKqmDHtiIenqK91YPs
	 CpTkfZm/XjkNGRjcDYi5aHNhMXmXvYKWgBGABszHOL3UMNAMU9TAY5M3W8pfXV6rqeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=lHtotNwT;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AAE606A32D
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 07:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=lHtotNwT
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 988B3207BE;
	Wed,  9 Dec 2026 08:31:33 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id MLffRe4qKD64; Wed,  9 Dec 2026 08:31:32 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id C752F206D0;
	Wed,  9 Dec 2026 08:31:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com C752F206D0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796801492;
	bh=4dvqkMn7qwkw4J9sHg2dmBilpfzGs3bS9vYX7s1ykKg=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=lHtotNwT6kbF1O1bNvXJjEWkxpgUnLPALA4ATfgjgmyRknMX+ZZZoU1NuYAx3epC8
	 EsZWJFEMk7pIUX6+xpbpby8d0hk5QwZeBqi2/S9TVbQ+GGS0iuseCHx1n/Se8Z+G5j
	 MfI1RJUJRIh/kNAcey1XgtQqPZ2M0j1XwMN3od06nZmOrnip59D5Q/NsxrmS1flYKO
	 nTYDbRqiheANYnfkQBhp1K3s+/gFrZwU2luIpHN8yFDrTfegdgRY9vJI3b70wcNTtl
	 sHGGUtpVcaA6l0K28ZNWnLIr//IAd6i3gt7nar9hUftxVF8S8SHcC0C7x3nnL9jAr9
	 DAHG7MgEJSqHQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 08:31:32 +0100
Received: (nullmailer pid 2783287 invoked by uid 1000);
	Wed, 09 Dec 2026 07:31:31 -0000
Date: Wed, 9 Dec 2026 08:31:31 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Florian Westphal <fw@strlen.de>, Sabrina Dubroca
	<sd@queasysnail.net>, Hui Peng <benquike@gmail.com>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec v2 0/2] xfrm: refuse route optimization mode for ESP
Message-ID: <axkD0yKoaYWsegvU@gauss4>
References: <cover.1795573672.git.kyuwoncho18@gmail.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <cover.1795573672.git.kyuwoncho18@gmail.com>
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Nov 25, 2026 at 11:37:01AM +0900, Kyuwon Cho wrote:
> From: ChoKyuWon <kyuwoncho18@gmail.com>
> 
> An ESP state in route optimization mode can be created, and its first
> packet hits the WARN_ON_ONCE()s in xfrm_state_mtu() and
> xfrm_inner_mode_input(). Patch 1 accepts the mode in
> verify_newsa_info() only for DSTOPTS and ROUTING, as in v1. Patch 2,
> as Sabrina suggested, also makes ah_init_state(), esp_init_state() and
> esp6_init_state() refuse the modes they do not support, like
> ah6_init_state() already does.
> 
> To Sabrina's questions: XFRM_MODE_IN_TRIGGER is already refused by
> verify_newsa_info() ("Unsupported mode"). AH or ESP over IPv4 cannot
> get route optimization mode at all: xfrm4_mode_map has no entry for it,
> so __xfrm_init_state() fails with -EPROTONOSUPPORT before
> ah_init_state() runs. So only ESP over IPv6 reaches these WARNs, and
> the IPv4 part of patch 2 is for consistency.
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> v2:
> - Patch 1: say that esp6_init_state() accepts any mode instead of
>   "treats" an unknown mode as transport (Sabrina).
> - Patch 2 is new (Sabrina, Steffen).
> v1: https://lore.kernel.org/netdev/179550330841.535592.4607028415857424638@gmail.com/
> 
> The patches were written with LLM assistance; we reviewed and tested
> them on the ipsec tree. ESP over IPv6 in route optimization mode is
> refused with -EINVAL with patch 1, with patch 2 alone, and with both,
> and the reproducer no longer warns. ESP and AH in transport, tunnel and
> BEET mode over IPv4 and IPv6, and DSTOPTS and ROUTING states in route
> optimization mode, are still accepted.
> 
> Kyuwon Cho (2):
>   xfrm: allow route optimization mode only for DSTOPTS and ROUTING
>     states
>   xfrm: refuse modes that AH and ESP do not support
> 
>  net/ipv4/ah4.c       | 11 ++++++++++-
>  net/ipv4/esp4.c      | 18 +++++++++++++++---
>  net/ipv6/esp6.c      |  6 +++++-
>  net/xfrm/xfrm_user.c |  9 ++++++++-
>  4 files changed, 38 insertions(+), 6 deletions(-)

Series applied, thanks a lot!
